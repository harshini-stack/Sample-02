import 'package:flutter/material.dart';

/// Premium automotive color palette and Material 3 themes for CarCareDIY.
class AppTheme {
  static const Color darkNavy = Color(0xFF0B132B);
  static const Color navySurface = Color(0xFF131E3A);
  static const Color navyElevated = Color(0xFF1C2A4A);
  static const Color automotiveBlue = Color(0xFF1E6FFF);
  static const Color performanceOrange = Color(0xFFFF6B1A);
  static const Color crispWhite = Color(0xFFFFFFFF);
  static const Color offWhite = Color(0xFFF4F7FB);
  static const Color slateBorder = Color(0xFFD8E1EE);

  static TextTheme _buildTextTheme(TextTheme base, Color primaryText, Color mutedText) {
    return base.copyWith(
      headlineSmall: base.headlineSmall?.copyWith(
        fontWeight: FontWeight.w700,
        letterSpacing: -0.4,
        color: primaryText,
      ),
      titleLarge: base.titleLarge?.copyWith(
        fontWeight: FontWeight.w700,
        letterSpacing: -0.2,
        color: primaryText,
      ),
      titleMedium: base.titleMedium?.copyWith(
        fontWeight: FontWeight.w600,
        letterSpacing: 0.0,
        color: primaryText,
      ),
      titleSmall: base.titleSmall?.copyWith(
        fontWeight: FontWeight.w600,
        color: primaryText,
      ),
      bodyMedium: base.bodyMedium?.copyWith(
        height: 1.4,
        color: mutedText,
      ),
      labelLarge: base.labelLarge?.copyWith(
        fontWeight: FontWeight.w600,
        letterSpacing: 0.2,
      ),
    );
  }

  static ThemeData get lightTheme {
    const colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: automotiveBlue,
      onPrimary: crispWhite,
      primaryContainer: darkNavy,
      onPrimaryContainer: crispWhite,
      secondary: performanceOrange,
      onSecondary: crispWhite,
      secondaryContainer: Color(0xFFFFE4D6),
      onSecondaryContainer: Color(0xFF7A2E00),
      tertiary: navyElevated,
      onTertiary: crispWhite,
      error: Color(0xFFD92D20),
      onError: crispWhite,
      errorContainer: Color(0xFFFEE4E2),
      onErrorContainer: Color(0xFF7A271A),
      surface: offWhite,
      onSurface: darkNavy,
      surfaceContainerHighest: crispWhite,
      onSurfaceVariant: Color(0xFF475569),
      outline: Color(0xFF94A3B8),
      outlineVariant: slateBorder,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: offWhite,
      textTheme: _buildTextTheme(
        ThemeData.light().textTheme,
        darkNavy,
        const Color(0xFF475569),
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: false,
        backgroundColor: darkNavy,
        foregroundColor: crispWhite,
        elevation: 0,
      ),
      cardTheme: CardThemeData(
        color: crispWhite,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: slateBorder),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: crispWhite,
        indicatorColor: automotiveBlue.withValues(alpha: 0.14),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 12,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected ? automotiveBlue : const Color(0xFF475569),
          );
        }),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: performanceOrange,
        foregroundColor: crispWhite,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: crispWhite,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: slateBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: slateBorder),
        ),
      ),
    );
  }

  static ThemeData get darkTheme {
    const colorScheme = ColorScheme(
      brightness: Brightness.dark,
      primary: automotiveBlue,
      onPrimary: crispWhite,
      primaryContainer: navyElevated,
      onPrimaryContainer: crispWhite,
      secondary: performanceOrange,
      onSecondary: crispWhite,
      secondaryContainer: Color(0xFF4A2108),
      onSecondaryContainer: Color(0xFFFFD6BF),
      tertiary: Color(0xFF3B82F6),
      onTertiary: crispWhite,
      error: Color(0xFFF97066),
      onError: darkNavy,
      errorContainer: Color(0xFF55160C),
      onErrorContainer: Color(0xFFFECDCA),
      surface: darkNavy,
      onSurface: crispWhite,
      surfaceContainerHighest: navySurface,
      onSurfaceVariant: Color(0xFFCBD5E1),
      outline: Color(0xFF475569),
      outlineVariant: Color(0xFF253559),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: darkNavy,
      textTheme: _buildTextTheme(
        ThemeData.dark().textTheme,
        crispWhite,
        const Color(0xFFCBD5E1),
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: false,
        backgroundColor: darkNavy,
        foregroundColor: crispWhite,
        elevation: 0,
      ),
      cardTheme: CardThemeData(
        color: navySurface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: Color(0xFF253559)),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: navySurface,
        indicatorColor: automotiveBlue.withValues(alpha: 0.25),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 12,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected ? crispWhite : const Color(0xFF94A3B8),
          );
        }),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: performanceOrange,
        foregroundColor: crispWhite,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: navySurface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF253559)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF253559)),
        ),
      ),
    );
  }
}
