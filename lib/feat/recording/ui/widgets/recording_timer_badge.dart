import 'package:flutter/material.dart';
import 'package:quran_clear/core/const/app_text_styles.dart';
import 'package:quran_clear/core/localization/app_strings.dart';
import 'package:quran_clear/core/localization/audio_strings.dart';
import 'package:quran_clear/core/theme/app_palette.dart';
import 'package:quran_clear/core/utils/format_utils.dart';
import 'package:quran_clear/core/utils/responsive_extension.dart';

import '../../logic/recording_state.dart';

class RecordingTimerBadge extends StatelessWidget {
  const RecordingTimerBadge({super.key, required this.state});

  final RecordingState state;

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    final strings = AppStrings.of(context);

    final label = switch (state.status) {
      RecordingStatus.recording => strings.recordingNow,
      RecordingStatus.paused => strings.recordingPaused,
      RecordingStatus.saving => strings.recordingSaving,
      _ => strings.recordingReady,
    };

    final dotColor = state.isRecording ? palette.error : palette.accent;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 7.h),
          decoration: BoxDecoration(
            color: palette.surface,
            borderRadius: BorderRadius.circular(20.r),
            border: Border.all(color: palette.border),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: 8.w,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                width: 9.r,
                height: 9.r,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: dotColor,
                ),
              ),
              Text(label, style: AppTextStyles.badgeLabel(context)),
            ],
          ),
        ),
        SizedBox(height: 16.h),
        Text(
          formatDuration(state.elapsed),
          style: AppTextStyles.appBrandTitle(context).copyWith(
            fontSize: 42.sp,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
      ],
    );
  }
}
