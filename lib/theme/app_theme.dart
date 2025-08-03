import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// A class that contains all theme configurations for the QR Wallet application.
/// Implements Contemporary Utility Minimalism with Warm-Cool Balance color palette.
class AppTheme {
  AppTheme._();

  // Primary Colors - Coral for energy and action-oriented elements
  static const Color primaryCoral = Color(0xFFFF6B47);
  static const Color secondaryCoral = Color(0xFFFF8C69);

  // Accent Colors - Teal for calming contrast and success states
  static const Color primaryTeal = Color(0xFF20B2AA);
  static const Color lightTeal = Color(0xFF48D1CC);

  // Neutral Colors - Clean hierarchy and readability
  static const Color neutralDark = Color(0xFF2C3E50);
  static const Color neutralMedium = Color(0xFF7F8C8D);
  static const Color neutralLight = Color(0xFFECF0F1);
  static const Color pureWhite = Color(0xFFFFFFFF);

  // Feedback Colors - Clear user communication
  static const Color successGreen = Color(0xFF27AE60);
  static const Color warningRed = Color(0xFFE74C3C);

  // Shadow and elevation colors
  static const Color shadowLight =
      Color(0x33000000); // 20% opacity for subtle elevation
  static const Color shadowDark =
      Color(0x33FFFFFF); // 20% opacity for dark theme

  // Text emphasis levels for accessibility - IMPROVED CONTRAST
  static const Color textHighEmphasisLight =
      Color(0xFF000000); // Pure black for maximum contrast
  static const Color textMediumEmphasisLight =
      Color(0xFF333333); // Dark gray for secondary text
  static const Color textDisabledLight =
      Color(0xFF757575); // Medium gray for disabled elements

  static const Color textHighEmphasisDark =
      Color(0xFFFFFFFF); // Pure white for dark theme
  static const Color textMediumEmphasisDark =
      Color(0xFFF5F5F5); // Light gray for dark theme
  static const Color textDisabledDark =
      Color(0xFFBDBDBD); // Medium gray for dark theme disabled

  /// Light theme optimized for bright retail environments and general use
  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    colorScheme: ColorScheme(
      brightness: Brightness.light,
      primary: primaryCoral,
      onPrimary: pureWhite,
      primaryContainer: secondaryCoral,
      onPrimaryContainer: pureWhite,
      secondary: primaryTeal,
      onSecondary: pureWhite,
      secondaryContainer: lightTeal,
      onSecondaryContainer: neutralDark,
      tertiary: lightTeal,
      onTertiary: neutralDark,
      tertiaryContainer: neutralLight,
      onTertiaryContainer: neutralDark,
      error: warningRed,
      onError: pureWhite,
      surface: pureWhite,
      onSurface: neutralDark,
      onSurfaceVariant: neutralMedium,
      outline: neutralLight,
      outlineVariant: neutralLight.withValues(alpha: 0.5),
      shadow: shadowLight,
      scrim: shadowLight,
      inverseSurface: neutralDark,
      onInverseSurface: pureWhite,
      inversePrimary: lightTeal,
    ),
    scaffoldBackgroundColor: pureWhite,
    cardColor: pureWhite,
    dividerColor: neutralLight,

    // AppBar theme for clean navigation
    appBarTheme: AppBarTheme(
      backgroundColor: pureWhite,
      foregroundColor: neutralDark,
      elevation: 0,
      shadowColor: shadowLight,
      surfaceTintColor: Colors.transparent,
      titleTextStyle: GoogleFonts.inter(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: neutralDark,
        letterSpacing: 0.15,
      ),
      iconTheme: const IconThemeData(
        color: neutralDark,
        size: 24,
      ),
    ),

    // Card theme for QR code containers and content separation
    cardTheme: CardTheme(
      color: pureWhite,
      elevation: 2,
      shadowColor: shadowLight,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0),
      ),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    ),

    // Bottom navigation for main app navigation
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: pureWhite,
      selectedItemColor: primaryCoral,
      unselectedItemColor: neutralMedium,
      type: BottomNavigationBarType.fixed,
      elevation: 8,
      selectedLabelStyle: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w500,
      ),
      unselectedLabelStyle: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w400,
      ),
    ),

    // Floating action button for primary scan action
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: primaryCoral,
      foregroundColor: pureWhite,
      elevation: 6,
      shape: CircleBorder(),
    ),

    // Button themes for consistent interaction patterns
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: pureWhite,
        backgroundColor: primaryCoral,
        elevation: 2,
        shadowColor: shadowLight,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        textStyle: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.1,
        ),
      ),
    ),

    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: primaryCoral,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        side: const BorderSide(color: primaryCoral, width: 1),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        textStyle: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.1,
        ),
      ),
    ),

    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: primaryCoral,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        textStyle: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.1,
        ),
      ),
    ),

    // Typography system using Inter for optimal mobile readability
    textTheme: _buildTextTheme(isLight: true),

    // Input decoration for forms and search
    inputDecorationTheme: InputDecorationTheme(
      fillColor: neutralLight,
      filled: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: const BorderSide(color: neutralLight),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: const BorderSide(color: neutralLight),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: const BorderSide(color: primaryCoral, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: const BorderSide(color: warningRed),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: const BorderSide(color: warningRed, width: 2),
      ),
      labelStyle: GoogleFonts.inter(
        color: neutralMedium,
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
      hintStyle: GoogleFonts.inter(
        color: neutralMedium,
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
    ),

    // Interactive element themes
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return primaryCoral;
        }
        return neutralMedium;
      }),
      trackColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return primaryCoral.withValues(alpha: 0.3);
        }
        return neutralLight;
      }),
    ),

    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return primaryCoral;
        }
        return Colors.transparent;
      }),
      checkColor: WidgetStateProperty.all(pureWhite),
      side: const BorderSide(color: neutralMedium, width: 1),
    ),

    radioTheme: RadioThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return primaryCoral;
        }
        return neutralMedium;
      }),
    ),

    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: primaryCoral,
      linearTrackColor: neutralLight,
    ),

    sliderTheme: SliderThemeData(
      activeTrackColor: primaryCoral,
      thumbColor: primaryCoral,
      overlayColor: primaryCoral.withValues(alpha: 0.2),
      inactiveTrackColor: neutralLight,
    ),

    tabBarTheme: TabBarTheme(
      labelColor: primaryCoral,
      unselectedLabelColor: neutralMedium,
      indicatorColor: primaryCoral,
      indicatorSize: TabBarIndicatorSize.label,
      labelStyle: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w500,
      ),
      unselectedLabelStyle: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
    ),

    tooltipTheme: TooltipThemeData(
      decoration: BoxDecoration(
        color: neutralDark.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(4),
      ),
      textStyle: GoogleFonts.inter(
        color: pureWhite,
        fontSize: 12,
        fontWeight: FontWeight.w400,
      ),
    ),

    snackBarTheme: SnackBarThemeData(
      backgroundColor: neutralDark,
      contentTextStyle: GoogleFonts.inter(
        color: pureWhite,
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
      actionTextColor: lightTeal,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.0),
      ),
    ),
    dialogTheme: DialogThemeData(backgroundColor: pureWhite),
  );

  /// Dark theme optimized for dimly lit restaurants and low-light environments
  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    colorScheme: ColorScheme(
      brightness: Brightness.dark,
      primary: lightTeal,
      onPrimary: neutralDark,
      primaryContainer: primaryTeal,
      onPrimaryContainer: pureWhite,
      secondary: secondaryCoral,
      onSecondary: neutralDark,
      secondaryContainer: primaryCoral,
      onSecondaryContainer: pureWhite,
      tertiary: primaryCoral,
      onTertiary: pureWhite,
      tertiaryContainer: secondaryCoral,
      onTertiaryContainer: neutralDark,
      error: warningRed,
      onError: pureWhite,
      surface: neutralDark,
      onSurface: pureWhite,
      onSurfaceVariant: neutralMedium,
      outline: neutralMedium,
      outlineVariant: neutralMedium.withValues(alpha: 0.5),
      shadow: shadowDark,
      scrim: shadowDark,
      inverseSurface: pureWhite,
      onInverseSurface: neutralDark,
      inversePrimary: primaryCoral,
    ),
    scaffoldBackgroundColor: neutralDark,
    cardColor: const Color(0xFF34495E), // Slightly lighter than neutralDark
    dividerColor: neutralMedium,

    // AppBar theme for dark environments
    appBarTheme: AppBarTheme(
      backgroundColor: neutralDark,
      foregroundColor: pureWhite,
      elevation: 0,
      shadowColor: shadowDark,
      surfaceTintColor: Colors.transparent,
      titleTextStyle: GoogleFonts.inter(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: pureWhite,
        letterSpacing: 0.15,
      ),
      iconTheme: const IconThemeData(
        color: pureWhite,
        size: 24,
      ),
    ),

    // Card theme for dark mode
    cardTheme: CardTheme(
      color: const Color(0xFF34495E),
      elevation: 2,
      shadowColor: shadowDark,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0),
      ),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    ),

    // Bottom navigation for dark theme
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: neutralDark,
      selectedItemColor: lightTeal,
      unselectedItemColor: neutralMedium,
      type: BottomNavigationBarType.fixed,
      elevation: 8,
      selectedLabelStyle: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w500,
      ),
      unselectedLabelStyle: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w400,
      ),
    ),

    // Floating action button for dark theme
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: lightTeal,
      foregroundColor: neutralDark,
      elevation: 6,
      shape: CircleBorder(),
    ),

    // Button themes for dark mode
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: neutralDark,
        backgroundColor: lightTeal,
        elevation: 2,
        shadowColor: shadowDark,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        textStyle: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.1,
        ),
      ),
    ),

    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: lightTeal,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        side: const BorderSide(color: lightTeal, width: 1),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        textStyle: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.1,
        ),
      ),
    ),

    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: lightTeal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        textStyle: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.1,
        ),
      ),
    ),

    // Typography for dark theme
    textTheme: _buildTextTheme(isLight: false),

    // Input decoration for dark theme
    inputDecorationTheme: InputDecorationTheme(
      fillColor: const Color(0xFF34495E),
      filled: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: const BorderSide(color: neutralMedium),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: const BorderSide(color: neutralMedium),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: const BorderSide(color: lightTeal, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: const BorderSide(color: warningRed),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: const BorderSide(color: warningRed, width: 2),
      ),
      labelStyle: GoogleFonts.inter(
        color: neutralMedium,
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
      hintStyle: GoogleFonts.inter(
        color: neutralMedium,
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
    ),

    // Interactive elements for dark theme
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return lightTeal;
        }
        return neutralMedium;
      }),
      trackColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return lightTeal.withValues(alpha: 0.3);
        }
        return neutralMedium.withValues(alpha: 0.3);
      }),
    ),

    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return lightTeal;
        }
        return Colors.transparent;
      }),
      checkColor: WidgetStateProperty.all(neutralDark),
      side: const BorderSide(color: neutralMedium, width: 1),
    ),

    radioTheme: RadioThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return lightTeal;
        }
        return neutralMedium;
      }),
    ),

    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: lightTeal,
      linearTrackColor: neutralMedium,
    ),

    sliderTheme: SliderThemeData(
      activeTrackColor: lightTeal,
      thumbColor: lightTeal,
      overlayColor: lightTeal.withValues(alpha: 0.2),
      inactiveTrackColor: neutralMedium,
    ),

    tabBarTheme: TabBarTheme(
      labelColor: lightTeal,
      unselectedLabelColor: neutralMedium,
      indicatorColor: lightTeal,
      indicatorSize: TabBarIndicatorSize.label,
      labelStyle: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w500,
      ),
      unselectedLabelStyle: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
    ),

    tooltipTheme: TooltipThemeData(
      decoration: BoxDecoration(
        color: pureWhite.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(4),
      ),
      textStyle: GoogleFonts.inter(
        color: neutralDark,
        fontSize: 12,
        fontWeight: FontWeight.w400,
      ),
    ),

    snackBarTheme: SnackBarThemeData(
      backgroundColor: pureWhite,
      contentTextStyle: GoogleFonts.inter(
        color: neutralDark,
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
      actionTextColor: primaryCoral,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.0),
      ),
    ),
    dialogTheme: DialogThemeData(backgroundColor: const Color(0xFF34495E)),
  );

  /// Helper method to build text theme with Inter font family
  /// Optimized for mobile readability with proper hierarchy
  static TextTheme _buildTextTheme({required bool isLight}) {
    final Color textHighEmphasis =
        isLight ? textHighEmphasisLight : textHighEmphasisDark;
    final Color textMediumEmphasis =
        isLight ? textMediumEmphasisLight : textMediumEmphasisDark;
    final Color textDisabled = isLight ? textDisabledLight : textDisabledDark;

    return TextTheme(
      // Display styles for large headings
      displayLarge: GoogleFonts.inter(
        fontSize: 57,
        fontWeight: FontWeight.w700,
        color: textHighEmphasis,
        letterSpacing: -0.25,
        height: 1.12,
      ),
      displayMedium: GoogleFonts.inter(
        fontSize: 45,
        fontWeight: FontWeight.w700,
        color: textHighEmphasis,
        letterSpacing: 0,
        height: 1.16,
      ),
      displaySmall: GoogleFonts.inter(
        fontSize: 36,
        fontWeight: FontWeight.w600,
        color: textHighEmphasis,
        letterSpacing: 0,
        height: 1.22,
      ),

      // Headline styles for section headers
      headlineLarge: GoogleFonts.inter(
        fontSize: 32,
        fontWeight: FontWeight.w600,
        color: textHighEmphasis,
        letterSpacing: 0,
        height: 1.25,
      ),
      headlineMedium: GoogleFonts.inter(
        fontSize: 28,
        fontWeight: FontWeight.w600,
        color: textHighEmphasis,
        letterSpacing: 0,
        height: 1.29,
      ),
      headlineSmall: GoogleFonts.inter(
        fontSize: 24,
        fontWeight: FontWeight.w500,
        color: textHighEmphasis,
        letterSpacing: 0,
        height: 1.33,
      ),

      // Title styles for cards and components
      titleLarge: GoogleFonts.inter(
        fontSize: 22,
        fontWeight: FontWeight.w500,
        color: textHighEmphasis,
        letterSpacing: 0,
        height: 1.27,
      ),
      titleMedium: GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: textHighEmphasis,
        letterSpacing: 0.15,
        height: 1.50,
      ),
      titleSmall: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: textHighEmphasis,
        letterSpacing: 0.1,
        height: 1.43,
      ),

      // Body styles for main content
      bodyLarge: GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: textHighEmphasis,
        letterSpacing: 0.5,
        height: 1.50,
      ),
      bodyMedium: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: textHighEmphasis,
        letterSpacing: 0.25,
        height: 1.43,
      ),
      bodySmall: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: textMediumEmphasis,
        letterSpacing: 0.4,
        height: 1.33,
      ),

      // Label styles for buttons and form elements
      labelLarge: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: textHighEmphasis,
        letterSpacing: 0.1,
        height: 1.43,
      ),
      labelMedium: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: textMediumEmphasis,
        letterSpacing: 0.5,
        height: 1.33,
      ),
      labelSmall: GoogleFonts.inter(
        fontSize: 11,
        fontWeight: FontWeight.w500,
        color: textDisabled,
        letterSpacing: 0.5,
        height: 1.45,
      ),
    );
  }

  /// Get monospace text style for QR code data display
  /// Uses JetBrains Mono for precise character alignment
  static TextStyle getMonospaceStyle({
    required bool isLight,
    double fontSize = 14,
    FontWeight fontWeight = FontWeight.w400,
  }) {
    final Color textColor =
        isLight ? textHighEmphasisLight : textHighEmphasisDark;

    return GoogleFonts.jetBrainsMono(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: textColor,
      letterSpacing: 0,
      height: 1.4,
    );
  }

  /// Get success color for scan confirmations
  static Color getSuccessColor() => successGreen;

  /// Get warning color for error states
  static Color getWarningColor() => warningRed;

  /// Get primary action color based on theme
  static Color getPrimaryActionColor(bool isLight) =>
      isLight ? primaryCoral : lightTeal;

  /// Get secondary action color based on theme
  static Color getSecondaryActionColor(bool isLight) =>
      isLight ? primaryTeal : secondaryCoral;
}
