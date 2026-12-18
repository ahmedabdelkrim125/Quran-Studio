import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:quran_clear/core/di/injection.dart';
import 'package:quran_clear/core/localization/app_strings.dart';
import 'package:quran_clear/core/localization/audio_strings.dart';
import 'package:quran_clear/core/routing/app_routes.dart';
import 'package:quran_clear/core/theme/app_palette.dart';
import 'package:quran_clear/core/utils/responsive_extension.dart';
import 'package:quran_clear/core/widgets/app_snackbar.dart';
import 'package:quran_clear/core/widgets/fade_slide_in.dart';
import 'package:quran_clear/feat/library/data/repo/library_repo.dart';

import 'widgets/home_bottom_banner.dart';
import 'widgets/home_hero_header.dart';
import 'widgets/home_secondary_actions.dart';
import 'widgets/home_settings_sheet.dart';
import 'widgets/home_top_bar.dart';
import 'widgets/home_watermark_background.dart';
import 'widgets/record_hero_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _importing = false;

  Future<void> _pickAndImportAudio() async {
    if (_importing) return;
    final strings = AppStrings.of(context);
    setState(() => _importing = true);

    try {
      final picked = await FilePicker.pickFiles(type: FileType.audio);
      if (!mounted || picked.isEmpty) return;

      final file = picked.first;
      final path = file.path;
      if (path == null || path.isEmpty) {
        AppSnackBar.error(
          context,
          strings.importAudioFailed,
          strings.importAudioFailedMessage,
        );
        return;
      }

      final item = await getIt<LibraryRepo>().importAudioFile(
        sourcePath: path,
        originalName: file.name,
      );
      if (!mounted) return;

      await Navigator.of(
        context,
      ).pushNamed(AppRoutes.enhancement, arguments: item);
    } catch (_) {
      if (mounted) {
        AppSnackBar.error(
          context,
          strings.importAudioFailed,
          strings.importAudioFailedMessage,
        );
      }
    } finally {
      if (mounted) setState(() => _importing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;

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
                      onRecordTap: () => Navigator.of(
                        context,
                      ).pushNamed(AppRoutes.recording),
                    ),
                  ),
                  SizedBox(height: 16.h),
                  FadeSlideIn(
                    index: 3,
                    child: HomeSecondaryActions(
                      onListenTap: () => Navigator.of(
                        context,
                      ).pushNamed(AppRoutes.library),
                      onImportTap: _pickAndImportAudio,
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
