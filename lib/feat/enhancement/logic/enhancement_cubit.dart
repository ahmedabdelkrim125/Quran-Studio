import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quran_clear/core/files/share_helper.dart';
import 'package:quran_clear/feat/library/data/models/audio_item.dart';
import 'package:quran_clear/feat/library/data/repo/library_repo.dart';

import '../data/repo/enhancement_repo.dart';
import 'enhancement_state.dart';

class EnhancementCubit extends Cubit<EnhancementState> {
  EnhancementCubit(
    AudioItem item,
    this._enhancementRepo,
    this._libraryRepo,
  ) : super(
          EnhancementState(
            item: item,
            playingCleaned: item.hasEnhanced,
            duration: item.duration,
            strength: item.cleanStrength ?? 0.45,
          ),
        ) {
    _posSub = _player.onPositionChanged.listen((pos) {
      if (!isClosed) emit(state.copyWith(position: pos));
    });
    _durSub = _player.onDurationChanged.listen((dur) {
      if (!isClosed && dur > Duration.zero) {
        emit(state.copyWith(duration: dur));
      }
    });
    _completeSub = _player.onPlayerComplete.listen((_) {
      if (!isClosed) {
        emit(state.copyWith(isPlaying: false, position: Duration.zero));
      }
    });
    _prepareSource(state.activePath);
  }

  final EnhancementRepo _enhancementRepo;
  final LibraryRepo _libraryRepo;
  final AudioPlayer _player = AudioPlayer();

  StreamSubscription<Duration>? _posSub;
  StreamSubscription<Duration>? _durSub;
  StreamSubscription<void>? _completeSub;

  Future<void> _prepareSource(String path) async {
    try {
      await _player.setSourceDeviceFile(path);
      final dur = await _player.getDuration();
      if (!isClosed && dur != null && dur > Duration.zero) {
        emit(state.copyWith(duration: dur));
      }
    } catch (_) {}
  }

  Future<void> togglePlay() async {
    if (state.isProcessing) return;
    if (state.isPlaying) {
      await _player.pause();
      emit(state.copyWith(isPlaying: false));
      return;
    }

    if (state.position >= state.duration && state.duration > Duration.zero) {
      await _player.seek(Duration.zero);
    }
    await _player.play(DeviceFileSource(state.activePath), position: state.position);
    emit(state.copyWith(isPlaying: true));
  }

  Future<void> seek(Duration target) async {
    await _player.seek(target);
    if (!isClosed) emit(state.copyWith(position: target));
  }

  /// Switches between Original and Cleaned at the exact same timestamp for A/B.
  Future<void> switchSource(bool cleaned) async {
    if (cleaned && !state.item.hasEnhanced) return;
    if (state.playingCleaned == cleaned) return;

    final resumePos = state.position;
    final wasPlaying = state.isPlaying;

    await _player.stop();
    emit(state.copyWith(playingCleaned: cleaned, isPlaying: false));

    final nextPath = state.activePath;
    await _player.setSourceDeviceFile(nextPath);
    if (resumePos > Duration.zero) {
      await _player.seek(resumePos);
    }
    if (wasPlaying) {
      await _player.resume();
      if (!isClosed) emit(state.copyWith(isPlaying: true));
    }
  }

  void setStrength(double value) {
    emit(state.copyWith(strength: value.clamp(0.0, 1.0)));
  }

  Future<void> startEnhancement() async {
    if (state.isProcessing) return;

    await _player.stop();
    emit(
      state.copyWith(
        isPlaying: false,
        isProcessing: true,
        progress: 0.05,
        justCompleted: false,
        clearError: true,
      ),
    );

    try {
      final cleanPath = await _enhancementRepo.enhanceAudio(
        inputPath: state.item.originalPath,
        strength: state.strength,
        expectedDuration: state.duration > Duration.zero ? state.duration : null,
        onProgress: (p) {
          if (!isClosed) emit(state.copyWith(progress: p));
        },
      );

      final updated = await _libraryRepo.markEnhanced(
        id: state.item.id,
        enhancedPath: cleanPath,
        strength: state.strength,
      );

      if (isClosed) return;
      emit(
        state.copyWith(
          item: updated,
          playingCleaned: true,
          isProcessing: false,
          progress: 1.0,
          position: Duration.zero,
          justCompleted: true,
        ),
      );
      await _prepareSource(cleanPath);
    } on UnsupportedError {
      if (!isClosed) {
        emit(
          state.copyWith(
            isProcessing: false,
            errorKey: 'unsupported_desktop',
          ),
        );
      }
    } catch (_) {
      if (!isClosed) {
        emit(
          state.copyWith(
            isProcessing: false,
            errorKey: 'enhance_failed',
          ),
        );
      }
    }
  }

  void ackCompleted() {
    if (state.justCompleted) {
      emit(state.copyWith(justCompleted: false));
    }
  }

  Future<void> shareAudio({required bool cleaned}) async {
    final path = cleaned && state.item.hasEnhanced
        ? state.item.enhancedPath!
        : state.item.originalPath;
    await ShareHelper.shareAudio(path);
  }

  @override
  Future<void> close() async {
    await _posSub?.cancel();
    await _durSub?.cancel();
    await _completeSub?.cancel();
    await _player.dispose();
    return super.close();
  }
}
