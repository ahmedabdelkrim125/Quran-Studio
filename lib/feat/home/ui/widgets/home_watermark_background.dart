import 'package:flutter/material.dart';
import 'package:quran_clear/core/const/app_images.dart';
import 'package:quran_clear/core/theme/app_palette.dart';

/// Soft mosque skyline watermark displayed subtly behind the top hero section.
class HomeWatermarkBackground extends StatelessWidget {
  const HomeWatermarkBackground({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;

    return IgnorePointer(
      child: ShaderMask(
        shaderCallback: (bounds) => const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.transparent,
            Colors.white,
            Colors.white,
            Colors.transparent,
          ],
          stops: [0.0, 0.18, 0.72, 1.0],
        ).createShader(bounds),
        blendMode: BlendMode.dstIn,
        child: Opacity(
          opacity: palette.isDark ? 0.10 : 0.18,
          child: Image.asset(
            AppImages.home,
            fit: BoxFit.cover,
            alignment: Alignment.bottomCenter,
            color: palette.isDark ? palette.textSecondary : null,
            colorBlendMode: palette.isDark ? BlendMode.srcIn : null,
          ),
        ),
      ),
    );
  }
}
