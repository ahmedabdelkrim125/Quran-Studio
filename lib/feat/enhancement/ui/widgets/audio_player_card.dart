import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:quran_clear/core/const/app_icons.dart';
import 'package:quran_clear/core/const/app_text_styles.dart';
import 'package:quran_clear/core/theme/app_palette.dart';
import 'package:quran_clear/core/utils/format_utils.dart';
import 'package:quran_clear/core/utils/responsive_extension.dart';
import 'package:quran_clear/core/widgets/app_circle_icon_button.dart';
import 'package:quran_clear/core/widgets/app_surface_card.dart';

class AudioPlayerCard extends StatelessWidget {
  const AudioPlayerCard({
    super.key,
    required this.title,
    required this.isPlaying,
    required this.position,
    required this.duration,
    required this.onTogglePlay,
    required this.onSeek,
  });

  final String title;
  final bool isPlaying;
  final Duration position;
  final Duration duration;
  final VoidCallback onTogglePlay;
  final ValueChanged<Duration> onSeek;

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    final totalMs = math.max(1, duration.inMilliseconds);
    final currentMs = position.inMilliseconds.clamp(0, totalMs);

    return AppSurfaceCard(
      radius: 24.r,
      padding: EdgeInsets.all(18.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            spacing: 12.w,
            children: [
              AppCircleIconButton(
                icon: isPlaying ? AppIcons.pause : AppIcons.play,
                size: 54.r,
                iconSize: 24.r,
                backgroundColor: palette.primary,
                iconColor: palette.onPrimary,
                onTap: onTogglePlay,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.cardTitle(
                        context,
                      ).copyWith(fontSize: 17.sp),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      '${formatDuration(position)} / ${formatDuration(duration)}',
                      style: AppTextStyles.actionCardSubtitle(context).copyWith(
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 10.h),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: palette.accent,
              inactiveTrackColor: palette.trackBase,
              thumbColor: palette.primary,
              overlayColor: palette.accent.withValues(alpha: 0.16),
              trackHeight: 4.h,
            ),
            child: Slider(
              min: 0,
              max: totalMs.toDouble(),
              value: currentMs.toDouble(),
              onChanged: (val) => onSeek(Duration(milliseconds: val.round())),
            ),
          ),
        ],
      ),
    );
  }
}
