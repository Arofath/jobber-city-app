// lib/screens/employer/edit_employer_profile_screen.dart

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:jobber_city_app/controllers/auth_controller.dart';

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
    // ទាញយកទិន្នន័យពី Controller
    final profile = _authCtrl.profileData.value;

    if (profile != null) {
      // 🌟 ១. Company Name
      _companyNameCtrl.text = profile.companyName ?? profile.firstName;

      // 🌟 ២. Website
      _websiteCtrl.text = profile.website ?? '';

      // 🌟 ៣. About Company (ត្រូវប្រាកដថាហៅ aboutCompany មុនគេ)
      _aboutCtrl.text = profile.aboutCompany ?? profile.position ?? '';

      // 🌟 ៤. Contact Information
      _emailCtrl.text = profile.email ?? '';
      _phoneCtrl.text = profile.phone ?? '';
      _telegramCtrl.text = profile.telegram ?? '';

      // 🌟 ៥. Logo
      if (profile.photoUrl != null && profile.photoUrl!.isNotEmpty) {
        _logoFile = File(profile.photoUrl!);
      }
    }
  }

  Future<void> _pickLogo() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() => _logoFile = File(picked.path));
    }
  }

  Future<void> _saveProfile() async {
    // ក. ទាញយក Profile ចាស់សិន ដើម្បីកុំឱ្យបាត់ Field ផ្សេងៗដែលមិនបានកែប្រែ
    final currentProfile = _authCtrl.profileData.value;
    if (currentProfile == null) return;

    // ខ. រៀបចំទិន្នន័យថ្មី
    // បញ្ជាក់៖ ត្រូវប្រាកដថា UserProfileModel របស់អ្នកមានអនុគមន៍ copyWith
    final updatedProfile = currentProfile.copyWith(
      companyName: _companyNameCtrl.text.trim(),
      website: _websiteCtrl.text.trim(),
      aboutCompany: _aboutCtrl.text.trim(),
      email: _emailCtrl.text.trim(),
      phone: _phoneCtrl.text.trim(),
      telegram: _telegramCtrl.text.trim(),
      // យករូប Logo ថ្មីបើមានរើស បើអត់រើសទេទុករូបចាស់
      photoUrl: _logoFile?.path ?? currentProfile.photoUrl,
    );

    // គ. ហៅ Controller ឱ្យបញ្ជូនទៅ Database
    bool isSuccess = await _authCtrl.updateProfile(updatedProfile);

    // ឃ. បង្ហាញលទ្ធផល និងលោតត្រលប់ក្រោយ
    if (isSuccess) {
      Get.back(); // បិទទំព័រ Edit នេះ
      Get.snackbar(
        "Success",
        "Company profile updated successfully!",
        backgroundColor: Colors.green,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
    } else {
      Get.snackbar(
        "Failed",
        "Could not update profile. Please try again.",
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            size: 18,
            color: Colors.black,
          ),
          onPressed: () => Get.back(),
        ),
        title: const Text(
          'Edit Company Profile',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // ── Logo Picker ──
            GestureDetector(
              onTap: _pickLogo,
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: const Color(0xFFF5F5F5),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: const Color(0xFF2E5BFF).withOpacity(0.3),
                    width: 2,
                  ),
                ),
                child: _logoFile != null
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(22),
                        child: Image.file(_logoFile!, fit: BoxFit.cover),
                      )
                    : const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.add_a_photo_rounded,
                            color: Color(0xFF2E5BFF),
                          ),
                          SizedBox(height: 5),
                          Text(
                            'Logo',
                            style: TextStyle(
                              fontSize: 12,
                              color: Color(0xFF2E5BFF),
                            ),
                          ),
                        ],
                      ),
              ),
            ),
            const SizedBox(height: 30),

            // ── Forms ──
            _buildTextField(
              "Company Name",
              _companyNameCtrl,
              Icons.business_rounded,
            ),
            const SizedBox(height: 16),
            _buildTextField(
              "Website URL",
              _websiteCtrl,
              Icons.language_rounded,
            ),
            const SizedBox(height: 16),
            _buildTextField(
              "About Company",
              _aboutCtrl,
              Icons.info_outline_rounded,
              maxLines: 4,
            ),
            const SizedBox(height: 16),
            _buildTextField("Email", _emailCtrl, Icons.email_outlined),
            const SizedBox(height: 16),
            _buildTextField("Phone", _phoneCtrl, Icons.phone_outlined),
            const SizedBox(height: 16),
            _buildTextField(
              "Telegram (Link or @user)",
              _telegramCtrl,
              Icons.send_rounded,
            ),

            const SizedBox(height: 40),

            // ── Save Button ──
            SizedBox(
              width: double.infinity,
              height: 52,
              child: Obx(() {
                // ស្តាប់មើលថាតើ Controller កំពុងដំណើរការ Update ដែរឬទេ
                bool isLoading = _authCtrl.isLoading.value;

                return ElevatedButton(
                  // បើកំពុង Load គឺឃាត់មិនឱ្យចុចបានទេ
                  onPressed: isLoading ? null : _saveProfile,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2E5BFF),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: isLoading
                      ? const SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2.5,
                          ),
                        )
                      : const Text(
                          'Save Changes',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(
    String label,
    TextEditingController ctrl,
    IconData icon, {
    int maxLines = 1,
  }) {
    return TextField(
      controller: ctrl,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: maxLines == 1 ? Icon(icon, color: Colors.grey) : null,
        filled: true,
        fillColor: const Color(0xFFF5F5F5),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
