import 'package:quran_clear/feat/library/data/models/audio_item.dart';

class EnhancementState {
  const EnhancementState({
    required this.item,
    this.playingCleaned = false,
    this.isPlaying = false,
    this.position = Duration.zero,
    this.duration = Duration.zero,
    this.strength = 0.45,
    this.isProcessing = false,
    this.progress = 0.0,
    this.justCompleted = false,
    this.errorKey,
  });

  final AudioItem item;
  final bool playingCleaned;
  final bool isPlaying;
  final Duration position;
  final Duration duration;
  final double strength;
  final bool isProcessing;
  final double progress;
  final bool justCompleted;
  final String? errorKey;

  String get activePath =>
      playingCleaned && item.hasEnhanced ? item.enhancedPath! : item.originalPath;

  EnhancementState copyWith({
    AudioItem? item,
    bool? playingCleaned,
    bool? isPlaying,
    Duration? position,
    Duration? duration,
    double? strength,
    bool? isProcessing,
    double? progress,
    bool? justCompleted,
    String? errorKey,
    bool clearError = false,
  }) {
    return EnhancementState(
      item: item ?? this.item,
      playingCleaned: playingCleaned ?? this.playingCleaned,
      isPlaying: isPlaying ?? this.isPlaying,
      position: position ?? this.position,
      duration: duration ?? this.duration,
      strength: strength ?? this.strength,
      isProcessing: isProcessing ?? this.isProcessing,
      progress: progress ?? this.progress,
      justCompleted: justCompleted ?? this.justCompleted,
      errorKey: clearError ? null : (errorKey ?? this.errorKey),
    );
  }
}
