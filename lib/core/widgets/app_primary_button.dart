import 'package:flutter/material.dart';
import 'package:quran_clear/core/const/app_text_styles.dart';
import 'package:quran_clear/core/theme/app_palette.dart';
import 'package:quran_clear/core/utils/responsive_extension.dart';

class AppPrimaryButton extends StatelessWidget {
  const AppPrimaryButton({
    super.key,
    required this.label,
    required this.onTap,
    this.icon,
    this.outlined = false,
  });

  final String label;
  final VoidCallback? onTap;
  final IconData? icon;
  final bool outlined;

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    final radius = BorderRadius.circular(18.r);
    final foreground = outlined ? palette.primary : palette.onPrimary;

    return Opacity(
      opacity: onTap == null ? 0.5 : 1,
      child: SizedBox(
        width: double.infinity,
        height: 54.h,
        child: Material(
          color: Colors.transparent,
          child: Ink(
            decoration: BoxDecoration(
              color: outlined ? palette.card : null,
              gradient: outlined ? null : palette.primaryGradient,
              borderRadius: radius,
              border: outlined ? Border.all(color: palette.border) : null,
            ),
            child: InkWell(
              borderRadius: radius,
              onTap: onTap,
              child: Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 8.w,
                  children: [
                    if (icon != null)
                      Icon(icon, size: 22.r, color: foreground),
                    Flexible(
                      child: Text(
                        label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.button(
                          context,
                        ).copyWith(color: foreground),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
