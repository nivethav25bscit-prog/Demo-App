import 'package:material_ui/material_ui.dart';

/// Official Scamora color palette.
abstract final class ScamoraColors {
  static const Color midnightBlack = Color(0xFF05090D);
  static const Color deepNavy = Color(0xFF061B2B);
  static const Color emeraldGreen = Color(0xFF00C98B);
  static const Color electricBlue = Color(0xFF087BC2);
  static const Color neonCyan = Color(0xFF19D9F2);
  static const Color skyBlue = Color(0xFF69CFFF);
  static const Color white = Color(0xFFFFFFFF);
  static const Color warningYellow = Color(0xFFFFD54F);
  static const Color dangerRed = Color(0xFFFF647C);
}

/// Spacing scale in logical pixels.
abstract final class ScamoraSpacing {
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
  static const double xxl = 48.0;
}

/// Border radius tokens.
abstract final class ScamoraRadius {
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 12.0;
  static const double lg = 16.0;
  static const double xl = 24.0;
  static const double pill = 9999.0;

  static final BorderRadius card = BorderRadius.circular(lg);
  static final BorderRadius button = BorderRadius.circular(md);
  static final BorderRadius chip = BorderRadius.circular(pill);
}

/// Elevation shadow presets.
abstract final class ScamoraShadows {
  static const List<BoxShadow> sm = [
    BoxShadow(
      color: Color(0x40000000),
      offset: Offset(0, 2),
      blurRadius: 4,
    ),
  ];

  static const List<BoxShadow> md = [
    BoxShadow(
      color: Color(0x59000000),
      offset: Offset(0, 4),
      blurRadius: 8,
    ),
  ];

  static const List<BoxShadow> lg = [
    BoxShadow(
      color: Color(0x73000000),
      offset: Offset(0, 8),
      blurRadius: 16,
    ),
  ];

  static const List<BoxShadow> glowCyan = [
    BoxShadow(
      color: Color(0x5919D9F2),
      offset: Offset.zero,
      blurRadius: 12,
    ),
  ];

  static const List<BoxShadow> glowEmerald = [
    BoxShadow(
      color: Color(0x5900C98B),
      offset: Offset.zero,
      blurRadius: 12,
    ),
  ];
}

/// Typography scale for Scamora.
abstract final class ScamoraTypography {
  static const TextTheme textTheme = TextTheme(
    displaySmall: TextStyle(
      fontSize: 34,
      height: 42 / 34,
      fontWeight: FontWeight.w700,
      color: ScamoraColors.white,
    ),
    headlineMedium: TextStyle(
      fontSize: 28,
      height: 36 / 28,
      fontWeight: FontWeight.w700,
      color: ScamoraColors.white,
    ),
    titleLarge: TextStyle(
      fontSize: 22,
      height: 30 / 22,
      fontWeight: FontWeight.w600,
      color: ScamoraColors.white,
    ),
    titleMedium: TextStyle(
      fontSize: 18,
      height: 26 / 18,
      fontWeight: FontWeight.w600,
      color: ScamoraColors.white,
    ),
    bodyLarge: TextStyle(
      fontSize: 16,
      height: 24 / 16,
      fontWeight: FontWeight.w400,
      color: ScamoraColors.white,
    ),
    bodyMedium: TextStyle(
      fontSize: 14,
      height: 20 / 14,
      fontWeight: FontWeight.w400,
      color: ScamoraColors.skyBlue,
    ),
    labelMedium: TextStyle(
      fontSize: 12,
      height: 16 / 12,
      fontWeight: FontWeight.w500,
      color: ScamoraColors.neonCyan,
    ),
  );
}

/// Material 3 ThemeData for Scamora.
abstract final class ScamoraTheme {
  static ThemeData get darkTheme {
    const colorScheme = ColorScheme(
      brightness: Brightness.dark,
      primary: ScamoraColors.emeraldGreen,
      onPrimary: ScamoraColors.midnightBlack,
      secondary: ScamoraColors.electricBlue,
      onSecondary: ScamoraColors.white,
      tertiary: ScamoraColors.neonCyan,
      onTertiary: ScamoraColors.midnightBlack,
      error: ScamoraColors.dangerRed,
      onError: ScamoraColors.midnightBlack,
      surface: ScamoraColors.deepNavy,
      onSurface: ScamoraColors.white,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: ScamoraColors.midnightBlack,
      textTheme: ScamoraTypography.textTheme,
      appBarTheme: const AppBarTheme(
        backgroundColor: ScamoraColors.deepNavy,
        foregroundColor: ScamoraColors.white,
        elevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: ScamoraColors.deepNavy,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: ScamoraRadius.card,
        ),
        margin: const EdgeInsets.symmetric(vertical: ScamoraSpacing.sm),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: ScamoraColors.emeraldGreen,
          foregroundColor: ScamoraColors.midnightBlack,
          padding: const EdgeInsets.symmetric(
            horizontal: ScamoraSpacing.lg,
            vertical: ScamoraSpacing.md,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: ScamoraRadius.button,
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
