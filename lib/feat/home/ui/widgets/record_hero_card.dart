import 'package:flutter/material.dart';
import 'package:solar_icons/solar_icons.dart';
import 'package:quran_clear/core/const/app_text_styles.dart';
import 'package:quran_clear/core/localization/app_strings.dart';
import 'package:quran_clear/core/theme/app_palette.dart';
import 'package:quran_clear/core/utils/responsive_extension.dart';
import 'package:quran_clear/core/widgets/app_surface_card.dart';

import 'home_soundwave_bars.dart';

class RecordHeroCard extends StatelessWidget {
  const RecordHeroCard({super.key, required this.onRecordTap});

  final VoidCallback onRecordTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    final strings = AppStrings.of(context);

    return AppSurfaceCard(
      width: double.infinity,
      radius: 28.r,
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 24.h),
      onTap: onRecordTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Flexible(child: HomeSoundwaveBars(mirrored: false)),
              SizedBox(width: 8.w),
              _RecordMicCircle(
                ringColor: palette.accent,
                innerColor: palette.card,
                iconColor: palette.primary,
              ),
              SizedBox(width: 8.w),
              const Flexible(child: HomeSoundwaveBars(mirrored: true)),
            ],
          ),
          SizedBox(height: 18.h),
          Text(
            strings.startRecording,
            style: AppTextStyles.heroCardTitle(context),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 4.h),
          Text(
            strings.tapToRecord,
            style: AppTextStyles.homeSubtitle(context),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _RecordMicCircle extends StatelessWidget {
  const _RecordMicCircle({
    required this.ringColor,
    required this.innerColor,
    required this.iconColor,
  });

  final Color ringColor;
  final Color innerColor;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 112.r,
      height: 112.r,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: innerColor,
        border: Border.all(color: ringColor, width: 3.2.r),
        boxShadow: [
          BoxShadow(
            color: ringColor.withValues(alpha: 0.28),
            blurRadius: 24,
            spreadRadius: 3,
          ),
          BoxShadow(
            color: iconColor.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Center(
        child: Icon(
          SolarIconsBold.microphoneLarge,
          size: 50.r,
          color: iconColor,
        ),
      ),
    );
  }
}
