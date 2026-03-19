import 'package:flutter/material.dart';

class ApplicationThemeHelper {
  // ── Scaffold ──────────────────────────────────────────────────
  static Color getScaffoldBg(bool isDark) =>
      isDark ? const Color(0xFF14161F) : const Color(0xFFF5F7FA);

  // ── Cards / search field ──────────────────────────────────────
  static Color getCardBg(bool isDark) =>
      isDark ? const Color(0xFF1E2130) : const Color(0xFFFFFFFF);

  static Color getSearchFieldBg(bool isDark) =>
      isDark ? const Color(0xFF1E2130) : const Color(0xFFFFFFFF);

  // ── Text ──────────────────────────────────────────────────────
  static Color getTitleColor(bool isDark) =>
      isDark ? const Color(0xFFFFFFFF) : const Color(0xFF111827);

  static Color getSubtitleColor(bool isDark) =>
      isDark ? const Color(0xFF8A94A6) : const Color(0xFF6B7280);

  static Color getBodyText(bool isDark) =>
      isDark ? const Color(0xFFE2E8F0) : const Color(0xFF374151);

  static Color getHintColor(bool isDark) =>
      isDark ? const Color(0xFF5A6478) : const Color(0xFF9CA3AF);

  // ── Icons ─────────────────────────────────────────────────────
  static Color getIconColor(bool isDark) =>
      isDark ? const Color(0xFF8A94A6) : const Color(0xFF6B7280);

  static Color getEmptyStateIconColor(bool isDark) =>
      isDark ? const Color(0xFF3A3F52) : const Color(0xFFD1D5DB);

  // ── Border ───────────────────────────────────────────────────
  static Color getBorderColor(bool isDark) =>
      isDark ? const Color(0xFF2C2F3E) : const Color(0xFFE5E7EB);

  // ── Accent ───────────────────────────────────────────────────
  static Color getAccentColor() => const Color(0xFF246BFD);
}
