enum MicPermissionResult { granted, denied, permanentlyDenied }

abstract interface class RecordingRepo {
  Future<MicPermissionResult> ensurePermission();

  Future<void> startRecording();

  Future<void> pauseRecording();

  Future<void> resumeRecording();

  Future<String?> stopRecording();

  Future<void> cancelRecording();

  Stream<double> amplitudeStream();

  Future<void> dispose();
}
