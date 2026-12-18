import 'dart:async';
import 'dart:io';

import 'package:ffmpeg_kit_flutter_new_audio/ffmpeg_kit.dart';
import 'package:ffmpeg_kit_flutter_new_audio/return_code.dart';
import 'package:quran_clear/core/audio/dsp_audio_denoiser.dart';
import 'package:quran_clear/core/files/app_storage.dart';

import 'enhancement_repo.dart';

class EnhancementRepoImpl implements EnhancementRepo {
  @override
  Future<String> enhanceAudio({
    required String inputPath,
    required double strength,
    Duration? expectedDuration,
    void Function(double progress)? onProgress,
  }) async {
    final outputPath = await AppStorage.enhancedPathFor(inputPath);
    final clamped = strength.clamp(0.0, 1.0);
    onProgress?.call(0.08);

    if (Platform.isAndroid || Platform.isIOS || Platform.isMacOS) {
      final ok = await _runFfmpeg(
        inputPath: inputPath,
        outputPath: outputPath,
        strength: clamped,
        expectedDuration: expectedDuration,
        onProgress: onProgress,
      );
      if (ok && await File(outputPath).exists()) {
        onProgress?.call(1.0);
        return outputPath;
      }
    }

    if (AppStorage.extension(inputPath).toLowerCase() == 'wav') {
      onProgress?.call(0.25);
      await DspAudioDenoiser.denoiseWavFile(
        inputPath: inputPath,
        outputPath: outputPath,
        strength: clamped,
      );
      onProgress?.call(1.0);
      return outputPath;
    }

    throw UnsupportedError(
      'Audio decoding for .${AppStorage.extension(inputPath)} requires FFmpeg on Android/iOS.',
    );
  }

  Future<bool> _runFfmpeg({
    required String inputPath,
    required String outputPath,
    required double strength,
    Duration? expectedDuration,
    void Function(double progress)? onProgress,
  }) async {
    final nr = 10.0 + strength * 16.0; // 10..26 dB noise reduction
    final nf = -40.0 + strength * 16.0; // -40..-24 dBFS noise floor

    final filters = <String>[
      'highpass=f=85:poles=2',
      'afftdn=nr=${nr.toStringAsFixed(1)}:nf=${nf.toStringAsFixed(1)}:tn=1',
      if (strength >= 0.72) 'anlmdn=s=0.0007:p=0.002:r=0.006',
      'acompressor=threshold=-20dB:ratio=2.2:attack=15:release=180:makeup=2dB',
      'alimiter=limit=0.95',
    ];

    final args = <String>[
      '-y',
      '-i',
      inputPath,
      '-vn',
      '-af',
      filters.join(','),
      '-ar',
      '44100',
      '-ac',
      '1',
      '-c:a',
      'pcm_s16le',
      outputPath,
    ];

    final completer = Completer<bool>();
    final totalMs = expectedDuration?.inMilliseconds ?? 0;

    await FFmpegKit.executeWithArgumentsAsync(
      args,
      (session) async {
        final code = await session.getReturnCode();
        if (!completer.isCompleted) {
          completer.complete(ReturnCode.isSuccess(code));
        }
      },
      null,
      (stats) {
        if (totalMs > 0) {
          final p = (stats.getTime() / totalMs).clamp(0.1, 0.96);
          onProgress?.call(p);
        }
      },
    );

    return completer.future;
  }
}
