import 'package:flutter/material.dart';
import 'package:quran_clear/core/localization/app_strings.dart';
import 'package:quran_clear/core/theme/app_palette.dart';
import 'package:quran_clear/core/utils/responsive_extension.dart';
import 'package:quran_clear/core/widgets/app_snackbar.dart';
import 'package:quran_clear/core/widgets/fade_slide_in.dart';

import 'widgets/home_bottom_banner.dart';
import 'widgets/home_hero_header.dart';
import 'widgets/home_secondary_actions.dart';
import 'widgets/home_settings_sheet.dart';
import 'widgets/home_top_bar.dart';
import 'widgets/home_watermark_background.dart';
import 'widgets/record_hero_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _showSoon(BuildContext context, String title, String message) {
    AppSnackBar.info(context, title, message);
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    final strings = AppStrings.of(context);

    return Scaffold(
      backgroundColor: palette.background,
      body: Stack(
        children: [
          Positioned(
            top: 120.h,
            left: 0,
            right: 0,
            height: 220.h,
            child: const HomeWatermarkBackground(),
          ),
          SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(20.w, 10.h, 20.w, 20.h),
              child: Column(
                children: [
                  FadeSlideIn(
                    index: 0,
                    child: HomeTopBar(
                      onSettingsTap: () => HomeSettingsSheet.show(context),
                    ),
                  ),
                  SizedBox(height: 4.h),
                  const FadeSlideIn(index: 1, child: HomeHeroHeader()),
                  SizedBox(height: 22.h),
                  FadeSlideIn(
                    index: 2,
                    child: RecordHeroCard(
                      onRecordTap: () => _showSoon(
                        context,
                        strings.startRecording,
                        strings.recordingComingSoon,
                      ),
                    ),
                  ),
                  SizedBox(height: 16.h),
                  FadeSlideIn(
                    index: 3,
                    child: HomeSecondaryActions(
                      onListenTap: () => _showSoon(
                        context,
                        strings.listenToFile,
                        strings.libraryComingSoon,
                      ),
                      onImportTap: () => _showSoon(
                        context,
                        strings.addFileToClean,
                        strings.importComingSoon,
                      ),
                    ),
                  ),
                  SizedBox(height: 18.h),
                  const FadeSlideIn(index: 4, child: HomeBottomBanner()),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
