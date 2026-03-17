import 'package:flutter/material.dart';

class TarotColors {
  TarotColors._();

  // TAROT THEME COLOR
  static const appColor = Color.fromARGB(255, 42, 37, 56);

  // Tarot Container Color
  static const containerColor = Color(0xff18141C);

  static const Color adminSecondary = Color(0xFFFF7966);

  // BUTTON COLOR
  static const buttonColor = Color(0xff1D1A28);

  static Color get secondaryg => const Color(0xFF00FAD9);
  static Color get secondaryg50 => const Color(0xFF7DFFEE);

  static Color get primary500 => const Color(0xFF7722FF);
  static Color get primary20 => const Color(0xFF924EFF);
  static Color get primary10 => const Color(0xFFAD7BFF);
  static Color get primary5 => const Color(0xFFC9A7FF);
  static Color get primary0 => const Color(0xFFE4D3FF);

  // App basic colors
  static const Color primary = Color(0xff4b68ff);
  static const Color secondary = Color(0xffffE248);
  static const Color accent = Color(0xffb0c7ff);
  static Color greyK = const Color(0xFF0E0E12);

  static Color get grey => const Color(0xFF0E0E12);
  static Color get grey80 => const Color(0xFF1C1C23);
  static Color get grey70 => const Color(0xFF353542);
  static Color get grey60 => const Color(0xFF4E4E61);
  static Color get grey50 => const Color(0xFF666680);
  static Color get grey40 => const Color(0xFF83839C);
  static Color get grey30 => const Color(0xFFA2A2B5);
  static Color get grey20 => const Color(0xFFC1C1CD);
  static Color get grey10 => const Color(0xFFE0E0E6);

  static Color get border => const Color(0xFFCFCFFC);

// Text Colors
  static const Color textPrimary = Color(0xFF333333);
  static const Color textSecondary = Color(0xFF6C757D);
  static const Color textWhite = Colors.white;

  // Gradient Color

  static Gradient tarotAppThemeColor = const LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1B1726), Color.fromARGB(255, 54, 49, 68)],
  );

  static Gradient linearGradient = const LinearGradient(
      begin: Alignment(0.0, 0.0),
      end: Alignment(0.707, -0.707),
      colors: [
        Color(0xffff9a9e),
        Color(0xfffad0cf),
        Color(0xfffad0cf),
      ]);

// Background Colors
  static const Color light = Color(0xFFF6F6F6);
  static const Color dark = Color(0xFF272727);
  static const Color primaryBackground = Color(0xFFF3F5FF);

// Background Container Colors
  static const Color lightContainer = Color(0xFFF6F6F6);
  static Color darkContainer = Colors.white.withOpacity(0.1);

// Button Colors
  static const Color buttonPrimary = Color(0xFF4b68ff);
  static const Color buttonSecondary = Color(0xFF6C757D);
  static const Color buttonDisabled = Color(0xFFC4C4C4);

  // Border Colors
  static const Color borderPrimary = Color(0xFFD9D9D9);
  static const Color borderSecondary = Color(0xFFE6E6E6);

  // Error and Validation Colors
  static const Color error = Color(0xFFD32F2F);
  static const Color success = Color(0xFF388E3C);
  static const Color warning = Color(0xFFF57C00);
  static const Color info = Color(0xFF1976D2);

  // Neutral Shades
  static const Color black = Color(0xFF232323);
  static const Color darkerGrey = Color(0xFF4F4F4F);
  static const Color darkGrey = Color(0xFF939393);
  static const Color softGrey = Color(0xFFF4F4F4);
  static const Color lightGrey = Color(0xFFF9F9F9);
  static const Color white = Color(0xFFFFFFFF);
}
