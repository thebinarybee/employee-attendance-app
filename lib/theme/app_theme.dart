import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Primary brand color
  static const Color primaryColor = Color(0xFF4F46E5); // soft indigo

  // Background colors
  static const Color lightBackground = Color(0xFFF8FAFC);
  static const Color darkBackground = Color(0xFF0F172A);

  // Card colors
  static const Color lightCard = Colors.white;
  static const Color darkCard = Color(0xFF1E293B);

  // Text colors
  static const Color darkText = Color(0xFF0F172A);
  static const Color lightText = Colors.white;
  static const Color greyText = Color(0xFF64748B);
  static ThemeData lightTheme = ThemeData(
    scaffoldBackgroundColor: lightBackground,
    primaryColor: primaryColor,
    textTheme: GoogleFonts.interTextTheme().apply(
      bodyColor: darkText,
      displayColor: darkText,
    ),

    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      iconTheme: IconThemeData(color: darkText),
      titleTextStyle: TextStyle(
        color: darkText,
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
    ),

    cardTheme: CardThemeData(
      color: lightCard,
      elevation: 3,
      shadowColor: Colors.black12,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        minimumSize: const Size(double.infinity, 54),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
        textStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
  );
  static ThemeData darkTheme = ThemeData(
    scaffoldBackgroundColor: darkBackground,
    primaryColor: primaryColor,
    brightness: Brightness.dark,

    textTheme: GoogleFonts.interTextTheme().apply(
      bodyColor: lightText,
      displayColor: lightText,
    ),

    cardTheme: CardThemeData(
      color: darkCard,
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
    ),


    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
        minimumSize: const Size(double.infinity, 54),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
      ),
    ),
  );
}
