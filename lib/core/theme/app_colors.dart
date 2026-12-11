import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Brand
  static const Color primary = Color(0xFF604AFF);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color primaryContainer = Color(0xFFF0EDFF);
  static const Color primaryBorder = Color(0xFFDCD5FF);

  // Surfaces
  static const Color background = Color(0xFFF7F8FB);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color field = Color(0xFFF7F8FB);
  static const Color subtle = Color(0xFFF0F1F5);

  // Text
  static const Color textPrimary = Color(0xFF19233B);
  static const Color textSecondary = Color(0xFF63708C);
  static const Color textHint = Color(0xFF8B93AE);

  // Lines & states
  static const Color border = Color(0xFFE2E5EF);
  static const Color disabled = Color(0xFFD9DBE4);

  // Success
  static const Color success = Color(0xFF08775C);
  static const Color successAccent = Color(0xFF20B68B);
  static const Color successBg = Color(0xFFE8F8F2);

  // Error / destructive
  static const Color error = Color(0xFFA92343);
  static const Color errorBg = Color(0xFFFFF0F3);
  static const Color errorBorder = Color(0xFFF5C6D0);

  // Hero
  static const Color heroStart = Color(0xFF26213F);
  static const Color heroEnd = Color(0xFF3A3160);
  static const Color heroSegment = Color(0xFF403A57);
  static const Color heroTextMuted = Color(0xFFB5B0C5);
  static const Color heroAccent = Color(0xFF76E3CC);

  static const LinearGradient heroGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [heroStart, heroEnd],
  );


  // Dark
static const Color darkPrimary = Color(0xFF8B7CFF);
static const Color darkOnPrimary = Color(0xFF0E0E12);
static const Color darkPrimaryContainer = Color(0xFF2A2550);
static const Color darkPrimaryBorder = Color(0xFF3F3880);

static const Color darkBackground = Color(0xFF0E0F16);
static const Color darkSurface = Color(0xFF1A1C27);
static const Color darkField = Color(0xFF13141C);
static const Color darkSubtle = Color(0xFF242634);

static const Color darkTextPrimary = Color(0xFFF2F3F8);
static const Color darkTextSecondary = Color(0xFFB4BACB);
static const Color darkTextHint = Color(0xFF7D849C);

static const Color darkBorder = Color(0xFF2C2F40);
static const Color darkDisabled = Color(0xFF3A3D4E);

static const Color darkSuccess = Color(0xFF4ADBA5);
static const Color darkSuccessAccent = Color(0xFF3DCB98);
static const Color darkSuccessBg = Color(0xFF12281F);

static const Color darkError = Color(0xFFFF7A93);
static const Color darkErrorBg = Color(0xFF2C141B);
static const Color darkErrorBorder = Color(0xFF5A2233);

// Hero (داكن أصلاً، بنفس الـ gradient مع شوية ضبط)
static const Color darkHeroStart = Color(0xFF1B1836);
static const Color darkHeroEnd = Color(0xFF2A2556);
static const Color darkHeroSegment = Color(0xFF34305A);
static const Color darkHeroTextMuted = Color(0xFFB9B5D6);
static const Color darkHeroAccent = Color(0xFF76E3CC);

static const LinearGradient darkHeroGradient = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [darkHeroStart, darkHeroEnd],
);
}
