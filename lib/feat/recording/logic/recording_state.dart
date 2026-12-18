import 'package:quran_clear/feat/library/data/models/audio_item.dart';

enum RecordingStatus {
  initial,
  permissionDenied,
  recording,
  paused,
  saving,
  saved,
  error,
}

class RecordingState {
  const RecordingState({
    this.status = RecordingStatus.initial,
    this.elapsed = Duration.zero,
    this.amplitudes = const [],
    this.isPermanentlyDenied = false,
    this.savedItem,
  });

  final RecordingStatus status;
  final Duration elapsed;
  final List<double> amplitudes;
  final bool isPermanentlyDenied;
  final AudioItem? savedItem;

  bool get isRecording => status == RecordingStatus.recording;
  bool get isPaused => status == RecordingStatus.paused;
  bool get isBusy =>
      status == RecordingStatus.recording || status == RecordingStatus.paused;

  RecordingState copyWith({
    RecordingStatus? status,
    Duration? elapsed,
    List<double>? amplitudes,
    bool? isPermanentlyDenied,
    AudioItem? savedItem,
  }) {
    return RecordingState(
      status: status ?? this.status,
      elapsed: elapsed ?? this.elapsed,
      amplitudes: amplitudes ?? this.amplitudes,
      isPermanentlyDenied: isPermanentlyDenied ?? this.isPermanentlyDenied,
      savedItem: savedItem ?? this.savedItem,
    );
  }
}
