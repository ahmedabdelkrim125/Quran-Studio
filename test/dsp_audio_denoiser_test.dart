import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:quran_clear/core/audio/dsp_audio_denoiser.dart';
import 'package:quran_clear/core/utils/format_utils.dart';

Uint8List _buildTestWav({
  required int sampleRate,
  required double seconds,
  required double Function(double t) generator,
}) {
  final count = (sampleRate * seconds).round();
  final dataSize = count * 2;
  final bytes = Uint8List(44 + dataSize);
  final bd = ByteData.sublistView(bytes);

  bytes.setRange(0, 4, 'RIFF'.codeUnits);
  bd.setUint32(4, 36 + dataSize, Endian.little);
  bytes.setRange(8, 12, 'WAVE'.codeUnits);
  bytes.setRange(12, 16, 'fmt '.codeUnits);
  bd.setUint32(16, 16, Endian.little);
  bd.setUint16(20, 1, Endian.little);
  bd.setUint16(22, 1, Endian.little);
  bd.setUint32(24, sampleRate, Endian.little);
  bd.setUint32(28, sampleRate * 2, Endian.little);
  bd.setUint16(32, 2, Endian.little);
  bd.setUint16(34, 16, Endian.little);
  bytes.setRange(36, 40, 'data'.codeUnits);
  bd.setUint32(40, dataSize, Endian.little);

  for (var i = 0; i < count; i++) {
    final s = generator(i / sampleRate).clamp(-1.0, 1.0);
    bd.setInt16(44 + i * 2, (s * 32767).round(), Endian.little);
  }
  return bytes;
}

double _rmsOfSection(Uint8List wavBytes, int startSample, int endSample) {
  final bd = ByteData.sublistView(wavBytes);
  var sum = 0.0;
  final count = endSample - startSample;
  for (var i = startSample; i < endSample; i++) {
    final v = bd.getInt16(44 + i * 2, Endian.little) / 32768.0;
    sum += v * v;
  }
  return math.sqrt(sum / count);
}

void main() {
  test('formatDuration and formatBytes format values cleanly', () {
    expect(formatDuration(const Duration(seconds: 65)), '01:05');
    expect(formatDuration(const Duration(hours: 1, minutes: 2, seconds: 3)), '1:02:03');
    expect(formatBytes(512), '512 B');
    expect(formatBytes(4096), '4 KB');
  });

  test('DspAudioDenoiser reduces low-frequency rumble & stationary noise', () async {
    final dir = await Directory.systemTemp.createTemp('quran_dsp_test_');
    try {
      const sampleRate = 16000;
      final inputPath = '${dir.path}/noisy.wav';
      final outputPath = '${dir.path}/clean.wav';

      final rng = math.Random(42);
      // First 1.0s: pure truck rumble (45 Hz) + hiss. Next 1.0s: voice tone (300 Hz) + noise.
      final wav = _buildTestWav(
        sampleRate: sampleRate,
        seconds: 2.0,
        generator: (t) {
          final noise = 0.14 * math.sin(2 * math.pi * 45 * t) +
              (rng.nextDouble() * 2 - 1) * 0.04;
          final voice = t >= 1.0 ? 0.35 * math.sin(2 * math.pi * 300 * t) : 0.0;
          return noise + voice;
        },
      );
      await File(inputPath).writeAsBytes(wav);

      await DspAudioDenoiser.denoiseWavFile(
        inputPath: inputPath,
        outputPath: outputPath,
        strength: 0.75,
      );

      final cleaned = await File(outputPath).readAsBytes();
      expect(cleaned.length, wav.length);

      final noiseBefore = _rmsOfSection(wav, 1600, 14400);
      final noiseAfter = _rmsOfSection(cleaned, 1600, 14400);
      final voiceAfter = _rmsOfSection(cleaned, 17600, 30400);

      // Noise segment energy drops substantially while voice segment remains strong.
      expect(noiseAfter, lessThan(noiseBefore * 0.35));
      expect(voiceAfter, greaterThan(noiseAfter * 4.0));
    } finally {
      await dir.delete(recursive: true);
    }
  });
}
