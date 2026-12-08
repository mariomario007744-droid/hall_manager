import 'package:material_ui/material_ui.dart';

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
  static const Color heroEnd = Color(
    0xFF3A3160,
  );
  static const Color heroSegment = Color(0xFF403A57);
  static const Color heroTextMuted = Color(0xFFB5B0C5);
  static const Color heroAccent = Color(0xFF76E3CC);

  static const LinearGradient heroGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [heroStart, heroEnd],
  );
}
