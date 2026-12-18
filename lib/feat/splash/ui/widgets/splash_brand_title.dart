import 'package:flutter/material.dart';
import 'package:quran_clear/core/const/app_text_styles.dart';
import 'package:quran_clear/core/localization/app_strings.dart';
import 'package:quran_clear/core/theme/app_palette.dart';
import 'package:quran_clear/core/utils/responsive_extension.dart';

class SplashBrandTitle extends StatelessWidget {
  const SplashBrandTitle({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    final strings = AppStrings.of(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: '${strings.appNameFirst} ',
                style: AppTextStyles.appBrandTitle(context),
              ),
              TextSpan(
                text: strings.appNameSecond,
                style: AppTextStyles.appBrandTitle(
                  context,
                ).copyWith(color: palette.accent),
              ),
            ],
          ),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 8.h),
        Text(
          strings.splashTagline,
          style: AppTextStyles.homeSubtitle(context),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
