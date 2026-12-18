import 'package:flutter/material.dart';
import 'package:quran_clear/core/theme/app_palette.dart';
import 'package:quran_clear/core/utils/responsive_extension.dart';

/// Decorative symmetrical audio waveform bars flanking the record button.
class HomeSoundwaveBars extends StatelessWidget {
  const HomeSoundwaveBars({super.key, required this.mirrored});

  final bool mirrored;

  static const List<double> _heights = [
    0.22,
    0.34,
    0.58,
    0.40,
    0.72,
    0.96,
    0.46,
    0.66,
    0.84,
    0.52,
    0.36,
    0.24,
  ];

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    final bars = mirrored ? _heights.reversed.toList() : _heights;

    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      spacing: 3.w,
      children: [
        for (var i = 0; i < bars.length; i++)
          _WaveBar(
            height: 62.h * bars[i],
            color: palette.primary.withValues(
              alpha: _opacityForIndex(i, bars.length),
            ),
          ),
      ],
    );
  }

  double _opacityForIndex(int index, int count) {
    final progress = mirrored
        ? (index / (count - 1))
        : 1 - (index / (count - 1));
    return (0.10 + progress * 0.24).clamp(0.08, 0.36);
  }
}

class _WaveBar extends StatelessWidget {
  const _WaveBar({required this.height, required this.color});

  final double height;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 2.6.w,
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(2.r),
      ),
    );
  }
}
