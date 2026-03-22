// ── Input decoration helper ───────────────────────────────────
import 'package:flutter/material.dart';

InputDecoration inputDeco({
  required String hint,
  IconData? icon,
  Widget? suffix,
  bool isDark = false, // 🌟 បន្ថែម Parameter សម្រាប់ទទួលយក Theme ពីខាងក្រៅ
}) {
  // 🌟 កំណត់ពណ៌ឱ្យប្រែប្រួលតាម Theme (Light / Dark)
  final Color inputBg = isDark
      ? const Color(0xFF2C2C2C)
      : const Color(0xFFF2F2F2);
  final Color mutedColor = isDark
      ? const Color(0xFF757575)
      : const Color(0xFF8C8C8C);
  final Color hintColor = isDark
      ? const Color(0xFF757575)
      : const Color(0xFFBBBBBB);
  final Color accentColor = isDark
      ? const Color(0xFF6B94FF)
      : const Color(0xFF2E5BFF);

  return InputDecoration(
    hintText: hint,
    hintStyle: TextStyle(
      fontSize: 14,
      color: hintColor, // ប្រើពណ៌ Hint ដែលប្រែប្រួល
      fontWeight: FontWeight.w400,
    ),
    prefixIcon: icon != null
        ? Icon(icon, size: 18, color: mutedColor) // ប្រើពណ៌ Icon ដែលប្រែប្រួល
        : null,
    suffixIcon: suffix,
    filled: true,
    fillColor: inputBg, // ប្រើពណ៌ Background ដែលប្រែប្រួល
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),

    // Border ធម្មតា (រក្សាភាពស្អាតដោយគ្មានបន្ទាត់គែម)
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide.none,
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide.none,
    ),

    // Border ពេលចុច (Focus)
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(
        color: accentColor,
        width: 1.5,
      ), // ពណ៌ Accent ប្រែប្រួល
    ),
  );
}
