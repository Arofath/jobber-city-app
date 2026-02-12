import 'package:flutter/material.dart';

class GColors{
  GColors._();
  // App basic Color
  static const Color primaryColor = Color(0xFF6200EE);
  static const Color secondaryColor = Color(0xFF03DAC6);
  static const Color accent = Color(0xFFF5F5F5);
  // Gradient Color
  static const Gradient linearGradient = LinearGradient(
    
    colors: [
      Color(0xffff9e9e),
      Color(0xfffad0c4),
      Color(0xfffad0c4),
    ],
    begin: Alignment(0.0, 0.0),
    end: Alignment(0.707, -0707),
  );
  // Text Color
  static const Color TextPrimary = Color(0xFF000000);
  static const Color TextSecondary = Color(0xFF757575);
  static const Color Textwhite = Color(0xFFBDBDBD);

  //Backgorund Color
  static const Color light = Color(0xFFFFFFFF);
  static const Color dark = Color(0xFF121212);
  static const Color primarybackground = Color(0xFFBDBDBD);


  //backgorund Cotainer Color
  static const Color lightContainer = Color(0xFFF5F5F5);
  static const Color darkContainer = Color(0xFF1E1E1E);

  // Button Color
  static const Color buttonprimary = Color(0xFF6200EE);
  static const Color buttonsecondary = Color(0xFF03DAC6);
  static const Color buttondisabled = Color(0xFFFFFFFF);

  // Border Color
  static const Color borderprimary = Color(0xFF6200EE);
  static const Color bordersecondary = Color(0xFF03DAC6);

  //Error Color
  static const Color error = Color(0xFFB00020);
  static const Color success = Color(0xFFEF9A9A);
  static const Color warning = Color(0xFFFFC107);
  static const Color info = Color(0xFF2196F3);

  //Neutral Shades
  static const Color black = Color(0xFFFFFFFF);  
  static const Color darkergrey = Color(0xFF000000);
  static const Color darkgrey = Color(0xFFBDBDBD);
  static const Color grey = Color(0xFF757575);
  static const Color lightgrey = Color(0xFFBDBDBD);
  static const Color softgrey = Color(0xFF757575);
  static const Color white = Color(0xFFBDBDBD);

  // static Color? get  => null;
}