import 'package:flutter/material.dart';

class SkillThemeHelper {
  static Color getScaffoldBg(bool isDark) {
    return isDark ? const Color(0xFF0D1117) : Colors.white;
  }

  static Color getCardBg(bool isDark) {
    return isDark ? const Color(0xFF1A1D29) : Colors.grey[100]!;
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
    return isDark ? const Color(0xFF6B7A8D) : Colors.grey;
  }

  static Color getBorderColor(bool isDark) {
    return isDark ? const Color(0xFF223241) : Colors.grey.shade300;
  }

  static Color getAccentColor() {
    return const Color(0xFF246BFD);
  }

  static Color getChipTextColor(bool isDark) {
    return isDark ? const Color(0xFF246BFD) : Colors.blue;
  }

  static Color getChipBorderColor(bool isDark) {
    return isDark ? const Color(0xFF246BFD) : Colors.blue;
  }

  static Color getChipDeleteIconColor(bool isDark) {
    return isDark ? const Color(0xFF246BFD) : Colors.blue;
  }

  static Color getSearchResultBg(bool isDark) {
    return isDark ? const Color(0xFF1A1D29) : Colors.grey[50]!;
  }

  static Color getSearchResultHover(bool isDark) {
    return isDark ? const Color(0xFF223241) : Colors.grey[200]!;
  }

  static Color getErrorColor() {
    return Colors.red;
  }

  static Color getSuccessColor() {
    return Colors.green;
  }
}
