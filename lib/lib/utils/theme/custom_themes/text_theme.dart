import 'package:flutter/material.dart';

class GTextTheme {

  static TextTheme LightTheme = TextTheme(
    headlineLarge: TextStyle().copyWith(fontSize: 32.8, fontWeight: FontWeight.bold, color: Colors.black),
    headlineMedium: TextStyle().copyWith(fontSize: 24.0, fontWeight: FontWeight.w600, color: Colors.black)
  );
  static TextTheme DarkTheme = TextTheme(
    headlineLarge: TextStyle().copyWith(fontSize: 32.8, fontWeight: FontWeight.bold, color: Colors.white),
    headlineMedium: TextStyle().copyWith(fontSize: 24.0, fontWeight: FontWeight.w600, color: Colors.white)
  );
}