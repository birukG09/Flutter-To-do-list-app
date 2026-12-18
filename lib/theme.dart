import 'package:flutter/material.dart';

const Color kGreen = Color(0xFF2E7D32);
const Color kLightGreen = Color(0xFFE8F5E9);
const Color kBorderGreen = Color(0xFFA5D6A7);
const Color kTextDark = Color(0xFF1B3A1F);
const Color kTextMuted = Color(0xFF6B8F6E);

final ThemeData appTheme = ThemeData(
  useMaterial3: true,
  colorScheme: const ColorScheme.light(
    primary: kGreen,
    onPrimary: Colors.white,
    secondary: Color(0xFF43A047),
    onSecondary: Colors.white,
    surface: Colors.white,
    onSurface: kTextDark,
  ),
  scaffoldBackgroundColor: Colors.white,
  appBarTheme: const AppBarTheme(
    backgroundColor: kGreen,
    foregroundColor: Colors.white,
    centerTitle: true,
    elevation: 0,
  ),
  floatingActionButtonTheme: const FloatingActionButtonThemeData(
    backgroundColor: kGreen,
    foregroundColor: Colors.white,
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: kGreen,
      foregroundColor: Colors.white,
      disabledBackgroundColor: kBorderGreen,
      disabledForegroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
  ),
  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: kGreen,
      side: const BorderSide(color: kGreen),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
  ),
  textSelectionTheme: const TextSelectionThemeData(cursorColor: kGreen),
  inputDecorationTheme: const InputDecorationTheme(
    border: OutlineInputBorder(),
    floatingLabelStyle: TextStyle(color: kGreen),
    focusedBorder: OutlineInputBorder(
      borderSide: BorderSide(color: kGreen, width: 2),
    ),
  ),
);
