import 'package:flutter/material.dart';
import 'package:quran_clear/core/const/app_icons.dart';
import 'package:quran_clear/core/const/app_text_styles.dart';
import 'package:quran_clear/core/localization/app_strings.dart';
import 'package:quran_clear/core/localization/audio_strings.dart';
import 'package:quran_clear/core/theme/app_palette.dart';
import 'package:quran_clear/core/utils/responsive_extension.dart';

class LibraryEmptyView extends StatelessWidget {
  const LibraryEmptyView({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    final strings = AppStrings.of(context);

    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 28.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 84.r,
              height: 84.r,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: palette.surface,
                border: Border.all(color: palette.border),
              ),
              child: Icon(
                AppIcons.file,
                size: 38.r,
                color: palette.primary.withValues(alpha: 0.7),
              ),
            ),
            SizedBox(height: 18.h),
            Text(
              strings.libraryEmpty,
              style: AppTextStyles.cardTitle(context),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 6.h),
            Text(
              strings.libraryEmptyHint,
              style: AppTextStyles.homeSubtitle(context),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
