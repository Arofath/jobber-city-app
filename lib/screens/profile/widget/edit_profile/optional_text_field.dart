import 'package:flutter/material.dart';
import 'package:jobber_city_app/screens/profile/widget/edit_profile/build_field.dart';
import 'package:jobber_city_app/screens/profile/widget/edit_profile/input_decoration_helper.dart';

class OptionalTextField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final String hint;
  final TextInputType? keyboardType;
  final IconData? icon;

  const OptionalTextField({
    super.key,
    required this.label,
    required this.controller,
    required this.hint,
    this.keyboardType,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    // 🌟 ឆែក Theme
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final ink = isDark ? Colors.white : const Color(0xFF1A1A1A);
    // ពណ៌ Cursor
    final cursorColor = isDark
        ? const Color(0xFF8AABFF)
        : const Color(0xFF2E5BFF);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FieldLabel(label: label), // FieldLabel នេះកែ Dark Mode រួចហើយ
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          cursorColor: cursorColor, // ប្តូរពណ៌ Cursor កុំឱ្យបាត់ក្នុង Dark Mode
          style: TextStyle(
            fontSize: 14,
            color: ink,
            fontWeight: FontWeight.w500,
          ),
          // 🌟 បន្ថែម isDark បញ្ជូនទៅកាន់ inputDeco
          decoration: inputDeco(hint: hint, icon: icon, isDark: isDark),
        ),
      ],
    );
  }
}
