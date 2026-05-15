import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Coastal Colors - "The Shoreline Editorial"
  static const Color primaryColor = Color(0xFF005072); // Deep Ocean
  static const Color primaryContainer = Color(0xFF006994); 
  static const Color onPrimary = Color(0xFFFFFFFF);
  
  static const Color secondaryColor = Color(0xFF8D4F11); // Sunset Ember
  static const Color secondaryContainer = Color(0xFFFEAC67);
  static const Color onSecondaryContainer = Color(0xFF773E00);
  
  static const Color tertiaryColor = Color(0xFF882A00); // Burnt Clay
  
  static const Color surfaceColor = Color(0xFFFBFBE2); // Level 0 (Base)
  static const Color surfaceContainerLow = Color(0xFFF5F5DC); // Level 1 (Sections)
  static const Color surfaceContainerHigh = Color(0xFFEAEAD1); // Input backgrounds
  static const Color surfaceContainerHighest = Color(0xFFE4E4CC); // Interactive states
  static const Color interactiveCardColor = Color(0xFFFFFFFF); // Level 2
  
  static const Color outlineVariant = Color(0xBFC7CF); // "Ghost border"

  // Text Colors
  static const Color onSurface = Color(0xFF1B1D0E); // Olive black

  static const Color errorColor = Color(0xFFBA1A1A);
  static const Color successColor = Color(0xFF28A745);
  static const Color warningColor = Color(0xFFFFC107);

  // Legacy Color Mappings for backwards compatibility
  static const Color backgroundColor = surfaceColor;
  static const Color textPrimaryColor = onSurface;
  static const Color textSecondaryColor = Color(0xFF70787F); // Matches the new unselected item color / outline
  static const Color textLightColor = onPrimary;

  // System UI Overlay Style for coastal theme
  static const SystemUiOverlayStyle coastalSystemUiStyle = SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
    systemNavigationBarColor: Colors.transparent,
    systemNavigationBarIconBrightness: Brightness.dark,
    systemNavigationBarDividerColor: Colors.transparent,
  );

  // System UI Overlay Style for main app screens
  static const SystemUiOverlayStyle mainAppSystemUiStyle = SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
    systemNavigationBarColor: surfaceColor,
    systemNavigationBarIconBrightness: Brightness.dark,
    systemNavigationBarDividerColor: Colors.transparent,
  );

  // Light Theme
  static ThemeData get lightTheme {
    final displayHeadlineFont = GoogleFonts.plusJakartaSansTextTheme();
    final bodyLabelFont = GoogleFonts.beVietnamProTextTheme();

    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryColor,
        brightness: Brightness.light,
        primary: primaryColor,
        primaryContainer: primaryContainer,
        onPrimary: onPrimary,
        secondary: secondaryColor,
        secondaryContainer: secondaryContainer,
        onSecondaryContainer: onSecondaryContainer,
        tertiary: tertiaryColor,
        surface: surfaceColor,
        onSurface: onSurface,
        error: errorColor,
      ),
      scaffoldBackgroundColor: surfaceColor,

      // AppBar Theme
      appBarTheme: AppBarTheme(
        backgroundColor: surfaceColor,
        foregroundColor: onSurface,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: GoogleFonts.plusJakartaSans(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: onSurface,
        ),
      ),

      // Card Theme (Soft & Intentional)
      cardTheme: const CardThemeData(
        color: interactiveCardColor,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(32)), // xl rounded corners (2rem)
        ),
        margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),

      // Elevated Button Theme (Primary)
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: onPrimary,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(9999)), // Full roundness
          textStyle: GoogleFonts.beVietnamPro(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),

      // Text Button Theme
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: primaryColor,
          textStyle: GoogleFonts.beVietnamPro(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),

      // Input Decoration Theme
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surfaceContainerHigh,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8), // sm rounded corners
          borderSide: BorderSide.none, // No bottom border
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Color(0x4D005072), width: 1), // 30% primary ghost border
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: errorColor),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
      ),

      // Bottom Navigation Bar Theme
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: surfaceColor,
        selectedItemColor: primaryColor,
        unselectedItemColor: Color(0xFF70787F),
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),

      // Text Theme
      textTheme: TextTheme(
        displayLarge: GoogleFonts.plusJakartaSans(
          fontSize: 56,
          fontWeight: FontWeight.bold,
          color: onSurface,
        ),
        displayMedium: GoogleFonts.plusJakartaSans(
          fontSize: 45,
          fontWeight: FontWeight.bold,
          color: onSurface,
        ),
        displaySmall: GoogleFonts.plusJakartaSans(
          fontSize: 36,
          fontWeight: FontWeight.bold,
          color: onSurface,
        ),
        headlineLarge: GoogleFonts.plusJakartaSans(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: onSurface,
        ),
        headlineMedium: GoogleFonts.plusJakartaSans(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: onSurface,
        ),
        headlineSmall: GoogleFonts.plusJakartaSans(
          fontSize: 24,
          fontWeight: FontWeight.w600,
          color: onSurface,
        ),
        titleLarge: GoogleFonts.plusJakartaSans(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: onSurface,
        ),
        titleMedium: GoogleFonts.plusJakartaSans(
          fontSize: 18,
          fontWeight: FontWeight.w500,
          color: onSurface,
        ),
        titleSmall: GoogleFonts.plusJakartaSans(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: onSurface,
        ),
        bodyLarge: GoogleFonts.beVietnamPro(fontSize: 16, color: onSurface),
        bodyMedium: GoogleFonts.beVietnamPro(fontSize: 14, color: onSurface),
        bodySmall: GoogleFonts.beVietnamPro(fontSize: 12, color: const Color(0xFF40484E)),
        labelLarge: GoogleFonts.beVietnamPro(fontSize: 14, fontWeight: FontWeight.w500, color: onSurface),
        labelMedium: GoogleFonts.beVietnamPro(fontSize: 12, fontWeight: FontWeight.w500, color: onSurface),
        labelSmall: GoogleFonts.beVietnamPro(fontSize: 11, fontWeight: FontWeight.w500, color: onSurface),
      ),
    );
  }
}

// Custom Colors Extension
extension CustomColors on ColorScheme {
  Color get success => AppTheme.successColor;
  Color get warning => AppTheme.warningColor;
}
