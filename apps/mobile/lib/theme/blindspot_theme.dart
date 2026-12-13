import 'package:flutter/material.dart';

/// Design tokens strictly aligned with /workspaces/blindspot/DESIGN.md.
class BlindspotColors {
  static const Color bgParchment = Color(0xFFF6F2EA);
  static const Color bgLinen = Color(0xFFEDE6D8);
  static const Color bgPaper = Color(0xFFFCF9F3);
  static const Color bgLacquer = Color(0xFF171412);
  static const Color bgLacquerElevated = Color(0xFF231E1B);

  static const Color inkPrimary = Color(0xFF1C1917);
  static const Color inkSecondary = Color(0xFF575049);
  static const Color inkMuted = Color(0xFF7A7167);
  static const Color inkOnDark = Color(0xFFF5EFE6);
  static const Color inkOnDarkMuted = Color(0xFFB8AEA2);

  static const Color accentBronze = Color(0xFF9E6B2B);
  static const Color accentBronzeHover = Color(0xFF82561F);
  static const Color accentGold = Color(0xFFC89B54);
  static const Color accentJade = Color(0xFF2E5A4B);
  static const Color accentVermilion = Color(0xFF9E3B2B);

  static const Color borderHairline = Color(0x1F1C1917);
  static const Color borderStrong = Color(0x3D1C1917);
  static const Color borderDarkHairline = Color(0x24F5EFE6);
}

class BlindspotTheme {
  static ThemeData light() {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: BlindspotColors.bgParchment,
      colorScheme: const ColorScheme.light(
        primary: BlindspotColors.accentBronze,
        secondary: BlindspotColors.accentJade,
        surface: BlindspotColors.bgPaper,
        onPrimary: BlindspotColors.inkOnDark,
        onSurface: BlindspotColors.inkPrimary,
      ),
      dividerColor: BlindspotColors.borderHairline,
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          fontFamily: 'Georgia',
          fontWeight: FontWeight.w600,
          letterSpacing: -0.5,
          color: BlindspotColors.inkPrimary,
        ),
        headlineMedium: TextStyle(
          fontFamily: 'Georgia',
          fontWeight: FontWeight.w600,
          letterSpacing: -0.3,
          color: BlindspotColors.inkPrimary,
        ),
        titleLarge: TextStyle(
          fontFamily: 'Georgia',
          fontWeight: FontWeight.w600,
          color: BlindspotColors.inkPrimary,
        ),
        bodyLarge: TextStyle(
          fontSize: 16,
          height: 1.65,
          color: BlindspotColors.inkPrimary,
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          height: 1.6,
          color: BlindspotColors.inkSecondary,
        ),
      ),
    );
  }
}
