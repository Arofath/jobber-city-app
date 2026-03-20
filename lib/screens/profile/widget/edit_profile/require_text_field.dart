import 'package:flutter/material.dart';

import 'build_field.dart';
import 'input_decoration_helper.dart';

class RequiredTextField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final String hint;
  final TextInputType? keyboardType;
  final IconData? icon;

  const RequiredTextField({
    super.key,
    required this.label,
    required this.controller,
    required this.hint,
    this.keyboardType,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final inkColor = isDark ? const Color(0xFFEDF0FF) : const Color(0xFF1A1A1A);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FieldLabel(label: label, required: true),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          cursorColor: const Color(0xFF2E5BFF),
          style: TextStyle(
            fontSize: 14,
            color: inkColor,
            fontWeight: FontWeight.w500,
          ),
          decoration: inputDeco(
            hint: hint,
            icon: icon,
            context: context, // ← passes context for dark mode fill/hint/icon
          ),
        ),
      ],
    );
  }
}
