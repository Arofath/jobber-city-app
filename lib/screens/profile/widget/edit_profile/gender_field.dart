import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jobber_city_app/controllers/edit_profile_controller.dart';
import 'package:jobber_city_app/screens/profile/widget/edit_profile/build_field.dart';

class GenderField extends StatelessWidget {
  final EditProfileController controller;
  const GenderField({super.key, required this.controller});

  static const _options = ['Male', 'Female', 'Other'];
  static const Color _accent = Color(0xFF2E5BFF);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final idleBg = isDark ? const Color(0xFF1C1F2A) : const Color(0xFFF2F2F2);
    final idleText = isDark ? const Color(0xFF5A6285) : const Color(0xFF8C8C8C);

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
                      color: selected ? _accent : idleBg,
                      borderRadius: BorderRadius.circular(10),
                      border: selected
                          ? null
                          : Border.all(
                              color: isDark
                                  ? const Color(0xFF252836)
                                  : Colors.transparent,
                              width: 0.75,
                            ),
                    ),
                    child: Center(
                      child: Text(
                        opt,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: selected ? Colors.white : idleText,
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
