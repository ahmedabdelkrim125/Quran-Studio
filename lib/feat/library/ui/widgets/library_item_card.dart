import 'package:flutter/material.dart';
import 'package:quran_clear/core/const/app_icons.dart';
import 'package:quran_clear/core/const/app_text_styles.dart';
import 'package:quran_clear/core/localization/app_strings.dart';
import 'package:quran_clear/core/localization/audio_strings.dart';
import 'package:quran_clear/core/theme/app_palette.dart';
import 'package:quran_clear/core/utils/format_utils.dart';
import 'package:quran_clear/core/utils/responsive_extension.dart';
import 'package:quran_clear/core/widgets/app_circle_icon_button.dart';
import 'package:quran_clear/core/widgets/app_surface_card.dart';

import '../../data/models/audio_item.dart';

class LibraryItemCard extends StatelessWidget {
  const LibraryItemCard({
    super.key,
    required this.item,
    required this.isPlaying,
    required this.onTap,
    required this.onPlayTap,
    required this.onDeleteTap,
  });

  final AudioItem item;
  final bool isPlaying;
  final VoidCallback onTap;
  final VoidCallback onPlayTap;
  final VoidCallback onDeleteTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    final strings = AppStrings.of(context);

    final metaParts = <String>[
      if (item.durationMs > 0) formatDuration(item.duration),
      formatBytes(item.sizeBytes),
      formatDate(item.createdAt),
    ];

    return AppSurfaceCard(
      radius: 20.r,
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
      onTap: onTap,
      child: Row(
        spacing: 12.w,
        children: [
          AppCircleIconButton(
            icon: isPlaying ? AppIcons.pause : AppIcons.play,
            size: 46.r,
            iconSize: 22.r,
            backgroundColor: isPlaying ? palette.primary : palette.surface,
            borderColor: palette.border,
            iconColor: isPlaying ? palette.onPrimary : palette.primary,
            onTap: onPlayTap,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  spacing: 8.w,
                  children: [
                    Flexible(
                      child: Text(
                        item.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.actionCardTitle(context),
                      ),
                    ),
                    if (item.hasEnhanced)
                      _BadgeChip(
                        label: strings.enhancedBadge,
                        color: palette.accent,
                      )
                    else if (item.isImported)
                      _BadgeChip(
                        label: strings.importedBadge,
                        color: palette.primary,
                      ),
                  ],
                ),
                SizedBox(height: 4.h),
                Text(
                  metaParts.join('  •  '),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.actionCardSubtitle(context),
                ),
              ],
            ),
          ),
          AppCircleIconButton(
            icon: AppIcons.delete,
            size: 38.r,
            iconSize: 18.r,
            backgroundColor: palette.surface,
            iconColor: palette.error,
            onTap: onDeleteTap,
          ),
        ],
      ),
    );
  }
}

class _BadgeChip extends StatelessWidget {
  const _BadgeChip({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Text(
        label,
        style: AppTextStyles.actionCardSubtitle(
          context,
        ).copyWith(color: color, fontWeight: FontWeight.w700),
      ),
    );
  }
}
