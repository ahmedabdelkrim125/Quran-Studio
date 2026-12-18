import 'package:flutter/material.dart';
import 'package:solar_icons/solar_icons.dart';
import 'package:quran_clear/core/const/app_text_styles.dart';
import 'package:quran_clear/core/localization/app_strings.dart';
import 'package:quran_clear/core/theme/app_palette.dart';
import 'package:quran_clear/core/utils/responsive_extension.dart';
import 'package:quran_clear/core/widgets/app_circle_icon_button.dart';

class HomeTopBar extends StatelessWidget {
  const HomeTopBar({super.key, required this.onSettingsTap});

  final VoidCallback onSettingsTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    final strings = AppStrings.of(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
          decoration: BoxDecoration(
            color: palette.card,
            borderRadius: BorderRadius.circular(24.r),
            border: Border.all(color: palette.border),
            boxShadow: [
              BoxShadow(
                color: palette.shadow,
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: 8.w,
            children: [
              Icon(SolarIconsBold.moon, size: 18.r, color: palette.accent),
              Text(
                strings.ramadanBadge,
                style: AppTextStyles.badgeLabel(context),
              ),
            ],
          ),
        ),
        AppCircleIconButton(
          icon: SolarIconsBold.settings,
          size: 44.r,
          iconSize: 22.r,
          backgroundColor: palette.surface,
          borderColor: palette.border,
          iconColor: palette.primary,
          semanticLabel: strings.settingsTitle,
          onTap: onSettingsTap,
        ),
      ],
    );
  }
}
