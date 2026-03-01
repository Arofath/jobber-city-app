// lib/controllers/edit_profile_controller.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:jobber_city_app/controllers/auth_controller.dart';
import 'package:jobber_city_app/data/cambodia_location_data.dart';
import 'package:jobber_city_app/helper/database_helper.dart';
import 'package:jobber_city_app/models/user_model.dart';

class EditProfileController extends GetxController {
  // ── Image ──────────────────────────────────────────────────
  final ImagePicker _picker = ImagePicker();
  final Rx<XFile?> pickedFile = Rx<XFile?>(null);

  // ── Text Controllers ───────────────────────────────────────
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final currentPositionController = TextEditingController();
  final phoneNumberController = TextEditingController();
  final emailController = TextEditingController();
  final streetController = TextEditingController();
  final houseController = TextEditingController();

  // ── Observables ────────────────────────────────────────────
  final RxString nationality = ''.obs;
  final RxString gender = ''.obs;
  final RxString maritalStatus = ''.obs;
  final RxnString province = RxnString();
  final RxnString district = RxnString();
  final RxnString commune = RxnString();
  final RxnString village = RxnString();
  final Rx<DateTime?> dateOfBirth = Rx<DateTime?>(null);

  // ── Derived location lists ─────────────────────────────────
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

  // ── Validation ─────────────────────────────────────────────
  RxBool get isValid =>
      (firstNameController.text.trim().isNotEmpty &&
              lastNameController.text.trim().isNotEmpty &&
              dateOfBirth.value != null &&
              nationality.value.isNotEmpty &&
              province.value != null &&
              district.value != null &&
              commune.value != null &&
              gender.value.isNotEmpty &&
              maritalStatus.value.isNotEmpty)
          .obs;

  String get formattedDob {
    if (dateOfBirth.value == null) return '';
    final d = dateOfBirth.value!;
    return '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';
  }

  // ── Init from route args ───────────────────────────────────
  void loadArgs(Map<String, dynamic>? args) {
    if (args == null) return;
    firstNameController.text = args['firstName'] ?? '';
    lastNameController.text = args['lastName'] ?? '';
    emailController.text = args['email'] ?? '';
    phoneNumberController.text = args['phone'] ?? '';
    currentPositionController.text = args['position'] ?? '';
    nationality.value = args['nationality'] ?? '';
    gender.value = args['gender'] ?? '';
    maritalStatus.value = args['maritalStatus'] ?? '';
    province.value = args['province'];
    district.value = args['district'];
    commune.value = args['commune'];
    village.value = args['village'];
    streetController.text = args['street'] ?? '';
    houseController.text = args['house'] ?? '';
    if (args['avatarPath'] != null) {
      pickedFile.value = XFile(args['avatarPath']);
    }
    if (args['dob'] != null) {
      dateOfBirth.value = args['dob'] as DateTime;
    }
  }

  // ── Image picking ──────────────────────────────────────────
  Future<void> pickImage() async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 50,
    );
    if (image != null) pickedFile.value = image;
  }

  // ── Location cascade resets ────────────────────────────────
  void onProvinceChanged(String? val) {
    province.value = val;
    district.value = null;
    commune.value = null;
    village.value = null;
  }

  void onDistrictChanged(String? val) {
    district.value = val;
    commune.value = null;
    village.value = null;
  }

  void onCommuneChanged(String? val) {
    commune.value = val;
    village.value = null;
  }

  // ── Save & return ──────────────────────────────────────────
  Map<String, dynamic> buildResult() => {
    'firstName': firstNameController.text,
    'lastName': lastNameController.text,
    'email': emailController.text,
    'phone': phoneNumberController.text,
    'position': currentPositionController.text,
    'nationality': nationality.value,
    'gender': gender.value,
    'maritalStatus': maritalStatus.value,
    'dob': dateOfBirth.value,
    'province': province.value,
    'district': district.value,
    'commune': commune.value,
    'village': village.value,
    'street': streetController.text,
    'house': houseController.text,
    'avatarPath': pickedFile.value?.path,
  };

  @override
  void onClose() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    streetController.dispose();
    houseController.dispose();
    phoneNumberController.dispose();
    currentPositionController.dispose();
    super.onClose();
  }

  // ── Save Data to Database ──────────────────────────────────
  Future<void> saveProfile() async {
    // ១. ទាញយក AuthController ដើម្បីយក User ID បច្ចុប្បន្ន
    final authCtrl = Get.find<AuthController>();
    final currentUserId = authCtrl.authData.value?.id;

    if (currentUserId == null) {
      Get.snackbar("Error", "រកមិនឃើញគណនីរបស់អ្នកទេ សូម Login ម្តងទៀត!");
      return;
    }

    try {
      // បង្ហាញ Loading (បើអ្នកមានអថេរ isLoading ក្នុងនេះ អាចប្រើបាន)

      // ២. ចាប់យកទិន្នន័យពី Controller ទាំងអស់មកបញ្ចូលក្នុង Model
      // ចំណាំ៖ ដោយសារអ្នកបានបន្ថែម phoneNumber និង position ទៅកាន់ Model រួចហើយ
      final updatedProfile = UserProfileModel(
        userId: currentUserId,
        firstName: firstNameController.text.trim(),
        lastName: lastNameController.text.trim(),
        email: emailController.text.trim(),
        phone: phoneNumberController.text.trim(), // លេខទូរស័ព្ទថ្មី
        // currentPosition: currentPositionController.text.trim(), // បើអ្នកដាក់ឈ្មោះអថេរនេះក្នុង Model
        dob: dateOfBirth.value
            ?.toIso8601String(), // បំប្លែង DateTime ទៅជា String សម្រាប់ Database
        gender: gender.value,
        maritalStatus: maritalStatus.value,
        nationality: nationality.value,
        cityProvince: province.value,
        districtKhan: district.value,
        communeSangkat: commune.value,
        village: village.value,
        street: streetController.text.trim(),
        houseNo: houseController.text.trim(),
        // បើមានរូបភាពថ្មី យករូបភាពថ្មី បើគ្មាន យករូបចាស់ពី authCtrl
        photoUrl:
            pickedFile.value?.path ?? authCtrl.profileData.value?.photoUrl,
      );

      // ៣. បញ្ជូនទិន្នន័យទៅកាន់ Database (Sqflite)
      await DbHelper.instance.updateProfile(updatedProfile.toMap());

      // ៤. Update Global State ក្នុង AuthController ដើម្បីឱ្យ UI ផ្សេងៗប្តូរតាមភ្លាមៗ
      authCtrl.profileData.value = updatedProfile;

      // ៥. បិទអេក្រង់ Edit Profile ហើយបង្ហាញសារជោគជ័យ
      Get.back();
      Get.snackbar(
        "Success",
        "ព័ត៌មានរបស់អ្នកត្រូវបានកែប្រែដោយជោគជ័យ!",
        backgroundColor: const Color(0xFF246AFD),
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar("Error", "មានបញ្ហាក្នុងការរក្សាទុកទិន្នន័យ៖ $e");
    }
  }
}
