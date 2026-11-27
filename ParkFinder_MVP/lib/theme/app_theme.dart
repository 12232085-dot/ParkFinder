import 'package:flutter/material.dart';

class AppTheme {
  static const navy = Color(0xFF102B46);
  static const blue = Color(0xFF1679D4);
  static const pale = Color(0xFFEAF3FC);
  static const green = Color(0xFF20A56B);

  static ThemeData get light => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: blue, primary: blue),
    scaffoldBackgroundColor: const Color(0xFFF5F8FC),
    appBarTheme: const AppBarTheme(backgroundColor: Colors.white, foregroundColor: navy),
    cardTheme: CardTheme(
      color: Colors.white,
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
    ),
  );
}
