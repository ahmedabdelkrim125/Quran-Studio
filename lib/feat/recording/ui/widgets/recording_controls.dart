import 'package:flutter/material.dart';
import 'package:quran_clear/core/const/app_icons.dart';
import 'package:quran_clear/core/const/app_text_styles.dart';
import 'package:quran_clear/core/localization/app_strings.dart';
import 'package:quran_clear/core/localization/audio_strings.dart';
import 'package:quran_clear/core/theme/app_palette.dart';
import 'package:quran_clear/core/utils/responsive_extension.dart';
import 'package:quran_clear/core/widgets/app_primary_button.dart';

class RecordingControls extends StatelessWidget {
  const RecordingControls({
    super.key,
    required this.isPaused,
    required this.isBusy,
    required this.onTogglePause,
    required this.onStopAndSave,
    required this.onCancel,
  });

  final bool isPaused;
  final bool isBusy;
  final VoidCallback onTogglePause;
  final VoidCallback onStopAndSave;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    final strings = AppStrings.of(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: 12.h,
      children: [
        Row(
          spacing: 12.w,
          children: [
            Expanded(
              child: AppPrimaryButton(
                label: isPaused ? strings.resumeLabel : strings.pauseLabel,
                icon: isPaused ? AppIcons.play : AppIcons.pause,
                outlined: true,
                onTap: isBusy ? onTogglePause : null,
              ),
            ),
            Expanded(
              child: AppPrimaryButton(
                label: strings.stopLabel,
                icon: AppIcons.stop,
                onTap: isBusy ? onStopAndSave : null,
              ),
            ),
          ],
        ),
        TextButton(
          onPressed: onCancel,
          child: Text(
            strings.cancel,
            style: AppTextStyles.caption(
              context,
            ).copyWith(color: palette.textSecondary),
          ),
        ),
      ],
    );
  }
}
