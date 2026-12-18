import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:quran_clear/core/const/app_icons.dart';
import 'package:quran_clear/core/const/app_text_styles.dart';
import 'package:quran_clear/core/localization/app_strings.dart';
import 'package:quran_clear/core/localization/audio_strings.dart';
import 'package:quran_clear/core/theme/app_palette.dart';
import 'package:quran_clear/core/utils/responsive_extension.dart';
import 'package:quran_clear/core/widgets/app_primary_button.dart';

class RecordingPermissionView extends StatelessWidget {
  const RecordingPermissionView({
    super.key,
    required this.isPermanentlyDenied,
    required this.onRetry,
  });

  final bool isPermanentlyDenied;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    final strings = AppStrings.of(context);

    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 84.r,
              height: 84.r,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: palette.surface,
                border: Border.all(color: palette.accent, width: 2),
              ),
              child: Icon(AppIcons.mic, size: 38.r, color: palette.primary),
            ),
            SizedBox(height: 18.h),
            Text(
              strings.micPermissionTitle,
              style: AppTextStyles.cardTitle(context),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 8.h),
            Text(
              strings.micPermissionMessage,
              style: AppTextStyles.homeSubtitle(context),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 24.h),
            AppPrimaryButton(
              label: isPermanentlyDenied ? strings.openSettings : strings.retry,
              onTap: () async {
                if (isPermanentlyDenied) {
                  await openAppSettings();
                } else {
                  onRetry();
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
