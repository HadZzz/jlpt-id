import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Zen Minimalist Colors - Japanese inspired palette
  static const Color sakuraPink = Color(0xFFFFB7C5);
  static const Color indigoBlue = Color(0xFF2C3E50);
  static const Color bambooGreen = Color(0xFF27AE60);
  static const Color sunsetOrange = Color(0xFFE67E22);
  static const Color cloudWhite = Color(0xFFFAFAFA);
  static const Color charcoalGray = Color(0xFF2D3748);
  static const Color softGray = Color(0xFF95A5A6);
  static const Color accentRed = Color(0xFFE74C3C);
  
  // Zen Background Colors
  static const Color zenWhite = Color(0xFFF8F9FA);
  static const Color paperWhite = Color(0xFFFFFEFC);
  static const Color lightBackground = Color(0xFFFAFAFA);
  
  // Calligraphy Ink Colors
  static const Color inkBlack = Color(0xFF1A1A1A);
  static const Color brushGray = Color(0xFF4A4A4A);
  static const Color fadeInk = Color(0xFF6C6C6C);
  
  // Dark Theme Colors
  static const Color darkBackground = Color(0xFF121212);
  static const Color darkCard = Color(0xFF1E1E1E);
  static const Color darkSurface = Color(0xFF2C2C2C);
  static const Color darkText = Color(0xFFE0E0E0);
  static const Color darkMuted = Color(0xFFB0B0B0);

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    primarySwatch: Colors.indigo,
    primaryColor: indigoBlue,
    scaffoldBackgroundColor: lightBackground,
    
    // Color Scheme
    colorScheme: const ColorScheme.light(
      primary: indigoBlue,
      secondary: sakuraPink,
      tertiary: bambooGreen,
      surface: zenWhite,
      background: lightBackground,
      error: accentRed,
      onPrimary: Colors.white,
      onSecondary: inkBlack,
      onSurface: inkBlack,
      onBackground: inkBlack,
    ),

    // Typography with Calligraphy Feel
    textTheme: GoogleFonts.notoSerifTextTheme().copyWith(
      displayLarge: GoogleFonts.notoSerif(
        fontSize: 28,
        fontWeight: FontWeight.w400,
        color: inkBlack,
        letterSpacing: 1.2,
        height: 1.4,
      ),
      displayMedium: GoogleFonts.notoSerif(
        fontSize: 24,
        fontWeight: FontWeight.w400,
        color: inkBlack,
        letterSpacing: 1.0,
        height: 1.4,
      ),
      headlineLarge: GoogleFonts.notoSerif(
        fontSize: 22,
        fontWeight: FontWeight.w400,
        color: inkBlack,
        letterSpacing: 0.8,
        height: 1.3,
      ),
      headlineMedium: GoogleFonts.notoSerif(
        fontSize: 20,
        fontWeight: FontWeight.w400,
        color: inkBlack,
        letterSpacing: 0.6,
        height: 1.3,
      ),
      titleLarge: GoogleFonts.notoSerif(
        fontSize: 18,
        fontWeight: FontWeight.w500,
        color: inkBlack,
        letterSpacing: 0.4,
        height: 1.2,
      ),
      bodyLarge: GoogleFonts.notoSans(
        fontSize: 16,
        color: brushGray,
        letterSpacing: 0.3,
        height: 1.5,
      ),
      bodyMedium: GoogleFonts.notoSans(
        fontSize: 14,
        color: brushGray,
        letterSpacing: 0.2,
        height: 1.4,
      ),
    ),

    // App Bar Theme
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      foregroundColor: inkBlack,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: GoogleFonts.notoSerif(
        fontSize: 20,
        fontWeight: FontWeight.w500,
        color: inkBlack,
        letterSpacing: 0.5,
      ),
    ),

    // Card Theme with Calligraphy Style
    cardTheme: CardTheme(
      color: paperWhite,
      elevation: 1,
      shadowColor: Colors.black.withOpacity(0.05),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: Colors.black.withOpacity(0.08),
          width: 0.5,
        ),
      ),
    ),

    // Elevated Button Theme
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: inkBlack,
        foregroundColor: Colors.white,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        textStyle: GoogleFonts.notoSans(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.3,
        ),
      ),
    ),

    // Bottom Navigation Bar Theme
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Colors.white,
      selectedItemColor: indigoBlue,
      unselectedItemColor: softGray,
      elevation: 4,
      type: BottomNavigationBarType.fixed,
    ),
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    primarySwatch: Colors.indigo,
    primaryColor: sakuraPink,
    scaffoldBackgroundColor: darkBackground,
    
    colorScheme: const ColorScheme.dark(
      primary: sakuraPink,
      secondary: bambooGreen,
      tertiary: sunsetOrange,
      surface: darkCard,
      background: darkBackground,
      error: accentRed,
      onPrimary: darkBackground,
      onSecondary: darkText,
      onSurface: darkText,
      onBackground: darkText,
    ),

    // Dark Typography with Zen feel
    textTheme: GoogleFonts.notoSerifTextTheme(ThemeData.dark().textTheme).copyWith(
      displayLarge: GoogleFonts.notoSerif(
        fontSize: 28,
        fontWeight: FontWeight.w400,
        color: darkText,
        letterSpacing: 1.2,
        height: 1.4,
      ),
      displayMedium: GoogleFonts.notoSerif(
        fontSize: 24,
        fontWeight: FontWeight.w400,
        color: darkText,
        letterSpacing: 1.0,
        height: 1.4,
      ),
      headlineLarge: GoogleFonts.notoSerif(
        fontSize: 22,
        fontWeight: FontWeight.w400,
        color: darkText,
        letterSpacing: 0.8,
        height: 1.3,
      ),
      headlineMedium: GoogleFonts.notoSerif(
        fontSize: 20,
        fontWeight: FontWeight.w400,
        color: darkText,
        letterSpacing: 0.6,
        height: 1.3,
      ),
      titleLarge: GoogleFonts.notoSerif(
        fontSize: 18,
        fontWeight: FontWeight.w500,
        color: darkText,
        letterSpacing: 0.4,
        height: 1.2,
      ),
      bodyLarge: GoogleFonts.notoSans(
        fontSize: 16,
        color: darkMuted,
        letterSpacing: 0.3,
        height: 1.5,
      ),
      bodyMedium: GoogleFonts.notoSans(
        fontSize: 14,
        color: darkMuted,
        letterSpacing: 0.2,
        height: 1.4,
      ),
    ),

    // App Bar Theme for Dark Mode
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      foregroundColor: darkText,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: GoogleFonts.notoSerif(
        fontSize: 20,
        fontWeight: FontWeight.w500,
        color: darkText,
        letterSpacing: 0.5,
      ),
    ),
    
    // Card Theme for Dark Mode
    cardTheme: CardTheme(
      color: darkCard,
      elevation: 2,
      shadowColor: Colors.black.withOpacity(0.4),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: Colors.white.withOpacity(0.1),
          width: 0.5,
        ),
      ),
    ),

    // Elevated Button Theme for Dark Mode
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: sakuraPink,
        foregroundColor: darkBackground,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        textStyle: GoogleFonts.notoSans(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.3,
        ),
      ),
    ),

    // Bottom Navigation Bar Theme for Dark Mode
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: darkCard,
      selectedItemColor: sakuraPink,
      unselectedItemColor: darkMuted,
      elevation: 4,
      type: BottomNavigationBarType.fixed,
    ),
  );

  // Zen Gradients - More subtle and calming
  static const LinearGradient sakuraGradient = LinearGradient(
    colors: [Color(0xFFF8E8E8), Color(0xFFF0E0E0)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient oceanGradient = LinearGradient(
    colors: [Color(0xFFE8F4F8), Color(0xFFE0F0F6)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient bambooGradient = LinearGradient(
    colors: [Color(0xFFE8F8F0), Color(0xFFE0F6E8)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient sunsetGradient = LinearGradient(
    colors: [Color(0xFFF8F0E8), Color(0xFFF6E8E0)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Calligraphy Gradients
  static const LinearGradient inkGradient = LinearGradient(
    colors: [Color(0xFF2C2C2C), Color(0xFF1A1A1A)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient brushGradient = LinearGradient(
    colors: [Color(0xFF4A4A4A), Color(0xFF2C2C2C)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Calligraphy Style Decorations
  static BoxDecoration get calligraphyCard {
    return BoxDecoration(
      color: paperWhite,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(
        color: Colors.black.withOpacity(0.1),
        width: 1,
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.05),
          blurRadius: 8,
          offset: const Offset(0, 2),
        ),
      ],
    );
  }

  static BoxDecoration get brushStrokeDecoration {
    return BoxDecoration(
      gradient: brushGradient,
      borderRadius: BorderRadius.circular(8),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.2),
          blurRadius: 4,
          offset: const Offset(1, 1),
        ),
      ],
    );
  }

  // Text Styles with Calligraphy Feel
  static TextStyle get calligraphyTitle {
    return GoogleFonts.notoSerif(
      fontSize: 24,
      fontWeight: FontWeight.w400,
      color: inkBlack,
      letterSpacing: 1.2,
      height: 1.4,
    );
  }

  static TextStyle get brushText {
    return GoogleFonts.notoSans(
      fontSize: 16,
      fontWeight: FontWeight.w500,
      color: brushGray,
      letterSpacing: 0.5,
    );
  }

  // Zen Mode Colors (Ultra Minimal)
  static const Color zenBackground = Color(0xFFFFFFFE);
  static const Color zenText = Color(0xFF1A1A1A);
  static const Color zenAccent = Color(0xFF4A4A4A);
  static const Color zenBorder = Color(0xFFE8E8E8);

  // Calligraphy Brush Effects
  static BoxDecoration get inkBrushEffect {
    return BoxDecoration(
      gradient: LinearGradient(
        colors: [
          Colors.black.withOpacity(0.8),
          Colors.black.withOpacity(0.6),
          Colors.black.withOpacity(0.4),
        ],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      borderRadius: BorderRadius.circular(4),
    );
  }

  static TextStyle get kanjiCalligraphy {
    return GoogleFonts.notoSerif(
      fontSize: 32,
      fontWeight: FontWeight.w300,
      color: inkBlack,
      letterSpacing: 2.0,
      height: 1.2,
    );
  }

  // Dark Theme Zen Decorations
  static BoxDecoration get darkCalligraphyCard {
    return BoxDecoration(
      color: darkCard,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(
        color: Colors.white.withOpacity(0.1),
        width: 1,
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.3),
          blurRadius: 8,
          offset: const Offset(0, 2),
        ),
      ],
    );
  }

  static BoxDecoration get darkBrushStrokeDecoration {
    return BoxDecoration(
      gradient: LinearGradient(
        colors: [sakuraPink.withOpacity(0.8), bambooGreen.withOpacity(0.8)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      borderRadius: BorderRadius.circular(8),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.4),
          blurRadius: 4,
          offset: const Offset(1, 1),
        ),
      ],
    );
  }

  // Dark Theme Text Styles
  static TextStyle get darkCalligraphyTitle {
    return GoogleFonts.notoSerif(
      fontSize: 24,
      fontWeight: FontWeight.w400,
      color: darkText,
      letterSpacing: 1.2,
      height: 1.4,
    );
  }

  static TextStyle get darkBrushText {
    return GoogleFonts.notoSans(
      fontSize: 16,
      fontWeight: FontWeight.w500,
      color: darkMuted,
      letterSpacing: 0.5,
    );
  }

  static TextStyle get darkKanjiCalligraphy {
    return GoogleFonts.notoSerif(
      fontSize: 32,
      fontWeight: FontWeight.w300,
      color: darkText,
      letterSpacing: 2.0,
      height: 1.2,
    );
  }

  // Dark Theme Gradients
  static const LinearGradient darkSakuraGradient = LinearGradient(
    colors: [Color(0xFF2D1B2E), Color(0xFF3D2B3E)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient darkBambooGradient = LinearGradient(
    colors: [Color(0xFF1E2D1E), Color(0xFF2E3D2E)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient darkInkGradient = LinearGradient(
    colors: [Color(0xFF1A1A1A), Color(0xFF2C2C2C)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Helper method to get theme-appropriate decorations
  static BoxDecoration getCalligraphyCard(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkCalligraphyCard
        : calligraphyCard;
  }

  static TextStyle getCalligraphyTitle(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkCalligraphyTitle
        : calligraphyTitle;
  }

  static TextStyle getBrushText(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkBrushText
        : brushText;
  }

  static TextStyle getKanjiCalligraphy(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkKanjiCalligraphy
        : kanjiCalligraphy;
  }

  // Additional helper methods for theme-aware colors
  static Color getBackgroundColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkBackground
        : lightBackground;
  }

  static Color getCardColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkCard
        : paperWhite;
  }

  static Color getTextColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkText
        : inkBlack;
  }

  static Color getSurfaceColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkSurface
        : zenWhite;
  }
}