import 'package:flutter/material.dart';

class AppTheme {
  // 🎨 Colors
  static const Color primaryColor = Color(0xFF22419C);
  static const Color backgroundColor = Colors.white;

  // 📐 Paddings
  static const EdgeInsets screenPadding = EdgeInsets.all(8.0);

  // 📝 Text Styles
  static const TextStyle bottomNavLabel = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: primaryColor,
  );

  // 🧩 ThemeData (for MaterialApp theme)
  static ThemeData get themeData {
    return ThemeData(
      primaryColor: primaryColor,
      scaffoldBackgroundColor: backgroundColor,
      colorScheme: ColorScheme.fromSeed(seedColor: primaryColor),
    );
  }
}
