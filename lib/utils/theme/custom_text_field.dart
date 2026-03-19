import 'package:flutter/material.dart';
import 'package:jobber_city_app/utils/theme/app_colors.dart';

class CustomTextField extends StatefulWidget {
  final String hintText;
  final String prefixIcon;
  final bool isPassword;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;

  const CustomTextField({
    super.key,
    required this.hintText,
    required this.prefixIcon,
    this.isPassword = false,
    this.controller,
    this.keyboardType,
    this.validator,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool _obscure = true;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // ── Tokens ─────────────────────────────────────────────
    final fillColor = isDark
        ? const Color(0xFF1E2130)
        : const Color(0xFFF3F4F6);
    final hintColor = isDark
        ? const Color(0xFF5A6478)
        : const Color(0xFF9CA3AF);
    final textColor = isDark ? Colors.white : Colors.black;
    final iconColor = isDark
        ? const Color(0xFF5A6478)
        : const Color(0xFF9CA3AF);
    final borderNormal = isDark ? const Color(0xFF2C2F3E) : Colors.transparent;
    final borderFocused = AppColors.primaryColor;

    // ✅ Wrap in Theme to completely neutralise any app-level
    //    InputDecorationTheme that might override fillColor
    return Theme(
      data: Theme.of(context).copyWith(
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: fillColor,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
      ),
      child: TextFormField(
        controller: widget.controller,
        obscureText: widget.isPassword && _obscure,
        keyboardType: widget.keyboardType,
        validator: widget.validator,
        cursorColor: borderFocused,
        style: TextStyle(color: textColor, fontSize: 15, height: 1.4),
        decoration: InputDecoration(
          hintText: widget.hintText,
          hintStyle: TextStyle(color: hintColor, fontSize: 15),

          // ✅ explicitly set here too — belt AND suspenders
          filled: true,
          fillColor: fillColor,

          // ── Prefix icon ────────────────────────────────
          prefixIcon: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Image.asset(
              widget.prefixIcon,
              height: 20,
              width: 20,
              // ✅ tint icon to match dark muted colour
              color: iconColor,
            ),
          ),
          prefixIconConstraints: const BoxConstraints(
            minWidth: 48,
            minHeight: 48,
          ),

          // ── Eye icon (password only) ───────────────────
          suffixIcon: widget.isPassword
              ? IconButton(
                  splashRadius: 20,
                  icon: Icon(
                    _obscure
                        ? Icons.visibility_off_rounded
                        : Icons.visibility_rounded,
                    size: 20,
                    color: iconColor, // ✅ muted in dark
                  ),
                  onPressed: () => setState(() => _obscure = !_obscure),
                )
              : null,

          // ── Borders ────────────────────────────────────
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            // ✅ 0.5px border in dark gives field edge definition
            borderSide: BorderSide(color: borderNormal, width: 0.5),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            // ✅ blue ring on focus
            borderSide: BorderSide(color: borderFocused, width: 1.5),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Colors.redAccent, width: 1),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Colors.redAccent, width: 1.5),
          ),

          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
        ),
      ),
    );
  }
}
