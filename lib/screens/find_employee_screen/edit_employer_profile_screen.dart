// lib/screens/employer/edit_employer_profile_screen.dart

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:jobber_city_app/controllers/auth_controller.dart';
import 'package:jobber_city_app/utils/dynamic_image.dart'; // ប្រើសម្រាប់បង្ហាញរូបភាពពី URL ឬ Path

class EditEmployerProfileScreen extends StatefulWidget {
  const EditEmployerProfileScreen({super.key});

  @override
  State<EditEmployerProfileScreen> createState() =>
      _EditEmployerProfileScreenState();
}

class _EditEmployerProfileScreenState extends State<EditEmployerProfileScreen> {
  final AuthController _authCtrl = Get.find<AuthController>();

  File? _logoFile;
  final _companyNameCtrl = TextEditingController();
  final _websiteCtrl = TextEditingController();
  final _aboutCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _telegramCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    final profile = _authCtrl.profileData.value;

    if (profile != null) {
      _companyNameCtrl.text = profile.companyName ?? profile.firstName;
      _websiteCtrl.text = profile.website ?? '';
      _aboutCtrl.text = profile.aboutCompany ?? profile.position ?? '';
      _emailCtrl.text = profile.email ?? '';
      _phoneCtrl.text = profile.phone ?? '';
      _telegramCtrl.text = profile.telegram ?? '';
    }
  }

  Future<void> _pickLogo() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() => _logoFile = File(picked.path));
    }
  }

  Future<void> _saveProfile() async {
    final currentProfile = _authCtrl.profileData.value;
    if (currentProfile == null) return;

    final updatedProfile = currentProfile.copyWith(
      companyName: _companyNameCtrl.text.trim(),
      website: _websiteCtrl.text.trim(),
      aboutCompany: _aboutCtrl.text.trim(),
      email: _emailCtrl.text.trim(),
      phone: _phoneCtrl.text.trim(),
      telegram: _telegramCtrl.text.trim(),
      photoUrl: _logoFile?.path ?? currentProfile.photoUrl,
    );

    bool isSuccess = await _authCtrl.updateProfile(updatedProfile);

    if (isSuccess) {
      Get.back();
      Get.snackbar(
        "Success",
        "Profile updated!",
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Color accentColor = const Color(0xFF2E5BFF);
    final Color scaffoldBg = isDark ? const Color(0xFF121212) : Colors.white;
    final Color cardBg = isDark
        ? Colors.white.withOpacity(0.05)
        : const Color(0xFFF5F5F5);

    return Scaffold(
      backgroundColor: scaffoldBg,
      appBar: AppBar(
        backgroundColor: scaffoldBg,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            size: 18,
            color: isDark ? Colors.white : Colors.black,
          ),
          onPressed: () => Get.back(),
        ),
        title: Text(
          'Edit Company Profile',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: isDark ? Colors.white : Colors.black,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // ── Logo Picker ──
            Center(
              child: GestureDetector(
                onTap: _pickLogo,
                child: Container(
                  width: 110,
                  height: 110,
                  decoration: BoxDecoration(
                    color: cardBg,
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(
                      color: accentColor.withOpacity(0.4),
                      width: 2,
                    ),
                  ),
                  child: Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(26),
                        child: _logoFile != null
                            ? Image.file(
                                _logoFile!,
                                width: 110,
                                height: 110,
                                fit: BoxFit.cover,
                              )
                            : (_authCtrl.profileData.value?.photoUrl != null
                                  ? DynamicImage(
                                      path: _authCtrl
                                          .profileData
                                          .value!
                                          .photoUrl!,
                                      fit: BoxFit.cover,
                                    )
                                  : Center(
                                      child: Icon(
                                        Icons.business_rounded,
                                        size: 40,
                                        color: accentColor,
                                      ),
                                    )),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: accentColor,
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(12),
                              bottomRight: Radius.circular(24),
                            ),
                          ),
                          child: const Icon(
                            Icons.camera_alt_rounded,
                            color: Colors.white,
                            size: 16,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),

            // ── Forms ──
            _buildTextField(
              context,
              "Company Name",
              _companyNameCtrl,
              Icons.business_rounded,
            ),
            const SizedBox(height: 16),
            _buildTextField(
              context,
              "Website URL",
              _websiteCtrl,
              Icons.language_rounded,
            ),
            const SizedBox(height: 16),
            _buildTextField(
              context,
              "About Company",
              _aboutCtrl,
              Icons.info_outline_rounded,
              maxLines: 4,
            ),
            const SizedBox(height: 16),
            _buildTextField(context, "Email", _emailCtrl, Icons.email_outlined),
            const SizedBox(height: 16),
            _buildTextField(context, "Phone", _phoneCtrl, Icons.phone_outlined),
            const SizedBox(height: 16),
            _buildTextField(
              context,
              "Telegram (Link or @user)",
              _telegramCtrl,
              Icons.send_rounded,
            ),

            const SizedBox(height: 40),

            // ── Save Button ──
            SizedBox(
              width: double.infinity,
              height: 54,
              child: Obx(() {
                bool isLoading = _authCtrl.isLoading.value;
                return ElevatedButton(
                  onPressed: isLoading ? null : _saveProfile,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: accentColor,
                    foregroundColor: Colors.white,
                    disabledBackgroundColor: accentColor.withOpacity(0.5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 0,
                  ),
                  child: isLoading
                      ? const SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : const Text(
                          'Save Changes',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                );
              }),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(
    BuildContext context,
    String label,
    TextEditingController ctrl,
    IconData icon, {
    int maxLines = 1,
  }) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 8),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: isDark ? Colors.white70 : Colors.black87,
            ),
          ),
        ),
        TextField(
          controller: ctrl,
          maxLines: maxLines,
          style: TextStyle(color: isDark ? Colors.white : Colors.black),
          decoration: InputDecoration(
            prefixIcon: maxLines == 1
                ? Icon(
                    icon,
                    color: isDark ? Colors.white54 : Colors.grey,
                    size: 20,
                  )
                : null,
            filled: true,
            fillColor: isDark
                ? Colors.white.withOpacity(0.05)
                : const Color(0xFFF8F9FA),
            hintText: "Enter $label",
            hintStyle: TextStyle(
              color: isDark ? Colors.white24 : Colors.grey[400],
              fontSize: 14,
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(
                color: isDark ? Colors.white10 : Colors.transparent,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(
                color: Color(0xFF2E5BFF),
                width: 1.5,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
