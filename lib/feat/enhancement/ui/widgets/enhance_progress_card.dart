import 'package:flutter/material.dart';
import 'package:quran_clear/core/const/app_text_styles.dart';
import 'package:quran_clear/core/localization/app_strings.dart';
import 'package:quran_clear/core/localization/audio_strings.dart';
import 'package:quran_clear/core/theme/app_palette.dart';
import 'package:quran_clear/core/utils/responsive_extension.dart';
import 'package:quran_clear/core/widgets/app_surface_card.dart';

class EnhanceProgressCard extends StatelessWidget {
  const EnhanceProgressCard({super.key, required this.progress});

  final double progress;

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    final strings = AppStrings.of(context);

    return AppSurfaceCard(
      radius: 22.r,
      padding: EdgeInsets.all(18.r),
      backgroundColor: palette.bannerSurface,
      borderColor: palette.accent.withValues(alpha: 0.3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                strings.processing,
                style: AppTextStyles.actionCardTitle(context),
              ),
              Text(
                '${(progress * 100).round()}%',
                style: AppTextStyles.badgeLabel(
                  context,
                ).copyWith(color: palette.accent),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          ClipRRect(
            borderRadius: BorderRadius.circular(8.r),
            child: LinearProgressIndicator(
              value: progress > 0.08 ? progress : null,
              minHeight: 7.h,
              backgroundColor: palette.trackBase,
              valueColor: AlwaysStoppedAnimation(palette.accent),
            ),
          ),
          SizedBox(height: 10.h),
          Text(
            strings.processingHint,
            style: AppTextStyles.actionCardSubtitle(context),
          ),
        ],
      ),
    );
  }
}
