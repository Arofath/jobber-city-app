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

// ── Adaptive Tokens (Pure Dark Mode) ──────────────────────────
class _Tok {
  static Color scaffoldBg(bool d) => d ? const Color(0xFF121212) : Colors.white;
  static Color surface(bool d) => d ? const Color(0xFF1E1E1E) : Colors.white;
  static Color surfaceEl(bool d) =>
      d ? const Color(0xFF2C2C2C) : const Color(0xFFF7F8FC);
  static Color border(bool d) =>
      d ? const Color(0xFF383838) : const Color(0xFFEBEDF5);
  static Color ink(bool d) => d ? Colors.white : const Color(0xFF0F0F0F);
  static Color sub(bool d) =>
      d ? const Color(0xFFAAAAAA) : const Color(0xFF4A4A4A);
  static Color muted(bool d) =>
      d ? const Color(0xFF757575) : const Color(0xFF8A8A8A);
  static Color accent(bool d) =>
      d ? const Color(0xFF6B94FF) : const Color(0xFF2E5BFF);
  static Color accentLt(bool d) =>
      d ? const Color(0xFF8AABFF) : const Color(0xFF5B7FFF);
  static Color sectionLabel(bool d) =>
      d ? const Color(0xFF757575) : const Color(0xFF8C8C8C);
}

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(EditProfileController());
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: _Tok.scaffoldBg(isDark),
      appBar: BuildAppBar(), // ⚠️ កុំភ្លេចចូលទៅ Update ពណ៌ក្នុង BuildAppBar ផង
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Avatar
            AvatarSection(controller: controller),
            const SizedBox(height: 28),

            // ── Personal Info ──────────────────────────────
            const _SectionHeader(title: 'Personal Information'),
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
            const _SectionHeader(title: 'Contact'),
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

            // ── Current Position ────────────────────────────────────
            const _SectionHeader(title: 'Current Position'),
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
            const _SectionHeader(title: 'Address'),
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
            _SaveButton(controller: controller),
          ],
        ),
      ),
    );
  }
}

// ── Section Header ────────────────────────────────────────────
class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.only(left: 2),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: _Tok.sectionLabel(isDark), // ប្រើ Token
          letterSpacing: 1.2,
        ),
      ),
    );
  }
}

// ── Save Button ───────────────────────────────────────────────
class _SaveButton extends StatelessWidget {
  final EditProfileController controller;
  const _SaveButton({required this.controller});

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthController>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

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
                  ? [_Tok.accent(isDark), _Tok.accentLt(isDark)]
                  // បើមិនទាន់ Valid ប្រើពណ៌ប្រផេះងងឹតពេល Dark Mode
                  : isDark
                  ? const [Color(0xFF2C2C2C), Color(0xFF383838)]
                  : const [Color(0xFFCCCCCC), Color(0xFFDDDDDD)],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
            borderRadius: BorderRadius.circular(18),
            boxShadow: valid
                ? [
                    BoxShadow(
                      color: _Tok.accent(
                        isDark,
                      ).withOpacity(isDark ? 0.2 : 0.35),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ]
                : [],
          ),
          child: Center(
            // បង្ហាញ Loading Spinner បើកំពុង Save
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
                      color: valid
                          ? Colors.white
                          // ពណ៌អក្សរប្រផេះពេលមិនទាន់មានទិន្នន័យពេញ
                          : isDark
                          ? const Color(0xFF757575)
                          : const Color(0xFFBBBBBB),
                      letterSpacing: 0.1,
                    ),
                  ),
          ),
        ),
      );
    });
  }
}
