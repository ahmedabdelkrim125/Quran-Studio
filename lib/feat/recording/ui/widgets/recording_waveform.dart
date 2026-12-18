import 'package:flutter/material.dart';
import 'package:quran_clear/core/theme/app_palette.dart';
import 'package:quran_clear/core/utils/responsive_extension.dart';
import 'package:quran_clear/core/widgets/app_surface_card.dart';

class RecordingWaveform extends StatelessWidget {
  const RecordingWaveform({
    super.key,
    required this.amplitudes,
    required this.active,
  });

  final List<double> amplitudes;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;

    return AppSurfaceCard(
      width: double.infinity,
      height: 140.h,
      radius: 26.r,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          for (final amp in amplitudes)
            AnimatedContainer(
              duration: const Duration(milliseconds: 80),
              width: 4.w,
              height: (92.h * amp).clamp(8.h, 92.h),
              decoration: BoxDecoration(
                color: active
                    ? palette.primary.withValues(alpha: 0.35 + amp * 0.65)
                    : palette.textSecondary.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(3.r),
              ),
            ),
        ],
      ),
    );
  }
}
