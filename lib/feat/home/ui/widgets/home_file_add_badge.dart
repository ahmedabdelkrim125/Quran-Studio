import 'package:flutter/material.dart';
import 'package:solar_icons/solar_icons.dart';
import 'package:quran_clear/core/theme/app_palette.dart';
import 'package:quran_clear/core/utils/responsive_extension.dart';

/// Navy audio-document icon paired with a golden circular plus badge.
class HomeFileAddBadge extends StatelessWidget {
  const HomeFileAddBadge({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;

    return SizedBox(
      width: 56.r,
      height: 54.r,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 44.r,
            height: 50.r,
            decoration: BoxDecoration(
              color: palette.primary,
              borderRadius: BorderRadius.circular(11.r),
            ),
            child: Center(
              child: Icon(
                SolarIconsBold.musicNote,
                size: 24.r,
                color: palette.onPrimary,
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            left: 2.r,
            child: Container(
              width: 22.r,
              height: 22.r,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: palette.accent,
                border: Border.all(color: palette.card, width: 1.8),
              ),
              child: Icon(
                Icons.add_rounded,
                size: 14.r,
                color: palette.onPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
