import 'package:flutter/material.dart';
import 'package:solar_icons/solar_icons.dart';
import 'package:quran_clear/core/const/app_text_styles.dart';
import 'package:quran_clear/core/theme/app_palette.dart';
import 'package:quran_clear/core/utils/responsive_extension.dart';
import 'package:quran_clear/core/widgets/app_surface_card.dart';

class HomeActionCard extends StatelessWidget {
  const HomeActionCard({
    super.key,
    required this.iconWidget,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final Widget iconWidget;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return AppSurfaceCard(
      radius: 22.r,
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 16.h),
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          iconWidget,
          SizedBox(height: 12.h),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.actionCardTitle(context),
                    ),
                    SizedBox(height: 3.h),
                    Text(
                      subtitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.actionCardSubtitle(context),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 4.w),
              Icon(
                isRtl
                    ? SolarIconsOutline.altArrowLeft
                    : SolarIconsOutline.altArrowRight,
                size: 16.r,
                color: palette.primary,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
