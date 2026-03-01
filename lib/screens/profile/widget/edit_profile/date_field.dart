import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jobber_city_app/controllers/edit_profile_controller.dart';
import 'package:jobber_city_app/screens/profile/widget/edit_profile/build_field.dart';

class DateField extends StatelessWidget {
  final EditProfileController controller;
  const DateField({super.key, required this.controller});

  static const Color _inputBg = Color(0xFFF2F2F2);
    static const Color _accent = Color(0xFF2E5BFF);
      static const Color _ink = Color(0xFF1A1A1A);
  static const Color _muted = Color(0xFF8C8C8C);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const FieldLabel(label: 'Date of Birth', required: true),
        const SizedBox(height: 6),
        Obx(
          () => GestureDetector(
            onTap: () async {
              final picked = await showDatePicker(
                context: context,
                initialDate:
                    controller.dateOfBirth.value ?? DateTime(1995, 1, 1),
                firstDate: DateTime(1940),
                lastDate: DateTime.now().subtract(
                  const Duration(days: 365 * 16),
                ),
                builder: (ctx, child) => Theme(
                  data: Theme.of(ctx).copyWith(
                    colorScheme: const ColorScheme.light(
                      primary: _accent,
                      onPrimary: Colors.white,
                      surface: Colors.white,
                    ),
                  ),
                  child: child!,
                ),
              );
              if (picked != null) {
                controller.dateOfBirth.value = picked;
              }
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: _inputBg,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.calendar_today_rounded,
                    size: 18,
                    color: _muted,
                  ),
                  const SizedBox(width: 10),
                  Text(
                    controller.dateOfBirth.value != null
                        ? controller.formattedDob
                        : 'DD/MM/YYYY',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: controller.dateOfBirth.value != null
                          ? _ink
                          : const Color(0xFFBBBBBB),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
