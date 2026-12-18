import 'package:flutter/material.dart';
import 'package:quran_clear/core/const/app_text_styles.dart';
import 'package:quran_clear/core/localization/app_strings.dart';
import 'package:quran_clear/core/theme/app_palette.dart';
import 'package:quran_clear/core/utils/responsive_extension.dart';
import 'package:quran_clear/core/widgets/app_surface_card.dart';

import 'home_mushaf_illustration.dart';

class HomeBottomBanner extends StatelessWidget {
  const HomeBottomBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    final strings = AppStrings.of(context);

    return AppSurfaceCard(
      width: double.infinity,
      radius: 26.r,
      backgroundColor: palette.bannerSurface,
      borderColor: palette.accent.withValues(alpha: 0.22),
      padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 16.h),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  strings.bannerTitle,
                  style: AppTextStyles.bannerTitle(context),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 2.h),
                Text(
                  strings.bannerSubtitle,
                  style: AppTextStyles.bannerSubtitle(context),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 10.h),
                _OrnamentDivider(color: palette.accent),
              ],
            ),
          ),
          SizedBox(width: 12.w),
          const HomeMushafIllustration(),
        ],
      ),
    );
  }
}

class _OrnamentDivider extends StatelessWidget {
  const _OrnamentDivider({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 48.w,
          height: 1.2,
          color: color.withValues(alpha: 0.45),
        ),
        SizedBox(width: 6.w),
        Transform.rotate(
          angle: 0.785398,
          child: Container(
            width: 6.r,
            height: 6.r,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(1.5),
            ),
          ),
        ),
        SizedBox(width: 6.w),
        Container(
          width: 48.w,
          height: 1.2,
          color: color.withValues(alpha: 0.45),
        ),
      ],
    );
  }
}
