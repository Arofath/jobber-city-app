import 'package:flutter/material.dart';

class BookmarkThemeHelper {
  static Color getScaffoldBg(bool isDark) {
    return isDark ? const Color(0xFF0D1117) : Colors.white;
  }

  static Color getCardBg(bool isDark) {
    return isDark ? const Color(0xFF1A1D29) : Colors.white;
  }

  static Color getTitleColor(bool isDark) {
    return isDark ? Colors.white : Colors.black;
  }

  static Color getSubtitleColor(bool isDark) {
    return isDark ? const Color(0xFF9FB0C0) : Colors.grey.shade600;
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

  static Color getSearchFieldBg(bool isDark) {
    return isDark ? const Color(0xFF1A1D29) : Colors.grey.shade100;
  }

  static Color getIconColor(bool isDark) {
    return isDark ? const Color(0xFF9FB0C0) : Colors.grey.shade600;
  }

  static Color getAppBarBg(bool isDark) {
    return isDark ? const Color(0xFF0D1117) : Colors.white;
  }

  static Color getDialogBg(bool isDark) {
    return isDark ? const Color(0xFF1A1D29) : Colors.white;
  }

  static Color getDialogTitleColor(bool isDark) {
    return isDark ? Colors.white : Colors.black;
  }

  static Color getDialogContentColor(bool isDark) {
    return isDark ? const Color(0xFF9FB0C0) : Colors.grey.shade700;
  }
}
