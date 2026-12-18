import 'package:flutter/material.dart';
import 'package:quran_clear/core/const/app_text_styles.dart';
import 'package:quran_clear/core/localization/app_strings.dart';
import 'package:quran_clear/core/localization/audio_strings.dart';
import 'package:quran_clear/core/theme/app_palette.dart';
import 'package:quran_clear/core/utils/responsive_extension.dart';
import 'package:quran_clear/core/widgets/app_surface_card.dart';

class StrengthSelectorCard extends StatelessWidget {
  const StrengthSelectorCard({
    super.key,
    required this.strength,
    required this.enabled,
    required this.onChanged,
  });

  final double strength;
  final bool enabled;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    final strings = AppStrings.of(context);

    return AppSurfaceCard(
      radius: 22.r,
      padding: EdgeInsets.all(16.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                strings.strengthTitle,
                style: AppTextStyles.actionCardTitle(context),
              ),
              Text(
                '${(strength * 100).round()}%',
                style: AppTextStyles.badgeLabel(
                  context,
                ).copyWith(color: palette.accent),
              ),
            ],
          ),
          SizedBox(height: 10.h),
          Row(
            spacing: 8.w,
            children: [
              _PresetChip(
                label: strings.strengthLight,
                selected: strength <= 0.32,
                onTap: enabled ? () => onChanged(0.25) : null,
              ),
              _PresetChip(
                label: strings.strengthBalanced,
                selected: strength > 0.32 && strength < 0.72,
                onTap: enabled ? () => onChanged(0.50) : null,
              ),
              _PresetChip(
                label: strings.strengthStrong,
                selected: strength >= 0.72,
                onTap: enabled ? () => onChanged(0.85) : null,
              ),
            ],
          ),
          SizedBox(height: 6.h),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: palette.primary,
              inactiveTrackColor: palette.trackBase,
              thumbColor: palette.accent,
            ),
            child: Slider(
              min: 0.1,
              max: 1.0,
              value: strength.clamp(0.1, 1.0),
              onChanged: enabled ? onChanged : null,
            ),
          ),
          Text(
            strings.strengthHint,
            style: AppTextStyles.actionCardSubtitle(context),
          ),
        ],
      ),
    );
  }
}

class _PresetChip extends StatelessWidget {
  const _PresetChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;

    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: EdgeInsets.symmetric(vertical: 8.h),
          decoration: BoxDecoration(
            color: selected
                ? palette.accent.withValues(alpha: 0.16)
                : palette.surface,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(
              color: selected ? palette.accent : palette.border,
            ),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: AppTextStyles.actionCardSubtitle(context).copyWith(
              color: selected ? palette.primary : palette.textSecondary,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
