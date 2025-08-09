import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Modern Japanese Color Palette
  static const Color sakuraPink = Color(0xFFFFB7C5);
  static const Color indigoBlue = Color(0xFF4A5568);
  static const Color bambooGreen = Color(0xFF68D391);
  static const Color sunsetOrange = Color(0xFFFBD38D);
  static const Color cloudWhite = Color(0xFFF7FAFC);
  static const Color charcoalGray = Color(0xFF2D3748);
  static const Color softGray = Color(0xFFE2E8F0);
  static const Color accentRed = Color(0xFFE53E3E);

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    primarySwatch: Colors.indigo,
    primaryColor: indigoBlue,
    scaffoldBackgroundColor: cloudWhite,
    
    // Color Scheme
    colorScheme: const ColorScheme.light(
      primary: indigoBlue,
      secondary: sakuraPink,
      tertiary: bambooGreen,
      surface: Colors.white,
      background: cloudWhite,
      error: accentRed,
      onPrimary: Colors.white,
      onSecondary: charcoalGray,
      onSurface: charcoalGray,
      onBackground: charcoalGray,
    ),

    // Typography
    textTheme: GoogleFonts.notoSansTextTheme().copyWith(
      displayLarge: GoogleFonts.notoSerifJp(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: charcoalGray,
      ),
      displayMedium: GoogleFonts.notoSerifJp(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: charcoalGray,
      ),
      headlineLarge: GoogleFonts.notoSansJp(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: charcoalGray,
      ),
      headlineMedium: GoogleFonts.notoSansJp(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: charcoalGray,
      ),
      titleLarge: GoogleFonts.notoSansJp(
        fontSize: 18,
        fontWeight: FontWeight.w500,
        color: charcoalGray,
      ),
      bodyLarge: GoogleFonts.notoSansJp(
        fontSize: 16,
        color: charcoalGray,
      ),
      bodyMedium: GoogleFonts.notoSansJp(
        fontSize: 14,
        color: charcoalGray,
      ),
    ),

    // App Bar Theme
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.white,
      foregroundColor: charcoalGray,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: GoogleFonts.notoSansJp(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: charcoalGray,
      ),
    ),

    // Card Theme
    cardTheme: CardTheme(
      color: Colors.white,
      elevation: 4,
      shadowColor: Colors.black.withOpacity(0.1),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),

    // Elevated Button Theme
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: indigoBlue,
        foregroundColor: Colors.white,
        elevation: 2,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        textStyle: GoogleFonts.notoSansJp(
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
    ),

    // Bottom Navigation Bar Theme
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Colors.white,
      selectedItemColor: indigoBlue,
      unselectedItemColor: softGray,
      elevation: 8,
      type: BottomNavigationBarType.fixed,
    ),
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    primarySwatch: Colors.indigo,
    primaryColor: sakuraPink,
    scaffoldBackgroundColor: const Color(0xFF1A202C),
    
    colorScheme: const ColorScheme.dark(
      primary: sakuraPink,
      secondary: bambooGreen,
      tertiary: sunsetOrange,
      surface: Color(0xFF2D3748),
      background: Color(0xFF1A202C),
      error: accentRed,
      onPrimary: charcoalGray,
      onSecondary: Colors.white,
      onSurface: Colors.white,
      onBackground: Colors.white,
    ),

    textTheme: GoogleFonts.notoSansTextTheme(ThemeData.dark().textTheme),
    
    cardTheme: CardTheme(
      color: const Color(0xFF2D3748),
      elevation: 4,
      shadowColor: Colors.black.withOpacity(0.3),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),
  );

  // Custom Gradients
  static const LinearGradient sakuraGradient = LinearGradient(
    colors: [sakuraPink, Color(0xFFFFD6E8)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient oceanGradient = LinearGradient(
    colors: [indigoBlue, Color(0xFF667EEA)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient bambooGradient = LinearGradient(
    colors: [bambooGreen, Color(0xFF9AE6B4)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient sunsetGradient = LinearGradient(
    colors: [sunsetOrange, Color(0xFFFED7AA)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}