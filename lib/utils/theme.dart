import 'package:flutter/material.dart';

final ThemeData lightEcommerceTheme = ThemeData(
  primaryColor: Color(0xFFFF7043),
  scaffoldBackgroundColor: Color(0xFFFAFAFA),
  colorScheme: ColorScheme(
    brightness: Brightness.light,
    primary: Color(0xFFFF7043),
    onPrimary: Colors.white,
    secondary: Color(0xFF3E2723),
    onSecondary: Colors.white,
    background: Color(0xFFFAFAFA),
    onBackground: Color(0xFF3E2723),
    surface: Colors.white,
    onSurface: Color(0xFF3E2723),
    error: Color(0xFFEF5350),
    onError: Colors.white,
  ),
  appBarTheme: AppBarTheme(
    backgroundColor: Color(0xFFFF7043),
    foregroundColor: Colors.white,
    elevation: 0,
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: Color(0xFFFF7043),
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      padding: EdgeInsets.symmetric(vertical: 14, horizontal: 24),
    ),
  ),
  textTheme: TextTheme(
    bodyLarge: TextStyle(color: Color(0xFF3E2723)),
    bodyMedium: TextStyle(color: Color(0xFF6D4C41)),
    titleLarge: TextStyle(
      color: Color(0xFF3E2723),
      fontWeight: FontWeight.bold,
    ),
  ),
);
final ThemeData darkEcommerceTheme = ThemeData(
  primaryColor: Color(0xFFFF7043),
  scaffoldBackgroundColor: Color(0xFF121212),
  colorScheme: ColorScheme(
    brightness: Brightness.dark,
    primary: Color(0xFFFF7043),
    onPrimary: Colors.white,
    secondary: Color(0xFF3E2723),
    onSecondary: Colors.white,
    background: Color(0xFF121212),
    onBackground: Colors.white,
    surface: Color(0xFF1E1E1E),
    onSurface: Colors.white,
    error: Color(0xFFEF5350),
    onError: Colors.white,
  ),
  appBarTheme: AppBarTheme(
    backgroundColor: Color(0xFF1E1E1E),
    foregroundColor: Colors.white,
    elevation: 0,
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: Color(0xFFFF7043),
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      padding: EdgeInsets.symmetric(vertical: 14, horizontal: 24),
    ),
  ),
  textTheme: TextTheme(
    bodyLarge: TextStyle(color: Colors.white70),
    bodyMedium: TextStyle(color: Colors.white60),
    titleLarge: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
  ),
);
