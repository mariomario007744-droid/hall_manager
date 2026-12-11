import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_extra_colors.dart';

class AppTheme {
  AppTheme._();

  static const String _font = 'Inter';
  static const double _buttonRadius = 16;
  static const double _fieldRadius = 16;
  static const double _cardRadius = 18;
  static const double _buttonHeight = 56;

  static OutlineInputBorder _border(Color c, [double w = 1]) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(_fieldRadius),
        borderSide: BorderSide(color: c, width: w),
      );

  static TextStyle _s(double size, FontWeight w, Color color) => TextStyle(
    fontFamily: _font,
    fontSize: size,
    fontWeight: w,
    height: 1.4,
    color: color,
  );

static final ThemeData light = _build(
  brightness: Brightness.light,
  primary: AppColors.primary,
  onPrimary: AppColors.onPrimary,
  primaryContainer: AppColors.primaryContainer,
  background: AppColors.background,
  surface: AppColors.surface,
  field: AppColors.field,
  textPrimary: AppColors.textPrimary,
  textSecondary: AppColors.textSecondary,
  textHint: AppColors.textHint,
  border: AppColors.border,
  disabled: AppColors.disabled,
  error: AppColors.error,
  errorBg: AppColors.errorBg,
  errorBorder: AppColors.errorBorder,
  extra: AppExtraColors.light,
);

static final ThemeData dark = _build(
  brightness: Brightness.dark,
  primary: AppColors.darkPrimary,
  onPrimary: AppColors.darkOnPrimary,
  primaryContainer: AppColors.darkPrimaryContainer,
  background: AppColors.darkBackground,
  surface: AppColors.darkSurface,
  field: AppColors.darkField,
  textPrimary: AppColors.darkTextPrimary,
  textSecondary: AppColors.darkTextSecondary,
  textHint: AppColors.darkTextHint,
  border: AppColors.darkBorder,
  disabled: AppColors.darkDisabled,
  error: AppColors.darkError,
  errorBg: AppColors.darkErrorBg,
  errorBorder: AppColors.darkErrorBorder,
  extra: AppExtraColors.dark,
);
static ThemeData _build({
  required Brightness brightness,
  required Color primary,
  required Color onPrimary,
  required Color primaryContainer,
  required Color background,
  required Color surface,
  required Color field,
  required Color textPrimary,
  required Color textSecondary,
  required Color textHint,
  required Color border,
  required Color disabled,
  required Color error,
  required Color errorBg,
  required Color errorBorder,
  required AppExtraColors extra,
}) {
  final isDark = brightness == Brightness.dark;
  final textTheme = TextTheme(
    headlineMedium: _s(24, FontWeight.w600, textPrimary),
    titleMedium: _s(16, FontWeight.w600, textPrimary),
    bodyLarge: _s(16, FontWeight.w400, textPrimary),
    bodyMedium: _s(14, FontWeight.w400, textSecondary),
    bodySmall: _s(12, FontWeight.w400, textSecondary),
    labelLarge: _s(16, FontWeight.w600, onPrimary),
    labelSmall: _s(10, FontWeight.w400, textHint),
  );

  final scheme = ColorScheme.fromSeed(
    seedColor: primary,
    brightness: brightness,
  ).copyWith(
    primary: primary,
    onPrimary: onPrimary,
    primaryContainer: primaryContainer,
    onPrimaryContainer: primary,
    surface: surface,
    onSurface: textPrimary,
    onSurfaceVariant: textSecondary,
    outline: border,
    error: error,
    onError: isDark ? const Color(0xFF111111) : Colors.white,
    errorContainer: errorBg,
    onErrorContainer: error,
  );

  return ThemeData(
    useMaterial3: true,
    brightness: brightness,
    fontFamily: _font,
    scaffoldBackgroundColor: background,
    extensions: [extra],
    textTheme: textTheme,
    colorScheme: scheme,
    appBarTheme: AppBarTheme(
      backgroundColor: background,
      foregroundColor: textPrimary,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: textTheme.titleMedium,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primary,
        foregroundColor: onPrimary,
        disabledBackgroundColor: disabled,
        disabledForegroundColor: textHint,
        minimumSize: const Size.fromHeight(_buttonHeight),
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(_buttonRadius),
        ),
        textStyle: const TextStyle(
          fontFamily: _font,
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: primary,
        minimumSize: const Size.fromHeight(_buttonHeight),
        side: BorderSide(color: border),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(_buttonRadius),
        ),
        textStyle: const TextStyle(
          fontFamily: _font,
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: primary,
        textStyle: const TextStyle(
          fontFamily: _font,
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: field,
      hintStyle: TextStyle(color: textHint, fontSize: 14),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      enabledBorder: _border(border),
      border: _border(border),
      focusedBorder: _border(primary, 1.4),
      errorBorder: _border(errorBorder),
      focusedErrorBorder: _border(error, 1.4),
      errorStyle: TextStyle(color: error, fontSize: 12),
    ),
    cardTheme: CardThemeData(
      color: surface,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(_cardRadius),
        side: BorderSide(color: border),
      ),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStatePropertyAll(isDark ? textPrimary : Colors.white),
      trackColor: WidgetStateProperty.resolveWith(
        (s) => s.contains(WidgetState.selected) ? primary : disabled,
      ),
      trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
    ),
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith(
        (s) => s.contains(WidgetState.selected) ? primary : Colors.transparent,
      ),
      checkColor: WidgetStatePropertyAll(onPrimary),
      side: BorderSide(color: primary, width: 1.5),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
    ),
    radioTheme: RadioThemeData(
      fillColor: WidgetStatePropertyAll(primary),
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: surface,
      selectedItemColor: primary,
      unselectedItemColor: textHint,
      type: BottomNavigationBarType.fixed,
      elevation: 0,
      selectedLabelStyle: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
      unselectedLabelStyle: const TextStyle(fontSize: 11),
    ),
    dividerTheme: DividerThemeData(color: border, thickness: 1, space: 1),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: surface,
      surfaceTintColor: Colors.transparent,
    ),
  );
}
  
}
