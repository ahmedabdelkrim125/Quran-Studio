import 'package:flutter/material.dart';
import 'package:quran_clear/core/const/app_images.dart';
import 'package:quran_clear/core/theme/app_palette.dart';
import 'package:quran_clear/core/utils/responsive_extension.dart';

class SplashLogo extends StatelessWidget {
  const SplashLogo({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;

    return Container(
      width: 140.r,
      height: 140.r,
      padding: EdgeInsets.all(18.r),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: palette.card,
        border: Border.all(
          color: palette.accent.withValues(alpha: 0.35),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: palette.accent.withValues(alpha: 0.14),
            blurRadius: 32,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Image.asset(AppImages.logo, fit: BoxFit.contain),
    );
  }
}
