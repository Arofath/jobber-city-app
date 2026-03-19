import 'package:flutter/material.dart';

class SalaryThemeHelper {
  static Color getScaffoldBg(bool isDark) {
    return isDark ? const Color(0xFF0D1117) : Colors.white;
  }

  static Color getCardBg(bool isDark) {
    return isDark ? const Color(0xFF1A1D29) : Colors.grey.shade100;
  }

  static Color getTitleColor(bool isDark) {
    return isDark ? Colors.white : Colors.black;
  }

  static Color getSubtitleColor(bool isDark) {
    return isDark ? const Color(0xFF6B7A8D) : Colors.black54;
  }

  static Color getBodyText(bool isDark) {
    return isDark ? Colors.white : Colors.black;
  }

  static Color getHintColor(bool isDark) {
    return isDark ? const Color(0xFF6B7A8D) : Colors.grey;
  }

  static Color getBorderColor(bool isDark) {
    return isDark ? const Color(0xFF3A3D47) : const Color(0xFFE1E4E8);
  }

  static Color getAccentColor() {
    return const Color(0xFF246BFD);
  }

  static Color getHandleColor(bool isDark) {
    return isDark ? const Color(0xFF6B7A8D) : Colors.grey.shade300;
  }
}
