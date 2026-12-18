import 'dart:math' as math;

import 'package:flutter/widgets.dart';

/// Holds screen scaling factors derived from a reference design size.
///
/// Defaults to `1.0` so extensions remain safe even before [init] is called.
class ResponsiveConfig {
  ResponsiveConfig._();

  static const double _designWidth = 390;
  static const double _designHeight = 844;

  static double _scaleWidth = 1.0;
  static double _scaleHeight = 1.0;
  static double _scaleRadius = 1.0;

  static void init(BuildContext context) {
    final size = MediaQuery.maybeSizeOf(context);
    if (size == null || size.width <= 0 || size.height <= 0) return;

    _scaleWidth = (size.width / _designWidth).clamp(0.8, 1.35);
    _scaleHeight = (size.height / _designHeight).clamp(0.8, 1.35);
    _scaleRadius = math.min(_scaleWidth, _scaleHeight);
  }

  static double width(num value) => value * _scaleWidth;
  static double height(num value) => value * _scaleHeight;
  static double radius(num value) => value * _scaleRadius;
  static double sp(num value) => value * _scaleRadius;
}

extension ResponsiveExtension on num {
  double get w => ResponsiveConfig.width(this);
  double get h => ResponsiveConfig.height(this);
  double get r => ResponsiveConfig.radius(this);
  double get sp => ResponsiveConfig.sp(this);
}
