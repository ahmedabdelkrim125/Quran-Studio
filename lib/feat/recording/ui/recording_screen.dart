import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quran_clear/core/const/app_icons.dart';
import 'package:quran_clear/core/localization/app_strings.dart';
import 'package:quran_clear/core/localization/audio_strings.dart';
import 'package:quran_clear/core/routing/app_routes.dart';
import 'package:quran_clear/core/theme/app_palette.dart';
import 'package:quran_clear/core/utils/responsive_extension.dart';
import 'package:quran_clear/core/widgets/app_loader.dart';
import 'package:quran_clear/core/widgets/app_screen_scaffold.dart';
import 'package:quran_clear/core/widgets/app_snackbar.dart';

import '../logic/recording_cubit.dart';
import '../logic/recording_state.dart';
import 'widgets/recording_controls.dart';
import 'widgets/recording_permission_view.dart';
import 'widgets/recording_timer_badge.dart';
import 'widgets/recording_waveform.dart';

class RecordingScreen extends StatefulWidget {
  const RecordingScreen({super.key});

  @override
  State<RecordingScreen> createState() => _RecordingScreenState();
}

class _RecordingScreenState extends State<RecordingScreen> {
  @override
  void initState() {
    super.initState();
    context.read<RecordingCubit>().start();
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    final strings = AppStrings.of(context);

    return AppScreenScaffold(
      title: strings.recordingTitle,
      child: BlocConsumer<RecordingCubit, RecordingState>(
        listener: (context, state) {
          if (state.status == RecordingStatus.saved && state.savedItem != null) {
            Navigator.of(context).pushReplacementNamed(
              AppRoutes.enhancement,
              arguments: state.savedItem,
            );
          } else if (state.status == RecordingStatus.error) {
            AppSnackBar.error(
              context,
              strings.recordingTitle,
              strings.recordFailed,
            );
          }
        },
        builder: (context, state) {
          if (state.status == RecordingStatus.permissionDenied) {
            return RecordingPermissionView(
              isPermanentlyDenied: state.isPermanentlyDenied,
              onRetry: () => context.read<RecordingCubit>().start(),
            );
          }

          if (state.status == RecordingStatus.saving) {
            return const AppLoader();
          }

          return Column(
            children: [
              const Spacer(),
              Container(
                width: 96.r,
                height: 96.r,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: palette.card,
                  border: Border.all(
                    color: state.isRecording ? palette.accent : palette.border,
                    width: 3.r,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: palette.accent.withValues(
                        alpha: state.isRecording ? 0.28 : 0.08,
                      ),
                      blurRadius: 24,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Icon(
                  AppIcons.mic,
                  size: 44.r,
                  color: palette.primary,
                ),
              ),
              SizedBox(height: 22.h),
              RecordingTimerBadge(state: state),
              SizedBox(height: 28.h),
              RecordingWaveform(
                amplitudes: state.amplitudes,
                active: state.isRecording,
              ),
              const Spacer(),
              RecordingControls(
                isPaused: state.isPaused,
                isBusy: state.isBusy,
                onTogglePause: () =>
                    context.read<RecordingCubit>().togglePause(),
                onStopAndSave: () =>
                    context.read<RecordingCubit>().stopAndSave(),
                onCancel: () async {
                  await context.read<RecordingCubit>().cancel();
                  if (context.mounted) Navigator.maybePop(context);
                },
              ),
            ],
          );
        },
      ),
    );
  }
}
