import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jobber_city_app/controllers/edit_profile_controller.dart';
import 'package:jobber_city_app/screens/profile/widget/edit_profile/build_field.dart';
import 'package:jobber_city_app/screens/profile/widget/edit_profile/edit_profile_colors.dart';

class MaritalStatusField extends StatelessWidget {
  final EditProfileController controller;
  const MaritalStatusField({super.key, required this.controller});

  static const _options = ['Single', 'Married', 'Divorced', 'Widowed'];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final idleBg = isDark ? const Color(0xFF1C1F2A) : inputBg;
    final idleText = isDark ? const Color(0xFF5A6285) : muted;
    final idleBorder = isDark ? const Color(0xFF252836) : Colors.transparent;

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
                    color: selected ? accent : idleBg,
                    borderRadius: BorderRadius.circular(10),
                    border: selected
                        ? null
                        : Border.all(color: idleBorder, width: 0.75),
                  ),
                  child: Text(
                    opt,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: selected ? Colors.white : idleText,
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
