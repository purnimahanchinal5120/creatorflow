import 'package:flutter/material.dart';

class AppTheme {

  static ThemeData lightTheme =
  ThemeData(
    brightness: Brightness.light,
    primarySwatch: Colors.deepPurple,
    scaffoldBackgroundColor:
    const Color(0xFFF8F9FD),
  );

  static ThemeData darkTheme =
  ThemeData(
    brightness: Brightness.dark,
    primarySwatch: Colors.deepPurple,
  );
}