import 'dart:io';
import 'dart:isolate';
import 'dart:math' as math;
import 'dart:typed_data';

/// Pure-Dart offline audio denoiser running in a background [Isolate].
///
/// Combines a zero-phase 4th-order Butterworth high-pass filter (85 Hz) to
/// remove truck/traffic rumble and wind thumps with STFT Wiener spectral
/// denoising and soft peak limiting calibrated to preserve recitation detail.
class DspAudioDenoiser {
  DspAudioDenoiser._();

  static Future<void> denoiseWavFile({
    required String inputPath,
    required String outputPath,
    required double strength,
  }) async {
    final bytes = await File(inputPath).readAsBytes();
    final clampedStrength = strength.clamp(0.0, 1.0);
    final resultBytes = await Isolate.run(
      () => _processWavBytes(bytes, clampedStrength),
    );
    final outFile = File(outputPath);
    await outFile.parent.create(recursive: true);
    await outFile.writeAsBytes(resultBytes, flush: true);
  }

  static Uint8List _processWavBytes(Uint8List bytes, double strength) {
    final wav = _parseWav(bytes);
    final cleanedChannels = <Float64List>[];

    for (final channel in wav.channels) {
      cleanedChannels.add(_denoiseChannel(channel, wav.sampleRate, strength));
    }

    return _encodeWav16(cleanedChannels, wav.sampleRate);
  }

  static Float64List _denoiseChannel(
    Float64List samples,
    int sampleRate,
    double strength,
  ) {
    if (samples.isEmpty) return samples;

    // 1. Remove DC offset.
    var mean = 0.0;
    for (var i = 0; i < samples.length; i++) {
      mean += samples[i];
    }
    mean /= samples.length;

    final signal = Float64List(samples.length);
    for (var i = 0; i < samples.length; i++) {
      signal[i] = samples[i] - mean;
    }

    // 2. Zero-phase 85 Hz high-pass filter (removes trucks, traffic, wind).
    _applyZeroPhaseHighPass(signal, sampleRate, 85.0);

    // 3. STFT Wiener spectral denoising (if clip has enough samples).
    if (signal.length >= 1024) {
      _applyStftWiener(signal, strength);
    }

    // 4. Gentle loudness normalization + soft limiter (prevents clipping).
    _normalizeAndLimit(signal);

    return signal;
  }

  static void _applyZeroPhaseHighPass(
    Float64List x,
    int sampleRate,
    double cutoffHz,
  ) {
    final omega = 2.0 * math.pi * cutoffHz / sampleRate;
    final sinW = math.sin(omega);
    final cosW = math.cos(omega);
    final alpha = sinW / math.sqrt(2.0); // Q = 1/sqrt(2) Butterworth

    final b0 = (1.0 + cosW) * 0.5;
    final b1 = -(1.0 + cosW);
    final b2 = (1.0 + cosW) * 0.5;
    final a0 = 1.0 + alpha;
    final a1 = -2.0 * cosW;
    final a2 = 1.0 - alpha;

    final nb0 = b0 / a0;
    final nb1 = b1 / a0;
    final nb2 = b2 / a0;
    final na1 = a1 / a0;
    final na2 = a2 / a0;

    void biquadPass(bool reverse) {
      var x1 = 0.0;
      var x2 = 0.0;
      var y1 = 0.0;
      var y2 = 0.0;
      final n = x.length;
      for (var k = 0; k < n; k++) {
        final idx = reverse ? (n - 1 - k) : k;
        final x0 = x[idx];
        final y0 = nb0 * x0 + nb1 * x1 + nb2 * x2 - na1 * y1 - na2 * y2;
        x2 = x1;
        x1 = x0;
        y2 = y1;
        y1 = y0;
        x[idx] = y0;
      }
    }

    biquadPass(false);
    biquadPass(true);
  }

  static void _applyStftWiener(Float64List signal, double strength) {
    const fftSize = 1024;
    const hopSize = 512;
    const bins = fftSize ~/ 2 + 1;

    final window = Float64List(fftSize);
    for (var i = 0; i < fftSize; i++) {
      window[i] = 0.5 * (1.0 - math.cos(2.0 * math.pi * i / fftSize));
    }

    final frameCount = ((signal.length - fftSize) ~/ hopSize) + 1;
    if (frameCount <= 2) return;

    final realFrames = List<Float64List>.generate(
      frameCount,
      (_) => Float64List(fftSize),
    );
    final imagFrames = List<Float64List>.generate(
      frameCount,
      (_) => Float64List(fftSize),
    );
    final magFrames = List<Float64List>.generate(
      frameCount,
      (_) => Float64List(bins),
    );

    for (var f = 0; f < frameCount; f++) {
      final start = f * hopSize;
      final re = realFrames[f];
      final im = imagFrames[f];
      for (var i = 0; i < fftSize; i++) {
        re[i] = signal[start + i] * window[i];
      }
      _fft(re, im, inverse: false);
      final mags = magFrames[f];
      for (var b = 0; b < bins; b++) {
        mags[b] = math.sqrt(re[b] * re[b] + im[b] * im[b]);
      }
    }

    // Estimate stationary noise profile per bin (15th percentile magnitude).
    final noisePow = Float64List(bins);
    final col = Float64List(frameCount);
    final percentileIdx = (frameCount * 0.15).floor().clamp(0, frameCount - 1);
    for (var b = 0; b < bins; b++) {
      for (var f = 0; f < frameCount; f++) {
        col[f] = magFrames[f][b];
      }
      col.sort();
      final m = col[percentileIdx];
      noisePow[b] = m * m;
    }

    final alpha = 0.9 + strength * 1.7; // Over-subtraction factor
    final spectralFloor = 0.18 - strength * 0.13; // Preserves madd/breath
    final prevGain = Float64List(bins)..fillRange(0, bins, 1.0);

    final out = Float64List(signal.length);
    final norm = Float64List(signal.length);

    for (var f = 0; f < frameCount; f++) {
      final re = realFrames[f];
      final im = imagFrames[f];
      final mags = magFrames[f];

      for (var b = 0; b < bins; b++) {
        final mag2 = mags[b] * mags[b];
        final cleanPow = math.max(0.0, mag2 - alpha * noisePow[b]);
        final rawGain = mag2 > 1e-12
            ? math.max(spectralFloor, cleanPow / (mag2 + 1e-12))
            : spectralFloor;
        // Temporal smoothing avoids musical noise artifacts.
        final gain = 0.65 * rawGain + 0.35 * prevGain[b];
        prevGain[b] = gain;

        re[b] *= gain;
        im[b] *= gain;
        if (b > 0 && b < bins - 1) {
          final mirror = fftSize - b;
          re[mirror] *= gain;
          im[mirror] *= gain;
        }
      }

      _fft(re, im, inverse: true);

      final start = f * hopSize;
      for (var i = 0; i < fftSize; i++) {
        final w = window[i];
        out[start + i] += re[i] * w;
        norm[start + i] += w * w;
      }
    }

    for (var i = 0; i < signal.length; i++) {
      if (norm[i] > 1e-6) {
        signal[i] = out[i] / norm[i];
      }
    }
  }

  static void _normalizeAndLimit(Float64List signal) {
    var peak = 0.0;
    for (var i = 0; i < signal.length; i++) {
      final a = signal[i].abs();
      if (a > peak) peak = a;
    }
    if (peak < 1e-6) return;

    final gain = math.min(2.2, 0.85 / peak);
    for (var i = 0; i < signal.length; i++) {
      var v = signal[i] * gain;
      if (v > 0.9 || v < -0.9) {
        // Soft hyperbolic tangent ceiling to avoid digital clipping.
        v = 0.9 * _tanh(v / 0.9);
      }
      signal[i] = v.clamp(-0.99, 0.99);
    }
  }

  static double _tanh(double x) {
    if (x > 10) return 1.0;
    if (x < -10) return -1.0;
    final e2x = math.exp(2.0 * x);
    return (e2x - 1.0) / (e2x + 1.0);
  }

  /// In-place radix-2 Cooley-Tukey FFT.
  static void _fft(
    Float64List real,
    Float64List imag, {
    required bool inverse,
  }) {
    final n = real.length;
    var j = 0;
    for (var i = 1; i < n; i++) {
      var bit = n >> 1;
      while ((j & bit) != 0) {
        j ^= bit;
        bit >>= 1;
      }
      j ^= bit;
      if (i < j) {
        final tr = real[i];
        real[i] = real[j];
        real[j] = tr;
        final ti = imag[i];
        imag[i] = imag[j];
        imag[j] = ti;
      }
    }

    for (var len = 2; len <= n; len <<= 1) {
      final half = len >> 1;
      final angle = (inverse ? 2.0 : -2.0) * math.pi / len;
      final wLenR = math.cos(angle);
      final wLenI = math.sin(angle);

      for (var i = 0; i < n; i += len) {
        var wR = 1.0;
        var wI = 0.0;
        for (var k = 0; k < half; k++) {
          final evenIdx = i + k;
          final oddIdx = evenIdx + half;
          final tR = real[oddIdx] * wR - imag[oddIdx] * wI;
          final tI = real[oddIdx] * wI + imag[oddIdx] * wR;

          real[oddIdx] = real[evenIdx] - tR;
          imag[oddIdx] = imag[evenIdx] - tI;
          real[evenIdx] += tR;
          imag[evenIdx] += tI;

          final nextWR = wR * wLenR - wI * wLenI;
          wI = wR * wLenI + wI * wLenR;
          wR = nextWR;
        }
      }
    }

    if (inverse) {
      for (var i = 0; i < n; i++) {
        real[i] /= n;
        imag[i] /= n;
      }
    }
  }

  static _ParsedWav _parseWav(Uint8List bytes) {
    if (bytes.length < 44) {
      throw const FormatException('Invalid WAV file');
    }
    final data = ByteData.sublistView(bytes);
    final riff = String.fromCharCodes(bytes.sublist(0, 4));
    final wave = String.fromCharCodes(bytes.sublist(8, 12));
    if (riff != 'RIFF' || wave != 'WAVE') {
      throw const FormatException('Unsupported WAV header');
    }

    var offset = 12;
    int? audioFormat;
    var numChannels = 1;
    var sampleRate = 44100;
    var bitsPerSample = 16;
    int? dataOffset;
    var dataSize = 0;

    while (offset + 8 <= bytes.length) {
      final chunkId = String.fromCharCodes(bytes.sublist(offset, offset + 4));
      final chunkSize = data.getUint32(offset + 4, Endian.little);
      final bodyOffset = offset + 8;

      if (chunkId == 'fmt ' && bodyOffset + 16 <= bytes.length) {
        audioFormat = data.getUint16(bodyOffset, Endian.little);
        numChannels = data.getUint16(bodyOffset + 2, Endian.little);
        sampleRate = data.getUint32(bodyOffset + 4, Endian.little);
        bitsPerSample = data.getUint16(bodyOffset + 14, Endian.little);
      } else if (chunkId == 'data') {
        dataOffset = bodyOffset;
        dataSize = math.min(chunkSize, bytes.length - bodyOffset);
        break;
      }

      offset = bodyOffset + chunkSize + (chunkSize.isOdd ? 1 : 0);
    }

    if (audioFormat == null || dataOffset == null || numChannels <= 0) {
      throw const FormatException('Missing WAV fmt or data chunk');
    }

    final bytesPerSample = bitsPerSample ~/ 8;
    if (bytesPerSample <= 0) {
      throw const FormatException('Unsupported bit depth');
    }

    final frameStride = bytesPerSample * numChannels;
    final frameCount = dataSize ~/ frameStride;
    final channels = List<Float64List>.generate(
      numChannels,
      (_) => Float64List(frameCount),
    );

    for (var i = 0; i < frameCount; i++) {
      final framePos = dataOffset + i * frameStride;
      for (var c = 0; c < numChannels; c++) {
        final pos = framePos + c * bytesPerSample;
        if (audioFormat == 3 && bitsPerSample == 32) {
          channels[c][i] = data.getFloat32(pos, Endian.little).clamp(-1.0, 1.0);
        } else if (bitsPerSample == 16) {
          channels[c][i] = data.getInt16(pos, Endian.little) / 32768.0;
        } else if (bitsPerSample == 24) {
          var v = bytes[pos] | (bytes[pos + 1] << 8) | (bytes[pos + 2] << 16);
          if ((v & 0x800000) != 0) v -= 0x1000000;
          channels[c][i] = v / 8388608.0;
        } else if (bitsPerSample == 32) {
          channels[c][i] = data.getInt32(pos, Endian.little) / 2147483648.0;
        } else if (bitsPerSample == 8) {
          channels[c][i] = (bytes[pos] - 128) / 128.0;
        } else {
          throw FormatException('Unsupported PCM bit depth: $bitsPerSample');
        }
      }
    }

    return _ParsedWav(sampleRate: sampleRate, channels: channels);
  }

  static Uint8List _encodeWav16(List<Float64List> channels, int sampleRate) {
    final numChannels = channels.length;
    final frameCount = channels.first.length;
    final dataSize = frameCount * numChannels * 2;
    final out = Uint8List(44 + dataSize);
    final header = ByteData.sublistView(out);

    out.setRange(0, 4, 'RIFF'.codeUnits);
    header.setUint32(4, 36 + dataSize, Endian.little);
    out.setRange(8, 12, 'WAVE'.codeUnits);
    out.setRange(12, 16, 'fmt '.codeUnits);
    header.setUint32(16, 16, Endian.little); // PCM fmt chunk size
    header.setUint16(20, 1, Endian.little); // PCM
    header.setUint16(22, numChannels, Endian.little);
    header.setUint32(24, sampleRate, Endian.little);
    header.setUint32(28, sampleRate * numChannels * 2, Endian.little);
    header.setUint16(32, numChannels * 2, Endian.little);
    header.setUint16(34, 16, Endian.little);
    out.setRange(36, 40, 'data'.codeUnits);
    header.setUint32(40, dataSize, Endian.little);

    var pos = 44;
    for (var i = 0; i < frameCount; i++) {
      for (var c = 0; c < numChannels; c++) {
        final sample = (channels[c][i] * 32767.0).round().clamp(-32768, 32767);
        header.setInt16(pos, sample, Endian.little);
        pos += 2;
      }
    }

    return out;
  }
}

class _ParsedWav {
  const _ParsedWav({required this.sampleRate, required this.channels});

  final int sampleRate;
  final List<Float64List> channels;
}
