import 'package:flutter/material.dart';
import 'package:quran_clear/core/const/app_icons.dart';
import 'package:quran_clear/core/const/app_text_styles.dart';
import 'package:quran_clear/core/localization/app_strings.dart';
import 'package:quran_clear/core/localization/audio_strings.dart';
import 'package:quran_clear/core/utils/responsive_extension.dart';
import 'package:quran_clear/core/widgets/app_primary_button.dart';

class EnhanceActionsBar extends StatelessWidget {
  const EnhanceActionsBar({
    super.key,
    required this.hasEnhanced,
    required this.isProcessing,
    required this.onEnhance,
    required this.onShareOriginal,
    required this.onShareEnhanced,
  });

  final bool hasEnhanced;
  final bool isProcessing;
  final VoidCallback onEnhance;
  final VoidCallback onShareOriginal;
  final VoidCallback onShareEnhanced;

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: 10.h,
      children: [
        AppPrimaryButton(
          label: hasEnhanced ? strings.reEnhance : strings.startEnhance,
          icon: AppIcons.enhance,
          onTap: isProcessing ? null : onEnhance,
        ),
        if (hasEnhanced)
          Row(
            spacing: 10.w,
            children: [
              Expanded(
                child: AppPrimaryButton(
                  label: strings.shareOriginal,
                  icon: AppIcons.share,
                  outlined: true,
                  onTap: isProcessing ? null : onShareOriginal,
                ),
              ),
              Expanded(
                child: AppPrimaryButton(
                  label: strings.shareEnhanced,
                  icon: AppIcons.share,
                  outlined: true,
                  onTap: isProcessing ? null : onShareEnhanced,
                ),
              ),
            ],
          )
        else
          AppPrimaryButton(
            label: strings.shareOriginal,
            icon: AppIcons.share,
            outlined: true,
            onTap: isProcessing ? null : onShareOriginal,
          ),
        Text(
          strings.enhanceNote,
          textAlign: TextAlign.center,
          style: AppTextStyles.actionCardSubtitle(context),
        ),
      ],
    );
  }
}
