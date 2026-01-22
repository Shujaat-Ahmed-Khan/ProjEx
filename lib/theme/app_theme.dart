import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Application-wide theme configuration
/// Centralizes colors, typography, and spacing following Material 3 principles
class AppTheme {
  // Brand Colors - Matching the HTML gradient design
  static const Color primaryBlue = Color(0xFF2563EB);
  static const Color primaryBlueDark = Color(0xFF1E40AF);
  static const Color primaryBlueHover = Color(0xFF1D4ED8);

  // Neutral Colors
  static const Color backgroundColor = Color(0xFFF4F6F8);
  static const Color cardBackground = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFF1E293B);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color textTertiary = Color(0xFF475569);
  static const Color borderColor = Color(0xFFE2E8F0);
  static const Color chartMuted = Color(0xFF94A3B8);

  // Status Colors
  static const Color statusSuccess = Color(0xFF10B981); // Green
  static const Color statusWarning = Color(0xFFF59E0B); // Yellow/Orange
  static const Color statusError = Color(0xFFEF4444); // Red
  static const Color statusInfo = Color(0xFF3B82F6); // Blue
  static const Color accentPurple = Color(0xFF8B5CF6); // Purple for accents

  // Additional UI Colors
  static const Color backgroundLight = Color(0xFFF1F5F9);
  static const Color backgroundVeryLight = Color(0xFFF8FAFC);
  static const Color backgroundAlt = Color(0xFFF9FAFB);
  static const Color infoLight = Color(0xFFEFF6FF);
  static const Color infoAlt = Color(0xFFF0F9FF);
  static const Color infoBorder = Color(0xFFBAE6FD);
  static const Color infoBright = Color(0xFF0284C7);
  static const Color infoDark = Color(0xFF0369A1);
  static const Color successLight = Color(0xFFDCFCE7);
  static const Color successAlt = Color(0xFFF0FDF4);
  static const Color successBorder = Color(0xFFBBF7D0);
  static const Color successBright = Color(0xFF22C55E);
  static const Color successDark = Color(0xFF166534);
  static const Color warningLight = Color(0xFFFFF7ED);
  static const Color warningAlt = Color(0xFFFFEDD5);
  static const Color warningBorder = Color(0xFFFED7AA);
  static const Color warningBright = Color(0xFFEA580C);
  static const Color warningDark = Color(0xFF9A3412);
  static const Color errorLight = Color(0xFFFEE2E2);
  static const Color errorBright = Color(0xFFDC2626);
  static const Color errorDark = Color(0xFF991B1B);
  static const Color borderLight = Color(0xFFCBD5E1);
  static const Color textDark = Color(0xFF334155);
  static const Color textVeryDark = Color(0xFF333333);
  static const Color accentOrange = Color(0xFFF97316);
  static const Color accentPurpleDark = Color(0xFF3730A3);
  static const Color accentPurpleLight = Color(0xFFE0E7FF);
  static const Color accentPurpleDarker = Color(0xFF4338CA);
  static const Color accentPurpleAlt = Color(0xFF9333EA);
  static const Color accentPurpleVeryLight = Color(0xFFF3E8FF);
  static const Color backgroundNeutral = Color(0xFFF9FAFB);
  static const Color githubDark = Color(0xFF24292E);
  static const Color iconColor = Color(0xFF94A3B8); // Same as chartMuted

  // Spacing
  static const double spacingXS = 4.0;
  static const double spacingS = 8.0;
  static const double spacingM = 16.0;
  static const double spacingL = 24.0;
  static const double spacingXL = 32.0;
  static const double spacing2XL = 40.0;
  static const double spacing3XL = 60.0;

  // Border Radius
  static const double radiusS = 8.0;
  static const double radiusM = 12.0;
  static const double radiusL = 16.0;
  static const double radiusXL = 24.0;

  // Elevation/Shadow
  static List<BoxShadow> get cardShadow => [
    BoxShadow(
      color: Colors.black.withOpacity(0.1),
      blurRadius: 60,
      offset: const Offset(0, 20),
    ),
  ];

  static List<BoxShadow> get buttonShadow => [
    BoxShadow(
      color: primaryBlue.withOpacity(0.2),
      blurRadius: 12,
      offset: const Offset(0, 4),
    ),
  ];

  /// Main Material Theme
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      textTheme: GoogleFonts.interTextTheme(),

      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryBlue,
        primary: primaryBlue,
        secondary: primaryBlueDark,
        surface: cardBackground,
        background: backgroundColor,
      ),

      scaffoldBackgroundColor: backgroundColor,

      // App Bar Theme
      appBarTheme: const AppBarTheme(
        backgroundColor: cardBackground,
        foregroundColor: textPrimary,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: textPrimary,
          fontSize: 20,
          fontWeight: FontWeight.w600,
          fontFamily: 'Inter',
        ),
      ),

      // Input Decoration Theme
      inputDecorationTheme: InputDecorationTheme(
        filled: false,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusM),
          borderSide: const BorderSide(color: borderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusM),
          borderSide: const BorderSide(color: borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusM),
          borderSide: const BorderSide(color: primaryBlue, width: 1.5),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: spacingM,
          vertical: 14,
        ),
        hintStyle: TextStyle(
          color: iconColor,
          fontSize: 16,
          fontWeight: FontWeight.w400,
        ),
      ),

      // Elevated Button Theme
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryBlue,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusM),
          ),
          elevation: 0,
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            fontFamily: 'Inter',
          ),
        ),
      ),

      // Text Button Theme
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: primaryBlue,
          textStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            fontFamily: 'Inter',
          ),
        ),
      ),

      // Card Theme
      cardTheme: CardThemeData(
        color: cardBackground,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusL),
        ),
      ),
    );
  }

  // Text Styles
  static const TextStyle heading1 = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.w700,
    color: textPrimary,
    fontFamily: 'Inter',
  );

  static const TextStyle heading2 = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    color: textPrimary,
    fontFamily: 'Inter',
  );

  static const TextStyle heading3 = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: textPrimary,
    fontFamily: 'Inter',
  );

  static const TextStyle bodyLarge = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: textPrimary,
    fontFamily: 'Inter',
  );

  static const TextStyle bodyMedium = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: textSecondary,
    fontFamily: 'Inter',
  );

  static const TextStyle caption = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: textSecondary,
    fontFamily: 'Inter',
  );

  static const TextStyle labelMedium = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w500,
    color: textTertiary,
    fontFamily: 'Inter',
  );
}
