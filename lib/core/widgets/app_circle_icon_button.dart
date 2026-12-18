import 'package:flutter/material.dart';
import 'package:quran_clear/core/theme/app_palette.dart';
import 'package:quran_clear/core/utils/responsive_extension.dart';

/// Reusable circular icon button configurable for headers and action badges.
class AppCircleIconButton extends StatelessWidget {
  const AppCircleIconButton({
    super.key,
    required this.icon,
    this.onTap,
    this.size,
    this.iconSize,
    this.backgroundColor,
    this.borderColor,
    this.iconColor,
    this.boxShadow,
    this.semanticLabel,
  });

  final IconData icon;
  final VoidCallback? onTap;
  final double? size;
  final double? iconSize;
  final Color? backgroundColor;
  final Color? borderColor;
  final Color? iconColor;
  final List<BoxShadow>? boxShadow;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    final diameter = size ?? 44.r;

    return Semantics(
      button: onTap != null,
      label: semanticLabel,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: Ink(
            width: diameter,
            height: diameter,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: backgroundColor ?? palette.surface,
              border: borderColor != null
                  ? Border.all(color: borderColor!)
                  : null,
              boxShadow: boxShadow,
            ),
            child: Icon(
              icon,
              size: iconSize ?? (diameter * 0.48),
              color: iconColor ?? palette.primary,
            ),
          ),
        ),
      ),
    );
  }
}
