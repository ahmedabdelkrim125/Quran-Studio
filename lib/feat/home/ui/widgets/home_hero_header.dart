import 'package:flutter/material.dart';
import 'package:quran_clear/core/const/app_images.dart';
import 'package:quran_clear/core/const/app_text_styles.dart';
import 'package:quran_clear/core/localization/app_strings.dart';
import 'package:quran_clear/core/theme/app_palette.dart';
import 'package:quran_clear/core/utils/responsive_extension.dart';

class HomeHeroHeader extends StatelessWidget {
  const HomeHeroHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    final strings = AppStrings.of(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: 146.r,
          height: 108.r,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Image.asset(
                AppImages.logo,
                width: 96.r,
                height: 96.r,
                fit: BoxFit.contain,
              ),
              Positioned(
                top: 10.r,
                right: 16.r,
                child: _GoldSparkle(size: 10.r, color: palette.accent),
              ),
              Positioned(
                top: 26.r,
                left: 12.r,
                child: _GoldSparkle(size: 12.r, color: palette.accent),
              ),
              Positioned(
                bottom: 28.r,
                right: 8.r,
                child: _GoldSparkle(size: 7.r, color: palette.accent),
              ),
            ],
          ),
        ),
        SizedBox(height: 6.h),
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: '${strings.appNameFirst} ',
                style: AppTextStyles.appBrandTitle(context),
              ),
              TextSpan(
                text: strings.appNameSecond,
                style: AppTextStyles.appBrandTitle(
                  context,
                ).copyWith(color: palette.accent),
              ),
            ],
          ),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 6.h),
        Text(
          strings.quranClearSubtitle,
          style: AppTextStyles.homeSubtitle(context),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

class _GoldSparkle extends StatelessWidget {
  const _GoldSparkle({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size.square(size),
      painter: _SparklePainter(color),
    );
  }
}

class _SparklePainter extends CustomPainter {
  const _SparklePainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final cx = w / 2;
    final cy = h / 2;
    final path = Path()
      ..moveTo(cx, 0)
      ..quadraticBezierTo(cx, cy, w, cy)
      ..quadraticBezierTo(cx, cy, cx, h)
      ..quadraticBezierTo(cx, cy, 0, cy)
      ..quadraticBezierTo(cx, cy, cx, 0)
      ..close();

    canvas.drawPath(path, Paint()..color = color.withValues(alpha: 0.85));
  }

  @override
  bool shouldRepaint(covariant _SparklePainter oldDelegate) {
    return oldDelegate.color != color;
  }
}
