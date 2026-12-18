import '../data/models/audio_item.dart';

class LibraryState {
  const LibraryState({
    this.items = const [],
    this.isLoading = true,
    this.playingId,
    this.isPlaying = false,
  });

  final List<AudioItem> items;
  final bool isLoading;
  final String? playingId;
  final bool isPlaying;

  LibraryState copyWith({
    List<AudioItem>? items,
    bool? isLoading,
    String? playingId,
    bool clearPlayingId = false,
    bool? isPlaying,
  }) {
    return LibraryState(
      items: items ?? this.items,
      isLoading: isLoading ?? this.isLoading,
      playingId: clearPlayingId ? null : (playingId ?? this.playingId),
      isPlaying: isPlaying ?? this.isPlaying,
    );
  }
}
