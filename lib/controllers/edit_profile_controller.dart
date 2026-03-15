// lib/controllers/edit_profile_controller.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:jobber_city_app/controllers/auth_controller.dart';
import 'package:jobber_city_app/data/cambodia_location_data.dart';
import 'package:jobber_city_app/helper/database_helper.dart';
import 'package:jobber_city_app/models/user_model.dart';

class EditProfileController extends GetxController {
  // ── រូបភាព (Image) ──────────────────────────────────────────────────
  final ImagePicker _picker = ImagePicker();
  final Rx<XFile?> pickedFile = Rx<XFile?>(null);

  // ── ឧបករណ៍គ្រប់គ្រងអត្ថបទ (Text Controllers) ─────────────────────────
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final currentPositionController = TextEditingController();
  final phoneNumberController = TextEditingController();
  final emailController = TextEditingController();
  final streetController = TextEditingController();
  final houseController = TextEditingController();

  // ── អថេរសង្កេត (Observables) ────────────────────────────────────────
  final RxString nationality = ''.obs;
  final RxString gender = ''.obs;
  final RxString maritalStatus = ''.obs;
  final RxnString province = RxnString();
  final RxnString district = RxnString();
  final RxnString commune = RxnString();
  final RxnString village = RxnString();
  final Rx<DateTime?> dateOfBirth = Rx<DateTime?>(null);

  // អថេរសម្រាប់ឆែកមើលថាតើទិន្នន័យបំពេញគ្រប់ឬនៅ
  final RxBool isFormValid = false.obs;

  @override
  void onInit() {
    super.onInit();

    // បន្ថែម Listener ដើម្បីឆែក Validation ភ្លាមៗពេល User វាយអក្សរ
    firstNameController.addListener(_validateForm);
    lastNameController.addListener(_validateForm);
    phoneNumberController.addListener(_validateForm);

    // ហៅអនុគមន៍ទាញយកទិន្នន័យដោយស្វ័យប្រវត្តិពី AuthController
    _loadUserData();
  }

  // ── ទាញទិន្នន័យពី AuthController ──────────────────────────────
  void _loadUserData() {
    final authCtrl = Get.find<AuthController>();
    final profile = authCtrl.profileData.value;

    if (profile != null) {
      firstNameController.text = profile.firstName;
      lastNameController.text = profile.lastName;
      emailController.text = profile.email ?? '';
      phoneNumberController.text = profile.phone ?? '';
      currentPositionController.text = profile.position ?? '';

      nationality.value = profile.nationality ?? '';
      gender.value = profile.gender ?? '';
      maritalStatus.value = profile.maritalStatus ?? '';
      province.value = profile.cityProvince;
      district.value = profile.districtKhan;
      commune.value = profile.communeSangkat;
      village.value = profile.village;
      streetController.text = profile.street ?? '';
      houseController.text = profile.houseNo ?? '';

      if (profile.dob != null) {
        dateOfBirth.value = DateTime.tryParse(profile.dob!);
      }

      _validateForm();
    }
  }

  // ── បញ្ជីទីតាំង (Location Lists) ─────────────────────────────────
  List<String> get provinces => cambodiaData.keys.toList()..sort();

  List<String> get districts {
    if (province.value == null) return [];
    return cambodiaData[province.value]?.keys.toList() ?? [];
  }

  List<String> get communes {
    if (province.value == null || district.value == null) return [];
    return cambodiaData[province.value]?[district.value]?.keys.toList() ?? [];
  }

  List<String> get villages {
    if (province.value == null ||
        district.value == null ||
        commune.value == null) {
      return [];
    }
    return cambodiaData[province.value]?[district.value]?[commune.value] ?? [];
  }

  // ── ការផ្ទៀងផ្ទាត់ (Validation) ──────────────────────────────────
  void _validateForm() {
    isFormValid.value =
        firstNameController.text.trim().isNotEmpty &&
        lastNameController.text.trim().isNotEmpty &&
        phoneNumberController.text.trim().isNotEmpty &&
        dateOfBirth.value != null &&
        nationality.value.isNotEmpty &&
        province.value != null &&
        district.value != null &&
        commune.value != null &&
        gender.value.isNotEmpty &&
        maritalStatus.value.isNotEmpty;
  }

  String get formattedDob {
    if (dateOfBirth.value == null) return 'DD/MM/YYYY';
    final d = dateOfBirth.value!;
    return '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';
  }

  // ── រើសរូបភាព (Image Picking) ──────────────────────────────────
  Future<void> pickImage() async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 50,
    );
    if (image != null) pickedFile.value = image;
  }

  // ── ការប្តូរទីតាំង (Location Changes) ────────────────────────────
  void onProvinceChanged(String? val) {
    province.value = val;
    district.value = null;
    commune.value = null;
    village.value = null;
    _validateForm();
  }

  void onDistrictChanged(String? val) {
    district.value = val;
    commune.value = null;
    village.value = null;
    _validateForm();
  }

  void onCommuneChanged(String? val) {
    commune.value = val;
    village.value = null;
    _validateForm();
  }

  // ── រក្សាទុកទិន្នន័យ (Save Data to DB) ──────────────────────────
  Future<void> saveProfile() async {
    final authCtrl = Get.find<AuthController>();
    final currentUserId = authCtrl.authData.value?.id;

    if (currentUserId == null) return;

    authCtrl.isLoading.value = true; // បង្ហាញ Loading Spinner
    try {
      final updatedProfile = UserProfileModel(
        userId: currentUserId,
        firstName: firstNameController.text.trim(),
        lastName: lastNameController.text.trim(),
        email: emailController.text.trim(),
        phone: phoneNumberController.text.trim(),
        position: currentPositionController.text.trim(),
        dob: dateOfBirth.value?.toIso8601String(),
        gender: gender.value,
        maritalStatus: maritalStatus.value,
        nationality: nationality.value,
        cityProvince: province.value,
        districtKhan: district.value,
        communeSangkat: commune.value,
        village: village.value,
        street: streetController.text.trim(),
        houseNo: houseController.text.trim(),
        photoUrl:
            pickedFile.value?.path ?? authCtrl.profileData.value?.photoUrl,
      );

      await DbHelper.instance.updateProfile(
        updatedProfile.toMap(),
      ); // Save ទៅ Sqflite
      authCtrl.profileData.value = updatedProfile; // Update Global State

      Get.back();
      Get.snackbar(
        "ជោគជ័យ",
        "ព័ត៌មានត្រូវបានរក្សាទុក",
        backgroundColor: Colors.blue,
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      authCtrl.isLoading.value = false; // បិទ Loading Spinner
    }
  }

  @override
  void onClose() {
    // បិទ Controllers ទាំងអស់ដើម្បីការពារ Memory Leak
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    streetController.dispose();
    houseController.dispose();
    phoneNumberController.dispose();
    currentPositionController.dispose();
    super.onClose();
  }
}
