// ── Input decoration helper ───────────────────────────────────
import 'package:flutter/material.dart';

const Color _accent = Color(0xFF2E5BFF);

// ── Light values (used when no context is provided) ──────────
const Color _muted = Color(0xFF8C8C8C);
const Color _inputBg = Color(0xFFF2F2F2);

// ── Dark values ──────────────────────────────────────────────
const Color _mutedDark = Color(0xFF5A6285);
const Color _inputBgDark = Color(0xFF16181E);
const Color _hintDark = Color(0xFF5A6285);
const Color _borderDark = Color(0xFF252836);

InputDecoration inputDeco({
  required String hint,
  IconData? icon,
  Widget? suffix,
  BuildContext? context, // ← optional — existing call sites need no changes
}) {
  // Resolve theme only when context is available
  final bool isDark =
      context != null && Theme.of(context).brightness == Brightness.dark;

  final fillColor = isDark ? _inputBgDark : _inputBg;
  final hintColor = isDark ? _hintDark : const Color(0xFFBBBBBB);
  final iconColor = isDark ? _mutedDark : _muted;

  return InputDecoration(
    hintText: hint,
    hintStyle: TextStyle(
      fontSize: 14,
      color: hintColor,
      fontWeight: FontWeight.w400,
    ),
    prefixIcon: icon != null ? Icon(icon, size: 18, color: iconColor) : null,
    suffixIcon: suffix,
    filled: true,
    fillColor: fillColor,
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide.none,
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: isDark
          ? const BorderSide(color: _borderDark, width: 0.75)
          : BorderSide.none,
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: _accent, width: 1.5),
    ),
  );
}
