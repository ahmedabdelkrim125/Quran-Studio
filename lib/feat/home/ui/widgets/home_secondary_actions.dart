import 'package:flutter/material.dart';
import 'package:solar_icons/solar_icons.dart';
import 'package:quran_clear/core/localization/app_strings.dart';
import 'package:quran_clear/core/theme/app_palette.dart';
import 'package:quran_clear/core/utils/responsive_extension.dart';
import 'package:quran_clear/core/widgets/app_circle_icon_button.dart';

import 'home_action_card.dart';
import 'home_file_add_badge.dart';

class HomeSecondaryActions extends StatelessWidget {
  const HomeSecondaryActions({
    super.key,
    required this.onListenTap,
    required this.onImportTap,
  });

  final VoidCallback onListenTap;
  final VoidCallback onImportTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    final strings = AppStrings.of(context);

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 14.w,
        children: [
          Expanded(
            child: HomeActionCard(
              iconWidget: AppCircleIconButton(
                icon: SolarIconsBold.play,
                size: 54.r,
                iconSize: 22.r,
                backgroundColor: palette.surface,
                borderColor: palette.border,
                iconColor: palette.primary,
              ),
              title: strings.listenToFile,
              subtitle: strings.listenToRecordings,
              onTap: onListenTap,
            ),
          ),
          Expanded(
            child: HomeActionCard(
              iconWidget: const HomeFileAddBadge(),
              title: strings.addFileToClean,
              subtitle: strings.pickAudioFromDevice,
              onTap: onImportTap,
            ),
          ),
        ],
      ),
    );
  }
}
