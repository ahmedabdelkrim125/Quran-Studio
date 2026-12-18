import '../models/audio_item.dart';

abstract interface class LibraryRepo {
  Future<List<AudioItem>> getAll();

  Future<AudioItem> saveRecording({
    required String filePath,
    required Duration duration,
  });

  Future<AudioItem> importAudioFile({
    required String sourcePath,
    required String originalName,
  });

  Future<AudioItem> markEnhanced({
    required String id,
    required String enhancedPath,
    required double strength,
  });

  Future<void> deleteItem(AudioItem item);
}
