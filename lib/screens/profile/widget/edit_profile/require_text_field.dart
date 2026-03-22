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
    final ink = isDark ? Colors.white : const Color(0xFF1A1A1A);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FieldLabel(label: label, required: true),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          keyboardType: keyboardType,

          style: TextStyle(
            fontSize: 14,
            color: ink,
            fontWeight: FontWeight.w500,
          ),
          decoration: inputDeco(hint: hint, icon: icon, isDark: isDark),
        ),
      ],
    );
  }
}
