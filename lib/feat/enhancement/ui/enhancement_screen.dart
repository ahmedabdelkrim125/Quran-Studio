import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quran_clear/core/localization/app_strings.dart';
import 'package:quran_clear/core/localization/audio_strings.dart';
import 'package:quran_clear/core/utils/responsive_extension.dart';
import 'package:quran_clear/core/widgets/app_screen_scaffold.dart';
import 'package:quran_clear/core/widgets/app_snackbar.dart';

import '../logic/enhancement_cubit.dart';
import '../logic/enhancement_state.dart';
import 'widgets/ab_toggle_bar.dart';
import 'widgets/audio_player_card.dart';
import 'widgets/enhance_actions_bar.dart';
import 'widgets/enhance_progress_card.dart';
import 'widgets/strength_selector_card.dart';

class EnhancementScreen extends StatelessWidget {
  const EnhancementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);

    return AppScreenScaffold(
      title: strings.enhanceTitle,
      child: BlocConsumer<EnhancementCubit, EnhancementState>(
        listener: (context, state) {
          if (state.justCompleted) {
            AppSnackBar.success(
              context,
              strings.enhanceDone,
              strings.enhanceDoneMessage,
            );
            context.read<EnhancementCubit>().ackCompleted();
          } else if (state.errorKey != null) {
            final msg = state.errorKey == 'unsupported_desktop'
                ? strings.unsupportedDesktopFormat
                : strings.enhanceFailed;
            AppSnackBar.error(context, strings.enhanceFailed, msg);
          }
        },
        builder: (context, state) {
          final cubit = context.read<EnhancementCubit>();

          return Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    spacing: 14.h,
                    children: [
                      AbToggleBar(
                        playingCleaned: state.playingCleaned,
                        hasEnhanced: state.item.hasEnhanced,
                        onSelect: cubit.switchSource,
                      ),
                      AudioPlayerCard(
                        title: state.item.title,
                        isPlaying: state.isPlaying,
                        position: state.position,
                        duration: state.duration,
                        onTogglePlay: cubit.togglePlay,
                        onSeek: cubit.seek,
                      ),
                      if (state.isProcessing)
                        EnhanceProgressCard(progress: state.progress)
                      else
                        StrengthSelectorCard(
                          strength: state.strength,
                          enabled: !state.isProcessing,
                          onChanged: cubit.setStrength,
                        ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 12.h),
              EnhanceActionsBar(
                hasEnhanced: state.item.hasEnhanced,
                isProcessing: state.isProcessing,
                onEnhance: cubit.startEnhancement,
                onShareOriginal: () => cubit.shareAudio(cleaned: false),
                onShareEnhanced: () => cubit.shareAudio(cleaned: true),
              ),
            ],
          );
        },
      ),
    );
  }
}
