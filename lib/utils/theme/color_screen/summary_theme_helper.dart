import 'package:flutter/material.dart';

class SummaryThemeHelper {
  static Color getScaffoldBg(bool isDark) {
    return isDark ? const Color(0xFF0D1117) : Colors.white;
  }

  static Color getCardBg(bool isDark) {
    return isDark ? const Color(0xFF1A1D29) : const Color(0xFFF8F9FA);
  }

  static Color getAccentBlue() {
    return const Color(0xFF246BFD);
  }

  static Color getTitleWhite() {
    return Colors.white;
  }

  static Color getTitleBlack() {
    return Colors.black;
  }

  static Color getSubtitleGrey(bool isDark) {
    return isDark ? const Color(0xFF6B7A8D) : Colors.grey.shade600;
  }

  static Color getBodyText(bool isDark) {
    return isDark ? Colors.white : Colors.black;
  }

  static Color getBorderColor(bool isDark) {
    return isDark ? const Color(0xFF3A3D47) : const Color(0xFFE1E4E8);
  }
}
