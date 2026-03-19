import 'package:flutter/material.dart';

class LanguagesThemeHelper {
  static Color getScaffoldBg(bool isDark) {
    return isDark ? const Color(0xFF0D1117) : Colors.white;
  }

  static Color getCardBg(bool isDark) {
    return isDark ? const Color(0xFF1A1D29) : const Color(0xFFF8F9FA);
  }

  static Color getTitleColor(bool isDark) {
    return isDark ? Colors.white : Colors.black87;
  }

  static Color getSubtitleColor(bool isDark) {
    return isDark ? const Color(0xFF9FB0C0) : Colors.black54;
  }

  static Color getBodyText(bool isDark) {
    return isDark ? Colors.white : Colors.black87;
  }

  static Color getHintColor(bool isDark) {
    return isDark ? const Color(0xFF6B7A8D) : Colors.grey.shade500;
  }

  static Color getBorderColor(bool isDark) {
    return isDark ? const Color(0xFF223241) : Colors.grey.shade300;
  }

  static Color getAccentColor() {
    return const Color(0xFF246BFD);
  }

  static Color getDropdownIconColor(bool isDark) {
    return isDark ? const Color(0xFF6B7A8D) : Colors.grey;
  }

  static Color getErrorColor() {
    return Colors.red;
  }

  static Color getSuccessColor() {
    return Colors.green;
  }
}
