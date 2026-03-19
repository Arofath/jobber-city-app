import 'package:flutter/material.dart';

class CustomerServiceThemeHelper {
  static Color getScaffoldBg(bool isDark) {
    return isDark ? const Color(0xFF0D1117) : Colors.white;
  }

  static Color getAppBarBg(bool isDark) {
    return isDark ? const Color(0xFF0D1117) : Colors.white;
  }

  static Color getTitleColor(bool isDark) {
    return isDark ? Colors.white : Colors.black;
  }

  static Color getSubtitleColor(bool isDark) {
    return isDark ? const Color(0xFF9FB0C0) : Colors.grey.shade600;
  }

  static Color getBodyText(bool isDark) {
    return isDark ? Colors.white : Colors.black;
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

  static Color getChatInputBg(bool isDark) {
    return isDark ? const Color(0xFF1A1D29) : Colors.grey.shade100;
  }

  static Color getUserBubbleColor(bool isDark) {
    return isDark ? const Color(0xFF246BFD) : Colors.blue;
  }

  static Color getOtherBubbleColor(bool isDark) {
    return isDark ? const Color(0xFF1E2130) : Colors.grey.shade200;
  }

  static Color getSendButtonColor(bool isDark) {
    return isDark ? const Color(0xFF246BFD) : Colors.blue;
  }

  static Color getIconColor(bool isDark) {
    return isDark ? const Color(0xFF9FB0C0) : Colors.grey;
  }

  static Color getOnlineIndicatorColor() {
    return const Color(0xFF22C55E);
  }

  static Color getDividerColor(bool isDark) {
    return isDark ? const Color(0xFF2C2F3E) : Colors.grey.shade300;
  }
}
