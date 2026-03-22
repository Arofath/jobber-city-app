import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jobber_city_app/controllers/edit_profile_controller.dart';
import 'package:jobber_city_app/screens/profile/widget/edit_profile/build_field.dart';

class GenderField extends StatelessWidget {
  final EditProfileController controller;
  const GenderField({super.key, required this.controller});

  static const _options = ['Male', 'Female', 'Other'];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final inputBg = isDark ? const Color(0xFF2C2C2C) : const Color(0xFFF2F2F2);
    final accent = isDark ? const Color(0xFF6B94FF) : const Color(0xFF2E5BFF);
    final muted = isDark ? const Color(0xFF757575) : const Color(0xFF8C8C8C);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const FieldLabel(label: 'Gender', required: true),
        const SizedBox(height: 8),
        Obx(
          () => Row(
            children: _options.map((opt) {
              final selected = controller.gender.value == opt;
              return Expanded(
                child: GestureDetector(
                  onTap: () => controller.gender.value = opt,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    margin: EdgeInsets.only(
                      right: opt != _options.last ? 8 : 0,
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 11),
                    decoration: BoxDecoration(
                      color: selected ? accent : inputBg,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: Text(
                        opt,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: selected ? Colors.white : muted,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
