import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const primaryColor = Color(0xFF3776AB);
const secondaryColor = Color(0xFFFFD43B);
const accentColor = Color(0xFF4CAF50);

// Gamer-style font
final _textTheme = GoogleFonts.pressStart2pTextTheme();

final lightTheme = ThemeData(
  brightness: Brightness.light,
  primaryColor: primaryColor,
  scaffoldBackgroundColor: Colors.grey[100],
  colorScheme: ColorScheme.fromSeed(
    seedColor: primaryColor,
    secondary: secondaryColor,
    brightness: Brightness.light,
  ),
  textTheme: _textTheme.apply(bodyColor: Colors.black, displayColor: Colors.black),
  useMaterial3: true,
  appBarTheme: AppBarTheme(
    centerTitle: true,
    elevation: 0,
    backgroundColor: primaryColor,
    foregroundColor: Colors.white,
    titleTextStyle: _textTheme.titleLarge?.copyWith(color: Colors.white, fontSize: 10),
  ),
  cardTheme: CardThemeData( // Corrected from CardTheme
    elevation: 2,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    ),
  ),
);

final darkTheme = ThemeData(
  brightness: Brightness.dark,
  primaryColor: primaryColor,
  scaffoldBackgroundColor: const Color(0xFF1A1A1A),
  colorScheme: ColorScheme.fromSeed(
    seedColor: primaryColor,
    secondary: secondaryColor,
    brightness: Brightness.dark,
  ),
  textTheme: _textTheme.apply(bodyColor: Colors.white, displayColor: Colors.white),
  useMaterial3: true,
  appBarTheme: AppBarTheme(
    centerTitle: true,
    elevation: 0,
    backgroundColor: const Color(0xFF1A1A1A),
    titleTextStyle: _textTheme.titleLarge?.copyWith(color: Colors.white, fontSize: 10),
  ),
  cardTheme: CardThemeData( // Corrected from CardTheme
    elevation: 2,
    color: const Color(0xFF2C2C2C),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    ),
  ),
);
