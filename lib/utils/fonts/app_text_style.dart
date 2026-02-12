import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTextStyles {
  // Standard Font Sizes
  static const double sizeDisplay = 32.0;
  static const double sizeHeading = 24.0;
  static const double sizeTitle = 18.0;
  static const double sizeBody = 16.0;
  static const double sizeSubTitle = 14.0;
  static const double sizeCaption = 12.0;

  // Base Roboto Style
  static TextStyle get _baseRoboto => GoogleFonts.roboto();

  // Pre-defined TextStyles
  static TextStyle get display => _baseRoboto.copyWith(
    fontSize: sizeDisplay,
    fontWeight: FontWeight.bold,
    color: Colors.black,
  );

  static TextStyle get heading => _baseRoboto.copyWith(
    fontSize: sizeHeading,
    fontWeight: FontWeight.w600,
  );

  static TextStyle get body => _baseRoboto.copyWith(
    fontSize: sizeBody,
    fontWeight: FontWeight.normal,
  );

  static TextStyle get caption => _baseRoboto.copyWith(
    fontSize: sizeCaption,
    color: Colors.grey,
  );
}