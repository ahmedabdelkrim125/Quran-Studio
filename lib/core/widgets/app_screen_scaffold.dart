import 'package:flutter/material.dart';
import 'package:quran_clear/core/const/app_icons.dart';
import 'package:quran_clear/core/const/app_text_styles.dart';
import 'package:quran_clear/core/theme/app_palette.dart';
import 'package:quran_clear/core/utils/responsive_extension.dart';
import 'package:quran_clear/core/widgets/app_circle_icon_button.dart';

class AppScreenScaffold extends StatelessWidget {
  const AppScreenScaffold({
    super.key,
    required this.title,
    required this.child,
    this.trailing,
  });

  final String title;
  final Widget child;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;

    return Scaffold(
      backgroundColor: palette.background,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(20.w, 10.h, 20.w, 16.h),
          child: Column(
            children: [
              Row(
                spacing: 12.w,
                children: [
                  AppCircleIconButton(
                    icon: AppIcons.back,
                    size: 44.r,
                    iconSize: 18.r,
                    backgroundColor: palette.surface,
                    borderColor: palette.border,
                    iconColor: palette.primary,
                    onTap: () => Navigator.maybePop(context),
                  ),
                  Expanded(
                    child: Text(
                      title,
                      style: AppTextStyles.heroCardTitle(context),
                    ),
                  ),
                  ?trailing,
                ],
              ),
              SizedBox(height: 16.h),
              Expanded(child: child),
            ],
          ),
        ),
      ),
    );
  }
}
