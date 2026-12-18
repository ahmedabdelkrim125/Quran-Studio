import 'package:flutter/material.dart';
import 'package:quran_clear/core/const/app_text_styles.dart';
import 'package:quran_clear/core/localization/app_strings.dart';
import 'package:quran_clear/core/localization/audio_strings.dart';
import 'package:quran_clear/core/theme/app_palette.dart';
import 'package:quran_clear/core/utils/responsive_extension.dart';

class LibraryDeleteDialog extends StatelessWidget {
  const LibraryDeleteDialog({super.key});

  static Future<bool> confirm(BuildContext context) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (_) => const LibraryDeleteDialog(),
    );
    return result ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    final strings = AppStrings.of(context);

    return AlertDialog(
      backgroundColor: palette.card,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22.r)),
      title: Text(strings.deleteTitle, style: AppTextStyles.cardTitle(context)),
      content: Text(
        strings.deleteMessage,
        style: AppTextStyles.homeSubtitle(context),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: Text(strings.cancel, style: AppTextStyles.caption(context)),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context, true),
          child: Text(
            strings.delete,
            style: AppTextStyles.link(context).copyWith(color: palette.error),
          ),
        ),
      ],
    );
  }
}
