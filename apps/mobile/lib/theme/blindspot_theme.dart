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

@immutable
class BlindspotPalette extends ThemeExtension<BlindspotPalette> {
  final Color bgParchment;
  final Color bgLinen;
  final Color bgPaper;
  final Color bgLacquer;
  final Color bgLacquerElevated;
  final Color inkPrimary;
  final Color inkSecondary;
  final Color inkMuted;
  final Color inkOnDark;
  final Color inkOnDarkMuted;
  final Color accentBronze;
  final Color accentBronzeHover;
  final Color accentGold;
  final Color accentJade;
  final Color accentVermilion;
  final Color borderHairline;
  final Color borderStrong;
  final Color borderDarkHairline;

  const BlindspotPalette({
    required this.bgParchment,
    required this.bgLinen,
    required this.bgPaper,
    required this.bgLacquer,
    required this.bgLacquerElevated,
    required this.inkPrimary,
    required this.inkSecondary,
    required this.inkMuted,
    required this.inkOnDark,
    required this.inkOnDarkMuted,
    required this.accentBronze,
    required this.accentBronzeHover,
    required this.accentGold,
    required this.accentJade,
    required this.accentVermilion,
    required this.borderHairline,
    required this.borderStrong,
    required this.borderDarkHairline,
  });

  static const BlindspotPalette light = BlindspotPalette(
    bgParchment: BlindspotColors.bgParchment,
    bgLinen: BlindspotColors.bgLinen,
    bgPaper: BlindspotColors.bgPaper,
    bgLacquer: BlindspotColors.bgLacquer,
    bgLacquerElevated: BlindspotColors.bgLacquerElevated,
    inkPrimary: BlindspotColors.inkPrimary,
    inkSecondary: BlindspotColors.inkSecondary,
    inkMuted: BlindspotColors.inkMuted,
    inkOnDark: BlindspotColors.inkOnDark,
    inkOnDarkMuted: BlindspotColors.inkOnDarkMuted,
    accentBronze: BlindspotColors.accentBronze,
    accentBronzeHover: BlindspotColors.accentBronzeHover,
    accentGold: BlindspotColors.accentGold,
    accentJade: BlindspotColors.accentJade,
    accentVermilion: BlindspotColors.accentVermilion,
    borderHairline: BlindspotColors.borderHairline,
    borderStrong: BlindspotColors.borderStrong,
    borderDarkHairline: BlindspotColors.borderDarkHairline,
  );

  static const BlindspotPalette dark = BlindspotPalette(
    bgParchment: Color(0xFF14100B),
    bgLinen: Color(0xFF1D1710),
    bgPaper: Color(0xFF251D14),
    bgLacquer: Color(0xFF0E0B08),
    bgLacquerElevated: Color(0xFF2E2318),
    inkPrimary: Color(0xFFFBF5E7),
    inkSecondary: Color(0xFFE2D5BE),
    inkMuted: Color(0xFFB5A38B),
    inkOnDark: Color(0xFFFBF5E7),
    inkOnDarkMuted: Color(0xFFC4B59E),
    accentBronze: Color(0xFFE2A856),
    accentBronzeHover: Color(0xFFFF9C38),
    accentGold: BlindspotColors.tangerine,
    accentJade: Color(0xFFC88E4B),
    accentVermilion: Color(0xFFE07A5F),
    borderHairline: Color(0x29FBF5E7),
    borderStrong: Color(0xB8FBF5E7),
    borderDarkHairline: Color(0x38FBF5E7),
  );

  static BlindspotPalette of(BuildContext context) {
    return Theme.of(context).extension<BlindspotPalette>() ?? light;
  }

  Color get coffee => accentBronze;
  Color get cream => inkOnDark;
  Color get tangerine => accentGold;

  @override
  BlindspotPalette copyWith({
    Color? bgParchment,
    Color? bgLinen,
    Color? bgPaper,
    Color? bgLacquer,
    Color? bgLacquerElevated,
    Color? inkPrimary,
    Color? inkSecondary,
    Color? inkMuted,
    Color? inkOnDark,
    Color? inkOnDarkMuted,
    Color? accentBronze,
    Color? accentBronzeHover,
    Color? accentGold,
    Color? accentJade,
    Color? accentVermilion,
    Color? borderHairline,
    Color? borderStrong,
    Color? borderDarkHairline,
  }) {
    return BlindspotPalette(
      bgParchment: bgParchment ?? this.bgParchment,
      bgLinen: bgLinen ?? this.bgLinen,
      bgPaper: bgPaper ?? this.bgPaper,
      bgLacquer: bgLacquer ?? this.bgLacquer,
      bgLacquerElevated: bgLacquerElevated ?? this.bgLacquerElevated,
      inkPrimary: inkPrimary ?? this.inkPrimary,
      inkSecondary: inkSecondary ?? this.inkSecondary,
      inkMuted: inkMuted ?? this.inkMuted,
      inkOnDark: inkOnDark ?? this.inkOnDark,
      inkOnDarkMuted: inkOnDarkMuted ?? this.inkOnDarkMuted,
      accentBronze: accentBronze ?? this.accentBronze,
      accentBronzeHover: accentBronzeHover ?? this.accentBronzeHover,
      accentGold: accentGold ?? this.accentGold,
      accentJade: accentJade ?? this.accentJade,
      accentVermilion: accentVermilion ?? this.accentVermilion,
      borderHairline: borderHairline ?? this.borderHairline,
      borderStrong: borderStrong ?? this.borderStrong,
      borderDarkHairline: borderDarkHairline ?? this.borderDarkHairline,
    );
  }

  @override
  BlindspotPalette lerp(ThemeExtension<BlindspotPalette>? other, double t) {
    if (other is! BlindspotPalette) return this;
    return BlindspotPalette(
      bgParchment: Color.lerp(bgParchment, other.bgParchment, t) ?? bgParchment,
      bgLinen: Color.lerp(bgLinen, other.bgLinen, t) ?? bgLinen,
      bgPaper: Color.lerp(bgPaper, other.bgPaper, t) ?? bgPaper,
      bgLacquer: Color.lerp(bgLacquer, other.bgLacquer, t) ?? bgLacquer,
      bgLacquerElevated: Color.lerp(bgLacquerElevated, other.bgLacquerElevated, t) ?? bgLacquerElevated,
      inkPrimary: Color.lerp(inkPrimary, other.inkPrimary, t) ?? inkPrimary,
      inkSecondary: Color.lerp(inkSecondary, other.inkSecondary, t) ?? inkSecondary,
      inkMuted: Color.lerp(inkMuted, other.inkMuted, t) ?? inkMuted,
      inkOnDark: Color.lerp(inkOnDark, other.inkOnDark, t) ?? inkOnDark,
      inkOnDarkMuted: Color.lerp(inkOnDarkMuted, other.inkOnDarkMuted, t) ?? inkOnDarkMuted,
      accentBronze: Color.lerp(accentBronze, other.accentBronze, t) ?? accentBronze,
      accentBronzeHover: Color.lerp(accentBronzeHover, other.accentBronzeHover, t) ?? accentBronzeHover,
      accentGold: Color.lerp(accentGold, other.accentGold, t) ?? accentGold,
      accentJade: Color.lerp(accentJade, other.accentJade, t) ?? accentJade,
      accentVermilion: Color.lerp(accentVermilion, other.accentVermilion, t) ?? accentVermilion,
      borderHairline: Color.lerp(borderHairline, other.borderHairline, t) ?? borderHairline,
      borderStrong: Color.lerp(borderStrong, other.borderStrong, t) ?? borderStrong,
      borderDarkHairline: Color.lerp(borderDarkHairline, other.borderDarkHairline, t) ?? borderDarkHairline,
    );
  }
}

class BlindspotTheme {
  static const String fontDisplay = 'Space Grotesk';
  static const String fontBody = 'Inter';

  static ThemeData light() => _build(Brightness.light, BlindspotPalette.light);

  static ThemeData dark() => _build(Brightness.dark, BlindspotPalette.dark);

  static ThemeData _build(Brightness brightness, BlindspotPalette p) {
    final isDark = brightness == Brightness.dark;
    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      fontFamily: fontBody,
      scaffoldBackgroundColor: p.bgParchment,
      colorScheme: isDark
          ? ColorScheme.dark(
              primary: p.accentBronze,
              secondary: p.accentJade,
              surface: p.bgPaper,
              onPrimary: p.bgLacquer,
              onSurface: p.inkPrimary,
            )
          : ColorScheme.light(
              primary: p.accentBronze,
              secondary: p.accentJade,
              surface: p.bgPaper,
              onPrimary: p.inkOnDark,
              onSurface: p.inkPrimary,
            ),
      dividerColor: p.borderHairline,
      extensions: [p],
      textTheme: TextTheme(
        displayLarge: TextStyle(
          fontFamily: fontDisplay,
          fontWeight: FontWeight.w500,
          letterSpacing: -1.4,
          color: p.inkPrimary,
        ),
        headlineMedium: TextStyle(
          fontFamily: fontDisplay,
          fontWeight: FontWeight.w500,
          letterSpacing: -0.9,
          color: p.inkPrimary,
        ),
        titleLarge: TextStyle(
          fontFamily: fontDisplay,
          fontWeight: FontWeight.w500,
          letterSpacing: -0.5,
          color: p.inkPrimary,
        ),
        bodyLarge: TextStyle(
          fontFamily: fontBody,
          fontSize: 16,
          height: 1.55,
          letterSpacing: -0.2,
          color: p.inkPrimary,
        ),
        bodyMedium: TextStyle(
          fontFamily: fontBody,
          fontSize: 14,
          height: 1.5,
          letterSpacing: -0.15,
          color: p.inkSecondary,
        ),
      ),
    );
  }
}
