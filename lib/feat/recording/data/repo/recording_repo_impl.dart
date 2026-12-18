import 'dart:async';
import 'dart:io';

import 'package:permission_handler/permission_handler.dart';
import 'package:quran_clear/core/files/app_storage.dart';
import 'package:record/record.dart';

import 'recording_repo.dart';

class RecordingRepoImpl implements RecordingRepo {
  RecordingRepoImpl() : _recorder = AudioRecorder();

  final AudioRecorder _recorder;
  String? _currentPath;

  @override
  Future<MicPermissionResult> ensurePermission() async {
    if (Platform.isAndroid || Platform.isIOS) {
      final status = await Permission.microphone.request();
      if (status.isGranted) return MicPermissionResult.granted;
      if (status.isPermanentlyDenied || status.isRestricted) {
        return MicPermissionResult.permanentlyDenied;
      }
      return MicPermissionResult.denied;
    }

    final ok = await _recorder.hasPermission();
    return ok ? MicPermissionResult.granted : MicPermissionResult.denied;
  }

  @override
  Future<void> startRecording() async {
    final dir = await AppStorage.recordings();
    final path = '${dir.path}/rec_${AppStorage.stamp(DateTime.now())}.wav';
    _currentPath = path;

    await _recorder.start(
      const RecordConfig(
        encoder: AudioEncoder.wav,
        sampleRate: 44100,
        numChannels: 1,
      ),
      path: path,
    );
  }

  @override
  Future<void> pauseRecording() => _recorder.pause();

  @override
  Future<void> resumeRecording() => _recorder.resume();

  @override
  Future<String?> stopRecording() async {
    final path = await _recorder.stop();
    _currentPath = null;
    return path;
  }

  @override
  Future<void> cancelRecording() async {
    final path = _currentPath;
    _currentPath = null;
    if (await _recorder.isRecording() || await _recorder.isPaused()) {
      await _recorder.cancel();
    }
    if (path != null) {
      final file = File(path);
      if (await file.exists()) await file.delete();
    }
  }

  @override
  Stream<double> amplitudeStream() {
    return _recorder
        .onAmplitudeChanged(const Duration(milliseconds: 90))
        .map((amp) {
          // Map dBFS [-55, 0] into [0.08, 1.0] for smooth UI bars.
          final clamped = amp.current.clamp(-55.0, 0.0);
          return ((clamped + 55.0) / 55.0).clamp(0.08, 1.0);
        });
  }

  @override
  Future<void> dispose() => _recorder.dispose();
}
