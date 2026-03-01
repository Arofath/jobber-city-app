// ── Input decoration helper ───────────────────────────────────
import 'package:flutter/material.dart';

const Color _muted = Color(0xFF8C8C8C);
const Color _accent = Color(0xFF2E5BFF);
const Color _inputBg = Color(0xFFF2F2F2);

InputDecoration inputDeco({
  required String hint,
  IconData? icon,
  Widget? suffix,
}) {
  return InputDecoration(
    hintText: hint,
    hintStyle: const TextStyle(
      fontSize: 14,
      color: Color(0xFFBBBBBB),
      fontWeight: FontWeight.w400,
    ),
    prefixIcon: icon != null ? Icon(icon, size: 18, color: _muted) : null,
    suffixIcon: suffix,
    filled: true,
    fillColor: _inputBg,
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide.none,
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide.none,
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: _accent, width: 1.5),
    ),
  );
}
