import 'package:flutter/material.dart';

class AppTheme {
  // ===============================
  // COLOR PALETTE DEFINITIONS
  // ===============================
  static const Color primaryYellow = Colors.yellow;
  static const Color darkBackground = Color.fromARGB(255, 32, 32, 32);
  static const Color cardBackground = Color.fromARGB(255, 48, 48, 48);
  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Colors.grey;
  static const Color secondaryOrange = Colors.orange;
  static const Color cryptoGreen = Colors.green;

  // ===============================
  // LIGHT THEME CONFIGURATION
  // ===============================
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,

    // Color scheme based on primary yellow
    colorScheme: ColorScheme.fromSeed(
      seedColor: primaryYellow,
      brightness: Brightness.light,
    ),

    // App bar styling for light theme
    appBarTheme: const AppBarTheme(
      backgroundColor: primaryYellow,
      foregroundColor: Colors.black,
      elevation: 0,
      centerTitle: true,
    ),

    // Background color for screens
    scaffoldBackgroundColor: Colors.white,

    // Card styling
    cardTheme: CardThemeData(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),

    // Text styling for light theme
    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: Colors.black,
      ),
      titleLarge: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: Colors.black,
      ),
      bodyLarge: TextStyle(fontSize: 16, color: Colors.black87),
    ),
  );

  // ===============================
  // DARK THEME CONFIGURATION
  // ===============================
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,

    // Divider styling for ListView separators
    dividerTheme: const DividerThemeData(
      color: Colors.grey,
      thickness: 1,
      space: 16,
      indent: 16,
      endIndent: 16,
    ),

    // Color scheme based on primary yellow for dark mode
    colorScheme: ColorScheme.fromSeed(
      seedColor: primaryYellow,
      brightness: Brightness.dark,
    ),

    // App bar styling for dark theme
    appBarTheme: const AppBarTheme(
      backgroundColor: secondaryOrange,
      foregroundColor: Colors.black,
      elevation: 0,
      centerTitle: true,
    ),

    // Background color for dark screens
    scaffoldBackgroundColor: darkBackground,
    // Card styling for dark theme
    cardTheme: CardThemeData(
      color: cardBackground,
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),

    // Text styling for dark theme
    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: textPrimary,
      ),
      titleLarge: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: textPrimary,
      ),
      bodyLarge: TextStyle(fontSize: 16, color: textPrimary),
    ),

    // List tile styling for dark theme
    listTileTheme: const ListTileThemeData(
      textColor: textPrimary,
      iconColor: primaryYellow,
    ),
  );
}
