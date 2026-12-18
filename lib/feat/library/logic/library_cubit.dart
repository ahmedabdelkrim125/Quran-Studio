import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/models/audio_item.dart';
import '../data/repo/library_repo.dart';
import 'library_state.dart';

class LibraryCubit extends Cubit<LibraryState> {
  LibraryCubit(this._repo) : super(const LibraryState()) {
    _completeSub = _player.onPlayerComplete.listen((_) {
      if (!isClosed) {
        emit(state.copyWith(clearPlayingId: true, isPlaying: false));
      }
    });
  }

  final LibraryRepo _repo;
  final AudioPlayer _player = AudioPlayer();
  StreamSubscription<void>? _completeSub;

  Future<void> load() async {
    emit(state.copyWith(isLoading: true));
    final items = await _repo.getAll();
    if (!isClosed) {
      emit(state.copyWith(items: items, isLoading: false));
    }
  }

  Future<void> togglePlay(AudioItem item) async {
    if (state.playingId == item.id && state.isPlaying) {
      await _player.pause();
      emit(state.copyWith(isPlaying: false));
      return;
    }

    if (state.playingId == item.id && !state.isPlaying) {
      await _player.resume();
      emit(state.copyWith(isPlaying: true));
      return;
    }

    final path = item.enhancedPath ?? item.originalPath;
    await _player.stop();
    await _player.play(DeviceFileSource(path));
    emit(state.copyWith(playingId: item.id, isPlaying: true));
  }

  Future<void> stopPlayback() async {
    await _player.stop();
    if (!isClosed) {
      emit(state.copyWith(clearPlayingId: true, isPlaying: false));
    }
  }

  Future<void> deleteItem(AudioItem item) async {
    if (state.playingId == item.id) {
      await stopPlayback();
    }
    await _repo.deleteItem(item);
    await load();
  }

  @override
  Future<void> close() async {
    await _completeSub?.cancel();
    await _player.dispose();
    return super.close();
  }
}
