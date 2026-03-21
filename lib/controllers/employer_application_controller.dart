import 'dart:ui';

import 'package:get/get.dart';
import 'package:jobber_city_app/helper/database_helper.dart';

class EmployerApplicationController extends GetxController {
  final DbHelper _dbHelper = DbHelper.instance;

  // ផ្ទុកបញ្ជីអ្នកដាក់ពាក្យទាំងអស់ (មានទិន្នន័យ Profile និង JobTitle មកស្រាប់)
  var applicantList = <Map<String, dynamic>>[].obs;
  var isLoading = false.obs;

  // ១. ទាញយកបញ្ជីអ្នកដាក់ពាក្យ (ហៅអនុគមន៍ដែលអ្នកបានសរសេរលើកមុន)
  Future<void> fetchApplicants(String employerId) async {
    isLoading.value = true;
    try {
      final data = await _dbHelper.getApplicationsForEmployer(employerId);
      applicantList.assignAll(data);
    } catch (e) {
      Get.snackbar("Error", "មិនអាចទាញយកទិន្នន័យបានទេ: $e");
    } finally {
      isLoading.value = false;
    }
  }

  // ២. មុខងារសម្រាប់ចុច Accept ឬ Reject
  Future<void> updateStatus(int applicationId, String newStatus) async {
    try {
      // Update ចូលទៅកាន់ Database
      await _dbHelper.updateApplicationStatus(applicationId, newStatus);

      // Update លើ UI ភ្លាមៗ (Optimistic Update)
      int index = applicantList.indexWhere((app) => app['id'] == applicationId);
      if (index != -1) {
        var updatedApp = Map<String, dynamic>.from(applicantList[index]);
        updatedApp['status'] = newStatus;
        applicantList[index] = updatedApp; // ជំនួសទិន្នន័យចាស់ជាមួយ Status ថ្មី
      }

      Get.snackbar(
        "ជោគជ័យ",
        "អ្នកបាន $newStatus បេក្ខជននេះរួចរាល់។",
        backgroundColor: newStatus == 'Accepted'
            ? const Color(0xff50d09b)
            : const Color(0xfff76b6e),
        colorText: const Color(0xFFFFFFFF),
      );
    } catch (e) {
      Get.snackbar("បរាជ័យ", "មានបញ្ហាពេលផ្លាស់ប្តូរ Status: $e");
    }
  }
}
