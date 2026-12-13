import 'package:flutter/material.dart';

/// Design tokens strictly aligned with /workspaces/blindspot/DESIGN.md.
class BlindspotColors {
  static const Color cream = Color(0xFFFBF5E7);
  static const Color coffee = Color(0xFF3D2800);
  static const Color mocha = Color(0xFF604106);
  static const Color ink = Color(0xFF000000);
  static const Color ash = Color(0xFFC4C4C4);
  static const Color tangerine = Color(0xFFFF7B02);
  static const Color cobalt = Color(0xFF1673FF);

  static const Color bgParchment = cream;
  static const Color bgLinen = Color(0xFFF3EBD8);
  static const Color bgPaper = Color(0xFFFFFDF8);
  static const Color bgLacquer = coffee;
  static const Color bgLacquerElevated = mocha;

  static const Color inkPrimary = ink;
  static const Color inkSecondary = coffee;
  static const Color inkMuted = mocha;
  static const Color inkOnDark = cream;
  static const Color inkOnDarkMuted = ash;

  static const Color accentBronze = coffee;
  static const Color accentBronzeHover = mocha;
  static const Color accentGold = tangerine;
  static const Color accentJade = mocha;
  static const Color accentVermilion = mocha;

  static const Color borderHairline = Color(0x383D2800);
  static const Color borderStrong = ink;
  static const Color borderDarkHairline = Color(0x38FBF5E7);
}

class BlindspotTheme {
  static const String fontDisplay = 'Space Grotesk';
  static const String fontBody = 'Inter';

  static ThemeData light() {
    return ThemeData(
      useMaterial3: true,
      fontFamily: fontBody,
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
          fontFamily: fontDisplay,
          fontWeight: FontWeight.w500,
          letterSpacing: -1.4,
          color: BlindspotColors.inkPrimary,
        ),
        headlineMedium: TextStyle(
          fontFamily: fontDisplay,
          fontWeight: FontWeight.w500,
          letterSpacing: -0.9,
          color: BlindspotColors.inkPrimary,
        ),
        titleLarge: TextStyle(
          fontFamily: fontDisplay,
          fontWeight: FontWeight.w500,
          letterSpacing: -0.5,
          color: BlindspotColors.inkPrimary,
        ),
        bodyLarge: TextStyle(
          fontFamily: fontBody,
          fontSize: 16,
          height: 1.55,
          letterSpacing: -0.2,
          color: BlindspotColors.inkPrimary,
        ),
        bodyMedium: TextStyle(
          fontFamily: fontBody,
          fontSize: 14,
          height: 1.5,
          letterSpacing: -0.15,
          color: BlindspotColors.inkSecondary,
        ),
      ),
    );
  }
}
