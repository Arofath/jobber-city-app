// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:jobber_city_app/utils/theme/app_colors.dart';

class CustomTextField extends StatefulWidget {
  const CustomTextField({
    super.key,
    required this.hintText,
    this.prefixIcon,
    this.isPassword = false,
    this.controller,
    this.validator,
  });

  final String hintText;
  final String? prefixIcon;
  final bool isPassword;
  final TextEditingController? controller;
  final String? Function(String? value)? validator;

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool _obscureText = true;
  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.isPassword;
    _focusNode = FocusNode();
    _focusNode.addListener(_onFocusChange);
  }

  void _onFocusChange() {
    setState(() {});
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChange);
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isFocused = _focusNode.hasFocus;

    // ── Adaptive tokens ───────────────────────────────────
    // Fill colour
    final fillColor = isFocused
        ? (isDark
              ? const Color(0xFF1A2040) // dark focused  → deep navy
              : AppColors
                    .textfieldselected) // light focused → your existing colour
        : (isDark
              ? const Color(0xFF16181E) // dark idle     → dark card
              : Colors.grey.shade100); // light idle    → your existing colour

    // Border for enabled state
    final enabledBorderColor = isDark
        ? const Color(0xFF252836) // dark → subtle border
        : Colors.grey.shade100; // light → your existing (no visible border)

    // Hint colour
    final hintColor = isDark ? const Color(0xFF5A6285) : Colors.grey;

    // Text colour
    final textColor = isDark ? const Color(0xFFEDF0FF) : Colors.black87;

    // Prefix icon colour
    final iconColor = isFocused
        ? AppColors.primaryColor
        : (isDark ? const Color(0xFF5A6285) : AppColors.textSecondary);

    // Suffix eye icon colour
    final eyeColor = isFocused
        ? AppColors.primaryColor
        : (isDark ? const Color(0xFF5A6285) : Colors.black);

    return TextFormField(
      controller: widget.controller,
      focusNode: _focusNode,
      obscureText: widget.isPassword ? _obscureText : false,
      validator: widget.validator,
      style: TextStyle(color: textColor, fontSize: 15),
      cursorColor: AppColors.primaryColor,
      decoration: InputDecoration(
        hintText: widget.hintText,
        hintStyle: TextStyle(color: hintColor),

        // Prefix icon
        prefixIcon: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Image.asset(
            widget.prefixIcon!,
            height: 20,
            width: 20,
            color: iconColor,
          ),
        ),

        // Suffix eye toggle
        suffixIcon: widget.isPassword
            ? IconButton(
                onPressed: () => setState(() => _obscureText = !_obscureText),
                icon: Icon(
                  _obscureText ? Icons.visibility_off : Icons.visibility,
                  color: eyeColor,
                ),
              )
            : null,

        // Fill
        filled: true,
        fillColor: fillColor,

        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 15,
        ),

        // Borders
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: enabledBorderColor, width: 0.75),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColors.primaryColor, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.red, width: 2),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.red, width: 2),
        ),
      ),
    );
  }
}
