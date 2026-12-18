import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quran_clear/feat/library/data/repo/library_repo.dart';

import '../data/repo/recording_repo.dart';
import 'recording_state.dart';

class RecordingCubit extends Cubit<RecordingState> {
  RecordingCubit(this._recordingRepo, this._libraryRepo)
      : super(
          RecordingState(
            amplitudes: List<double>.filled(_barCount, 0.10),
          ),
        );

  static const int _barCount = 34;

  final RecordingRepo _recordingRepo;
  final LibraryRepo _libraryRepo;

  Timer? _timer;
  StreamSubscription<double>? _ampSub;

  Future<void> start() async {
    try {
      final permission = await _recordingRepo.ensurePermission();
      if (isClosed) return;

      if (permission != MicPermissionResult.granted) {
        emit(
          state.copyWith(
            status: RecordingStatus.permissionDenied,
            isPermanentlyDenied:
                permission == MicPermissionResult.permanentlyDenied,
          ),
        );
        return;
      }

      await _recordingRepo.startRecording();
      if (isClosed) return;

      _startTimer();
      _listenAmplitude();
      emit(
        state.copyWith(
          status: RecordingStatus.recording,
          elapsed: Duration.zero,
          amplitudes: List<double>.filled(_barCount, 0.10),
        ),
      );
    } catch (_) {
      if (!isClosed) {
        emit(state.copyWith(status: RecordingStatus.error));
      }
    }
  }

  Future<void> togglePause() async {
    if (state.isRecording) {
      await _recordingRepo.pauseRecording();
      _timer?.cancel();
      if (!isClosed) emit(state.copyWith(status: RecordingStatus.paused));
    } else if (state.isPaused) {
      await _recordingRepo.resumeRecording();
      _startTimer();
      if (!isClosed) emit(state.copyWith(status: RecordingStatus.recording));
    }
  }

  Future<void> stopAndSave() async {
    if (!state.isBusy) return;
    _timer?.cancel();
    await _ampSub?.cancel();
    emit(state.copyWith(status: RecordingStatus.saving));

    try {
      final path = await _recordingRepo.stopRecording();
      if (path == null || path.isEmpty) {
        if (!isClosed) emit(state.copyWith(status: RecordingStatus.error));
        return;
      }

      final item = await _libraryRepo.saveRecording(
        filePath: path,
        duration: state.elapsed,
      );
      if (!isClosed) {
        emit(state.copyWith(status: RecordingStatus.saved, savedItem: item));
      }
    } catch (_) {
      if (!isClosed) emit(state.copyWith(status: RecordingStatus.error));
    }
  }

  Future<void> cancel() async {
    _timer?.cancel();
    await _ampSub?.cancel();
    await _recordingRepo.cancelRecording();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!isClosed && state.isRecording) {
        emit(
          state.copyWith(
            elapsed: state.elapsed + const Duration(seconds: 1),
          ),
        );
      }
    });
  }

  void _listenAmplitude() {
    _ampSub?.cancel();
    _ampSub = _recordingRepo.amplitudeStream().listen((value) {
      if (isClosed || !state.isRecording) return;
      final next = List<double>.from(state.amplitudes.skip(1))..add(value);
      emit(state.copyWith(amplitudes: next));
    });
  }

  @override
  Future<void> close() async {
    _timer?.cancel();
    await _ampSub?.cancel();
    await _recordingRepo.cancelRecording();
    await _recordingRepo.dispose();
    return super.close();
  }
}
