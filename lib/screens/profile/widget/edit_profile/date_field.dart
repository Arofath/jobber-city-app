import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jobber_city_app/controllers/edit_profile_controller.dart';
import 'package:jobber_city_app/screens/profile/widget/edit_profile/build_field.dart';

class DateField extends StatelessWidget {
  final EditProfileController controller;
  const DateField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final inputBg = isDark ? const Color(0xFF2C2C2C) : const Color(0xFFF2F2F2);
    final accent = isDark ? const Color(0xFF6B94FF) : const Color(0xFF2E5BFF);
    final ink = isDark ? Colors.white : const Color(0xFF1A1A1A);
    final muted = isDark ? const Color(0xFF757575) : const Color(0xFF8C8C8C);
    final hintColor = isDark
        ? const Color(0xFF757575)
        : const Color(0xFFBBBBBB);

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
                    colorScheme: isDark
                        ? ColorScheme.dark(
                            primary: accent,
                            onPrimary: Colors.white,
                            surface: const Color(0xFF1E1E1E),
                          )
                        : ColorScheme.light(
                            primary: accent,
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
                color: inputBg,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(Icons.calendar_today_rounded, size: 18, color: muted),
                  const SizedBox(width: 10),
                  Text(
                    controller.dateOfBirth.value != null
                        ? controller.formattedDob
                        : 'DD/MM/YYYY',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: controller.dateOfBirth.value != null
                          ? ink
                          : hintColor,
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
