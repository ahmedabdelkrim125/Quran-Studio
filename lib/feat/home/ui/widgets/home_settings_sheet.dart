import 'package:flutter/material.dart';
import 'package:quran_clear/core/const/app_text_styles.dart';
import 'package:quran_clear/core/localization/app_strings.dart';
import 'package:quran_clear/core/theme/app_palette.dart';
import 'package:quran_clear/core/utils/responsive_extension.dart';
import 'package:quran_clear/core/widgets/settings_bar.dart';

class HomeSettingsSheet extends StatelessWidget {
  const HomeSettingsSheet({super.key});

  static Future<void> show(BuildContext context) {
    final palette = context.colors;
    return showModalBottomSheet<void>(
      context: context,
      backgroundColor: palette.card,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28.r)),
      ),
      builder: (_) => const HomeSettingsSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    final strings = AppStrings.of(context);

    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 24.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: palette.border,
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
            SizedBox(height: 18.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  strings.settingsTitle,
                  style: AppTextStyles.cardTitle(context),
                ),
                const SettingsBar(),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
