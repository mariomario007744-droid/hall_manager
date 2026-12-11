import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppExtraColors extends ThemeExtension<AppExtraColors> {
  final Color primaryBorder;
  final Color textHint;
  final Color subtle;
  final Color success;
  final Color successAccent;
  final Color successBg;
  final Color errorBorder;
  final Color heroTextMuted;
  final Color heroSegment;
  final Color heroAccent;

  const AppExtraColors({
    required this.primaryBorder,
    required this.textHint,
    required this.subtle,
    required this.success,
    required this.successAccent,
    required this.successBg,
    required this.errorBorder,
    required this.heroTextMuted,
    required this.heroSegment,
    required this.heroAccent,
  });

  static const light = AppExtraColors(
    primaryBorder: AppColors.primaryBorder,
    textHint: AppColors.textHint,
    subtle: AppColors.subtle,
    success: AppColors.success,
    successAccent: AppColors.successAccent,
    successBg: AppColors.successBg,
    errorBorder: AppColors.errorBorder,
    heroTextMuted: AppColors.heroTextMuted,
    heroSegment: AppColors.heroSegment,
    heroAccent: AppColors.heroAccent,
  );

  @override
  AppExtraColors copyWith({
    Color? primaryBorder,
    Color? textHint,
    Color? subtle,
    Color? success,
    Color? successAccent,
    Color? successBg,
    Color? errorBorder,
    Color? heroTextMuted,
    Color? heroSegment,
    Color? heroAccent,
  }) => AppExtraColors(
    primaryBorder: primaryBorder ?? this.primaryBorder,
    textHint: textHint ?? this.textHint,
    subtle: subtle ?? this.subtle,
    success: success ?? this.success,
    successAccent: successAccent ?? this.successAccent,
    successBg: successBg ?? this.successBg,
    errorBorder: errorBorder ?? this.errorBorder,
    heroTextMuted: heroTextMuted ?? this.heroTextMuted,
    heroSegment: heroSegment ?? this.heroSegment,
    heroAccent: heroAccent ?? this.heroAccent,
  );

  @override
  AppExtraColors lerp(ThemeExtension<AppExtraColors>? other, double t) {
    if (other is! AppExtraColors) return this;
    return AppExtraColors(
      primaryBorder: Color.lerp(primaryBorder, other.primaryBorder, t)!,
      textHint: Color.lerp(textHint, other.textHint, t)!,
      subtle: Color.lerp(subtle, other.subtle, t)!,
      success: Color.lerp(success, other.success, t)!,
      successAccent: Color.lerp(successAccent, other.successAccent, t)!,
      successBg: Color.lerp(successBg, other.successBg, t)!,
      errorBorder: Color.lerp(errorBorder, other.errorBorder, t)!,
      heroTextMuted: Color.lerp(heroTextMuted, other.heroTextMuted, t)!,
      heroSegment: Color.lerp(heroSegment, other.heroSegment, t)!,
      heroAccent: Color.lerp(heroAccent, other.heroAccent, t)!,
    );
  }


  static const dark = AppExtraColors(
  primaryBorder: AppColors.darkPrimaryBorder,
  textHint: AppColors.darkTextHint,
  subtle: AppColors.darkSubtle,
  success: AppColors.darkSuccess,
  successAccent: AppColors.darkSuccessAccent,
  successBg: AppColors.darkSuccessBg,
  errorBorder: AppColors.darkErrorBorder,
  heroTextMuted: AppColors.darkHeroTextMuted,
  heroSegment: AppColors.darkHeroSegment,
  heroAccent: AppColors.darkHeroAccent,
);
}
