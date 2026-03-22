import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jobber_city_app/controllers/edit_profile_controller.dart';
import 'package:jobber_city_app/screens/profile/widget/edit_profile/build_field.dart';

class MaritalStatusField extends StatelessWidget {
  final EditProfileController controller;
  const MaritalStatusField({super.key, required this.controller});

  static const _options = ['Single', 'Married', 'Divorced', 'Widowed'];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final inputBg = isDark ? const Color(0xFF2C2C2C) : const Color(0xFFF2F2F2);
    final accent = isDark ? const Color(0xFF6B94FF) : const Color(0xFF2E5BFF);
    final muted = isDark ? const Color(0xFF757575) : const Color(0xFF8C8C8C);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const FieldLabel(label: 'Marital Status', required: true),
        const SizedBox(height: 8),
        Obx(
          () => Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _options.map((opt) {
              final selected = controller.maritalStatus.value == opt;
              return GestureDetector(
                onTap: () => controller.maritalStatus.value = opt,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 9,
                  ),
                  decoration: BoxDecoration(
                    color: selected ? accent : inputBg,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    opt,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: selected ? Colors.white : muted,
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
