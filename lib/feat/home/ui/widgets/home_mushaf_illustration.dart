import 'package:flutter/material.dart';
import 'package:quran_clear/core/utils/responsive_extension.dart';

/// Vector illustration of an open Mushaf resting on a wooden rahl stand.
class HomeMushafIllustration extends StatelessWidget {
  const HomeMushafIllustration({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(size: Size(112.w, 82.h), painter: _MushafRahlPainter());
  }
}

class _MushafRahlPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final woodDark = Paint()..color = const Color(0xFF6B3E1E);
    final woodMid = Paint()..color = const Color(0xFF8C532B);
    final woodLight = Paint()..color = const Color(0xFFAD6D3B);

    // Shadow under stand
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(w * 0.5, h * 0.91),
        width: w * 0.72,
        height: h * 0.10,
      ),
      Paint()..color = const Color(0x224A2C12),
    );

    // Left & right crossed wooden rahl legs
    final leftLeg = Path()
      ..moveTo(w * 0.16, h * 0.87)
      ..lineTo(w * 0.30, h * 0.87)
      ..lineTo(w * 0.76, h * 0.44)
      ..lineTo(w * 0.64, h * 0.40)
      ..close();
    canvas.drawPath(leftLeg, woodDark);

    final rightLeg = Path()
      ..moveTo(w * 0.84, h * 0.87)
      ..lineTo(w * 0.70, h * 0.87)
      ..lineTo(w * 0.24, h * 0.44)
      ..lineTo(w * 0.36, h * 0.40)
      ..close();
    canvas.drawPath(rightLeg, woodMid);

    // Top V cradle of rahl
    final cradle = Path()
      ..moveTo(w * 0.10, h * 0.34)
      ..lineTo(w * 0.50, h * 0.60)
      ..lineTo(w * 0.90, h * 0.34)
      ..lineTo(w * 0.84, h * 0.43)
      ..lineTo(w * 0.50, h * 0.67)
      ..lineTo(w * 0.16, h * 0.43)
      ..close();
    canvas.drawPath(cradle, woodLight);

    // Mushaf cover backing
    final cover = Path()
      ..moveTo(w * 0.11, h * 0.29)
      ..lineTo(w * 0.50, h * 0.55)
      ..lineTo(w * 0.89, h * 0.29)
      ..lineTo(w * 0.86, h * 0.35)
      ..lineTo(w * 0.50, h * 0.60)
      ..lineTo(w * 0.14, h * 0.35)
      ..close();
    canvas.drawPath(cover, woodDark);

    // Left page
    final leftPage = Path()
      ..moveTo(w * 0.14, h * 0.27)
      ..quadraticBezierTo(w * 0.33, h * 0.14, w * 0.50, h * 0.34)
      ..lineTo(w * 0.50, h * 0.54)
      ..quadraticBezierTo(w * 0.33, h * 0.36, w * 0.14, h * 0.30)
      ..close();
    canvas.drawPath(leftPage, Paint()..color = const Color(0xFFFFFCF4));

    // Right page
    final rightPage = Path()
      ..moveTo(w * 0.86, h * 0.27)
      ..quadraticBezierTo(w * 0.67, h * 0.14, w * 0.50, h * 0.34)
      ..lineTo(w * 0.50, h * 0.54)
      ..quadraticBezierTo(w * 0.67, h * 0.36, w * 0.86, h * 0.30)
      ..close();
    canvas.drawPath(rightPage, Paint()..color = const Color(0xFFF6EFE0));

    // Subtle gold page borders & script lines
    final goldStroke = Paint()
      ..color = const Color(0xFFD9A443)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;
    canvas.drawLine(
      Offset(w * 0.50, h * 0.34),
      Offset(w * 0.50, h * 0.54),
      goldStroke,
    );

    final textLine = Paint()
      ..color = const Color(0x558C7B65)
      ..strokeWidth = 1.0
      ..strokeCap = StrokeCap.round;

    for (var i = 0; i < 4; i++) {
      final dy = i * h * 0.042;
      canvas.drawLine(
        Offset(w * 0.21, h * 0.27 + dy),
        Offset(w * 0.44, h * 0.35 + dy),
        textLine,
      );
      canvas.drawLine(
        Offset(w * 0.56, h * 0.35 + dy),
        Offset(w * 0.79, h * 0.27 + dy),
        textLine,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
