import 'package:flutter/material.dart';

import '../const/app_colors.dart';

@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.isDark,
    required this.background,
    required this.surface,
    required this.card,
    required this.bannerSurface,
    required this.fieldFill,
    required this.border,
    required this.primary,
    required this.onPrimary,
    required this.primaryGradient,
    required this.text,
    required this.textSecondary,
    required this.hint,
    required this.link,
    required this.accent,
    required this.accentSoft,
    required this.shadow,
    required this.error,
    required this.trackBase,
    required this.trackMarker,
  });

  final bool isDark;
  final Color background;
  final Color surface;
  final Color card;
  final Color bannerSurface;
  final Color fieldFill;
  final Color border;
  final Color primary;
  final Color onPrimary;
  final LinearGradient primaryGradient;
  final Color text;
  final Color textSecondary;
  final Color hint;
  final Color link;
  final Color accent;
  final Color accentSoft;
  final Color shadow;
  final Color error;
  final Color trackBase;
  final Color trackMarker;

  static const AppPalette light = AppPalette(
    isDark: false,
    background: AppColors.background,
    surface: AppColors.surface,
    card: Colors.white,
    bannerSurface: AppColors.goldSurface,
    fieldFill: AppColors.fieldFill,
    border: AppColors.border,
    primary: AppColors.navy,
    onPrimary: Colors.white,
    primaryGradient: AppColors.primaryGradient,
    text: AppColors.navy,
    textSecondary: AppColors.grey,
    hint: AppColors.hint,
    link: AppColors.gold,
    accent: AppColors.gold,
    accentSoft: AppColors.goldLight,
    shadow: Color(0x14152953),
    error: AppColors.error,
    trackBase: AppColors.greyLight,
    trackMarker: Color(0xFFCBD3DB),
  );

  static const AppPalette dark = AppPalette(
    isDark: true,
    background: AppColors.darkBackground,
    surface: AppColors.darkSurface,
    card: AppColors.darkCard,
    bannerSurface: AppColors.darkGoldSurface,
    fieldFill: AppColors.darkSurface,
    border: AppColors.darkBorder,
    primary: AppColors.darkPrimary,
    onPrimary: Colors.white,
    primaryGradient: AppColors.darkPrimaryGradient,
    text: AppColors.darkText,
    textSecondary: AppColors.darkSecondary,
    hint: AppColors.darkSecondary,
    link: AppColors.gold,
    accent: AppColors.gold,
    accentSoft: Color(0x33D9A443),
    shadow: Color(0x33000000),
    error: AppColors.darkError,
    trackBase: AppColors.darkBorder,
    trackMarker: AppColors.darkTrackMarker,
  );

  @override
  AppPalette copyWith({
    bool? isDark,
    Color? background,
    Color? surface,
    Color? card,
    Color? bannerSurface,
    Color? fieldFill,
    Color? border,
    Color? primary,
    Color? onPrimary,
    LinearGradient? primaryGradient,
    Color? text,
    Color? textSecondary,
    Color? hint,
    Color? link,
    Color? accent,
    Color? accentSoft,
    Color? shadow,
    Color? error,
    Color? trackBase,
    Color? trackMarker,
  }) {
    return AppPalette(
      isDark: isDark ?? this.isDark,
      background: background ?? this.background,
      surface: surface ?? this.surface,
      card: card ?? this.card,
      bannerSurface: bannerSurface ?? this.bannerSurface,
      fieldFill: fieldFill ?? this.fieldFill,
      border: border ?? this.border,
      primary: primary ?? this.primary,
      onPrimary: onPrimary ?? this.onPrimary,
      primaryGradient: primaryGradient ?? this.primaryGradient,
      text: text ?? this.text,
      textSecondary: textSecondary ?? this.textSecondary,
      hint: hint ?? this.hint,
      link: link ?? this.link,
      accent: accent ?? this.accent,
      accentSoft: accentSoft ?? this.accentSoft,
      shadow: shadow ?? this.shadow,
      error: error ?? this.error,
      trackBase: trackBase ?? this.trackBase,
      trackMarker: trackMarker ?? this.trackMarker,
    );
  }

  @override
  AppPalette lerp(ThemeExtension<AppPalette>? other, double t) {
    if (other is! AppPalette) return this;
    Color c(Color a, Color b) => Color.lerp(a, b, t)!;
    return AppPalette(
      isDark: t < 0.5 ? isDark : other.isDark,
      background: c(background, other.background),
      surface: c(surface, other.surface),
      card: c(card, other.card),
      bannerSurface: c(bannerSurface, other.bannerSurface),
      fieldFill: c(fieldFill, other.fieldFill),
      border: c(border, other.border),
      primary: c(primary, other.primary),
      onPrimary: c(onPrimary, other.onPrimary),
      primaryGradient: LinearGradient.lerp(
        primaryGradient,
        other.primaryGradient,
        t,
      )!,
      text: c(text, other.text),
      textSecondary: c(textSecondary, other.textSecondary),
      hint: c(hint, other.hint),
      link: c(link, other.link),
      accent: c(accent, other.accent),
      accentSoft: c(accentSoft, other.accentSoft),
      shadow: c(shadow, other.shadow),
      error: c(error, other.error),
      trackBase: c(trackBase, other.trackBase),
      trackMarker: c(trackMarker, other.trackMarker),
    );
  }
}

extension AppPaletteContext on BuildContext {
  AppPalette get colors => Theme.of(this).extension<AppPalette>()!;
}
