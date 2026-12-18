import 'package:flutter/material.dart';
import 'package:quran_clear/core/theme/app_palette.dart';
import 'package:quran_clear/core/utils/responsive_extension.dart';

/// Reusable elevated surface card with optional gradient, border, and tap animation.
class AppSurfaceCard extends StatefulWidget {
  const AppSurfaceCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding,
    this.radius,
    this.backgroundColor,
    this.gradient,
    this.borderColor,
    this.boxShadow,
    this.width,
    this.height,
  });

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry? padding;
  final double? radius;
  final Color? backgroundColor;
  final Gradient? gradient;
  final Color? borderColor;
  final List<BoxShadow>? boxShadow;
  final double? width;
  final double? height;

  @override
  State<AppSurfaceCard> createState() => _AppSurfaceCardState();
}

class _AppSurfaceCardState extends State<AppSurfaceCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    final borderRadius = BorderRadius.circular(widget.radius ?? 24.r);

    return AnimatedScale(
      scale: _pressed && widget.onTap != null ? 0.98 : 1.0,
      duration: const Duration(milliseconds: 120),
      curve: Curves.easeOut,
      child: Container(
        width: widget.width,
        height: widget.height,
        decoration: BoxDecoration(
          color: widget.gradient == null
              ? (widget.backgroundColor ?? palette.card)
              : null,
          gradient: widget.gradient,
          borderRadius: borderRadius,
          border: Border.all(color: widget.borderColor ?? palette.border),
          boxShadow:
              widget.boxShadow ??
              [
                BoxShadow(
                  color: palette.shadow,
                  blurRadius: 22,
                  offset: const Offset(0, 8),
                ),
              ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: borderRadius,
            onTap: widget.onTap,
            onHighlightChanged: widget.onTap == null
                ? null
                : (value) => setState(() => _pressed = value),
            child: Padding(
              padding: widget.padding ?? EdgeInsets.all(16.r),
              child: widget.child,
            ),
          ),
        ),
      ),
    );
  }
}
