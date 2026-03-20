// lib/screens/edit_profile_screen.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jobber_city_app/controllers/edit_profile_controller.dart';
import 'package:jobber_city_app/screens/profile/widget/edit_profile/app_bar.dart';
import 'package:jobber_city_app/screens/profile/widget/edit_profile/build_field.dart';
import 'package:jobber_city_app/screens/profile/widget/edit_profile/date_field.dart';
import 'package:jobber_city_app/screens/profile/widget/edit_profile/gender_field.dart';
import 'package:jobber_city_app/screens/profile/widget/edit_profile/marital_status_field.dart';
import 'package:jobber_city_app/screens/profile/widget/edit_profile/optional_text_field.dart';
import 'package:jobber_city_app/screens/profile/widget/edit_profile/require_text_field.dart';
import '../../controllers/auth_controller.dart';
import 'widget/edit_profile/address_field.dart';
import 'widget/edit_profile/avatar_section.dart';
import 'widget/edit_profile/edit_profile_card.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final scaffoldBg = isDark ? const Color(0xFF0F1014) : Colors.white;
    final controller = Get.put(EditProfileController());

    return Scaffold(
      backgroundColor: scaffoldBg,
      appBar: BuildAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Avatar
            AvatarSection(controller: controller),
            const SizedBox(height: 28),

            // ── Personal Info ──────────────────────────────
            _SectionHeader(title: 'Personal Information', isDark: isDark),
            const SizedBox(height: 14),
            BuildCard(
              children: [
                FieldRow(
                  left: RequiredTextField(
                    label: 'First Name',
                    controller: controller.firstNameController,
                    hint: 'John',
                  ),
                  right: RequiredTextField(
                    label: 'Last Name',
                    controller: controller.lastNameController,
                    hint: 'Doe',
                  ),
                ),
                const SizedBox(height: 16),
                DateField(controller: controller),
                const SizedBox(height: 16),
                GenderField(controller: controller),
                const SizedBox(height: 16),
                MaritalStatusField(controller: controller),
                const SizedBox(height: 16),
                NationalityField(),
              ],
            ),

            const SizedBox(height: 24),

            // ── Contact ────────────────────────────────────
            _SectionHeader(title: 'Contact', isDark: isDark),
            const SizedBox(height: 14),
            BuildCard(
              children: [
                RequiredTextField(
                  label: 'Email Address',
                  controller: controller.emailController,
                  hint: 'john@example.com',
                  keyboardType: TextInputType.emailAddress,
                  icon: Icons.mail_outline_rounded,
                ),
                const SizedBox(height: 16),
                RequiredTextField(
                  label: 'Phone Number',
                  controller: controller.phoneNumberController,
                  hint: '0123 456 789',
                  keyboardType: TextInputType.phone,
                  icon: Icons.phone_outlined,
                ),
              ],
            ),

            const SizedBox(height: 24),

            // ── Current Position ───────────────────────────
            _SectionHeader(title: 'Current Position', isDark: isDark),
            const SizedBox(height: 14),
            BuildCard(
              children: [
                OptionalTextField(
                  label: 'Current Position',
                  controller: controller.currentPositionController,
                  hint: 'e.g. Senior Software Engineer',
                  icon: Icons.work_outline_rounded,
                ),
              ],
            ),

            const SizedBox(height: 24),

            // ── Address ────────────────────────────────────
            _SectionHeader(title: 'Address', isDark: isDark),
            const SizedBox(height: 14),
            BuildCard(
              children: [
                ProvinceField(controller: controller),
                const SizedBox(height: 16),
                DistrictField(controller: controller),
                const SizedBox(height: 16),
                CommuneField(controller: controller),
                const SizedBox(height: 16),
                VillageField(controller: controller),
                const SizedBox(height: 16),
                FieldRow(
                  left: OptionalTextField(
                    label: 'Street',
                    controller: controller.streetController,
                    hint: 'Street name',
                    icon: Icons.signpost_outlined,
                  ),
                  right: OptionalTextField(
                    label: 'House / No.',
                    controller: controller.houseController,
                    hint: 'e.g. 12A',
                    icon: Icons.home_outlined,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 32),

            // ── Save Button ────────────────────────────────
            _SaveButton(controller: controller, isDark: isDark),
          ],
        ),
      ),
    );
  }
}

// ── Section Header ────────────────────────────────────────────
class _SectionHeader extends StatelessWidget {
  final String title;
  final bool isDark;
  const _SectionHeader({required this.title, required this.isDark});

  @override
  Widget build(BuildContext context) {
    final color = isDark ? const Color(0xFF5A6285) : const Color(0xFF8C8C8C);
    return Padding(
      padding: const EdgeInsets.only(left: 2),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: color,
          letterSpacing: 1.2,
        ),
      ),
    );
  }
}

// ── Save Button ───────────────────────────────────────────────
class _SaveButton extends StatelessWidget {
  final EditProfileController controller;
  final bool isDark;
  const _SaveButton({required this.controller, required this.isDark});

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthController>();

    // Disabled gradient adapts in dark mode
    final disabledGrad = isDark
        ? [const Color(0xFF1C1F2A), const Color(0xFF252836)]
        : [const Color(0xFFCCCCCC), const Color(0xFFDDDDDD)];
    final disabledText = isDark
        ? const Color(0xFF3A3F55)
        : const Color(0xFFBBBBBB);

    return Obx(() {
      final bool valid = controller.isFormValid.value;
      final bool isLoading = authController.isLoading.value;

      return GestureDetector(
        onTap: (valid && !isLoading) ? () => controller.saveProfile() : null,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          height: 56,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: valid
                  ? const [Color(0xFF2E5BFF), Color(0xFF5B7FFF)]
                  : disabledGrad,
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
            borderRadius: BorderRadius.circular(18),
            boxShadow: valid
                ? [
                    BoxShadow(
                      color: const Color(
                        0xFF2E5BFF,
                      ).withOpacity(isDark ? 0.45 : 0.35),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ]
                : [],
          ),
          child: Center(
            child: isLoading
                ? const SizedBox(
                    height: 24,
                    width: 24,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2.5,
                    ),
                  )
                : Text(
                    'Save Profile',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: valid ? Colors.white : disabledText,
                      letterSpacing: 0.1,
                    ),
                  ),
          ),
        ),
      );
    });
  }
}
