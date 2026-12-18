import 'package:flutter/material.dart';
import 'package:quran_clear/core/const/app_text_styles.dart';
import 'package:quran_clear/core/localization/app_strings.dart';
import 'package:quran_clear/core/localization/audio_strings.dart';
import 'package:quran_clear/core/theme/app_palette.dart';
import 'package:quran_clear/core/utils/responsive_extension.dart';

class AbToggleBar extends StatelessWidget {
  const AbToggleBar({
    super.key,
    required this.playingCleaned,
    required this.hasEnhanced,
    required this.onSelect,
  });

  final bool playingCleaned;
  final bool hasEnhanced;
  final ValueChanged<bool> onSelect;

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    final strings = AppStrings.of(context);

    return Container(
      padding: EdgeInsets.all(4.r),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(color: palette.border),
      ),
      child: Row(
        children: [
          Expanded(
            child: _SegmentTab(
              label: strings.originalLabel,
              selected: !playingCleaned,
              enabled: true,
              onTap: () => onSelect(false),
            ),
          ),
          Expanded(
            child: _SegmentTab(
              label: strings.enhancedLabel,
              selected: playingCleaned,
              enabled: hasEnhanced,
              onTap: () => onSelect(true),
            ),
          ),
        ],
      ),
    );
  }
}

class _SegmentTab extends StatelessWidget {
  const _SegmentTab({
    required this.label,
    required this.selected,
    required this.enabled,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;

    return GestureDetector(
      onTap: enabled ? onTap : null,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(vertical: 10.h),
        decoration: BoxDecoration(
          color: selected ? palette.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(14.r),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: AppTextStyles.badgeLabel(context).copyWith(
            color: selected
                ? palette.onPrimary
                : enabled
                    ? palette.text
                    : palette.hint,
          ),
        ),
      ),
    );
  }
}
