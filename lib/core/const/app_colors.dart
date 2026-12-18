import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color navy = Color(0xFF152953);
  static const Color navyLight = Color(0xFF234078);
  static const Color gold = Color(0xFFD9A443);
  static const Color goldLight = Color(0xFFF3DEC0);
  static const Color goldSurface = Color(0xFFFCF6EC);

  static const Color teal = Color(0xFF038C84);
  static const Color tealLight = Color(0xFF00B894);
  static const Color orange = Color(0xFFF97F3B);
  static const Color grey = Color(0xFF6B778C);
  static const Color greyLight = Color(0xFFE3E8EE);
  static const Color surface = Color(0xFFF4F7FB);
  static const Color background = Colors.white;

  static const Color fieldFill = Color(0xFFF6F8FA);
  static const Color border = Color(0xFFE8EEF5);
  static const Color hint = Color(0xFF9AA5B1);
  static const Color error = Color(0xFFE5484D);
  static const Color customerAccent = Color(0xFF1E88F0);

  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [navy, navyLight],
  );

  static const Color darkPrimary = Color(0xFF5D7BB0);
  static const Color darkPrimaryLight = Color(0xFF7B97C9);
  static const Color darkSecondary = Color(0xFF98A4B8);
  static const Color darkBackground = Color(0xFF0E1525);
  static const Color darkSurface = Color(0xFF172136);
  static const Color darkCard = Color(0xFF141D30);
  static const Color darkBorder = Color(0xFF26334D);
  static const Color darkText = Color(0xFFF0F4FA);
  static const Color darkError = Color(0xFFFF6B6F);
  static const Color darkTrackMarker = Color(0xFF3A4A56);
  static const Color darkGoldSurface = Color(0xFF1F232E);

  static const LinearGradient darkPrimaryGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [darkPrimary, darkPrimaryLight],
  );
}
