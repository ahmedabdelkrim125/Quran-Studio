import 'dart:convert';
import 'dart:io';

import 'package:quran_clear/core/files/app_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/audio_item.dart';
import 'library_repo.dart';

class LibraryRepoImpl implements LibraryRepo {
  LibraryRepoImpl(this._prefs);

  final SharedPreferences _prefs;

  static const String _storageKey = 'audio_library_items';

  @override
  Future<List<AudioItem>> getAll() async {
    final raw = _prefs.getString(_storageKey);
    if (raw == null || raw.isEmpty) return [];

    final decoded = jsonDecode(raw) as List<dynamic>;
    final valid = <AudioItem>[];

    for (final entry in decoded) {
      final item = AudioItem.fromJson(entry as Map<String, dynamic>);
      if (await File(item.originalPath).exists()) {
        final hasClean = item.enhancedPath != null &&
            await File(item.enhancedPath!).exists();
        valid.add(
          hasClean
              ? item
              : AudioItem(
                  id: item.id,
                  title: item.title,
                  originalPath: item.originalPath,
                  createdAt: item.createdAt,
                  durationMs: item.durationMs,
                  sizeBytes: item.sizeBytes,
                  isImported: item.isImported,
                ),
        );
      }
    }

    valid.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    await _persist(valid);
    return valid;
  }

  @override
  Future<AudioItem> saveRecording({
    required String filePath,
    required Duration duration,
  }) async {
    final file = File(filePath);
    final size = await file.exists() ? await file.length() : 0;
    final now = DateTime.now();

    final item = AudioItem(
      id: now.microsecondsSinceEpoch.toString(),
      title: AppStorage.baseName(filePath),
      originalPath: filePath,
      createdAt: now,
      durationMs: duration.inMilliseconds,
      sizeBytes: size,
      isImported: false,
    );

    final items = await getAll();
    items.insert(0, item);
    await _persist(items);
    return item;
  }

  @override
  Future<AudioItem> importAudioFile({
    required String sourcePath,
    required String originalName,
  }) async {
    final source = File(sourcePath);
    final dir = await AppStorage.recordings();
    final now = DateTime.now();
    final ext = AppStorage.extension(originalName);
    final base = AppStorage.baseName(originalName);
    final targetPath = '${dir.path}/${base}_${AppStorage.stamp(now)}.$ext';

    final copied = await source.copy(targetPath);
    final size = await copied.length();

    final item = AudioItem(
      id: now.microsecondsSinceEpoch.toString(),
      title: base,
      originalPath: copied.path,
      createdAt: now,
      durationMs: 0,
      sizeBytes: size,
      isImported: true,
    );

    final items = await getAll();
    items.insert(0, item);
    await _persist(items);
    return item;
  }

  @override
  Future<AudioItem> markEnhanced({
    required String id,
    required String enhancedPath,
    required double strength,
  }) async {
    final items = await getAll();
    final idx = items.indexWhere((e) => e.id == id);
    if (idx < 0) {
      throw StateError('Audio item not found: $id');
    }

    final updated = items[idx].copyWith(
      enhancedPath: enhancedPath,
      cleanStrength: strength,
    );
    items[idx] = updated;
    await _persist(items);
    return updated;
  }

  @override
  Future<void> deleteItem(AudioItem item) async {
    final orig = File(item.originalPath);
    if (await orig.exists()) await orig.delete();

    if (item.enhancedPath != null) {
      final clean = File(item.enhancedPath!);
      if (await clean.exists()) await clean.delete();
    }

    final items = await getAll();
    items.removeWhere((e) => e.id == item.id);
    await _persist(items);
  }

  Future<void> _persist(List<AudioItem> items) async {
    final encoded = jsonEncode(items.map((e) => e.toJson()).toList());
    await _prefs.setString(_storageKey, encoded);
  }
}
