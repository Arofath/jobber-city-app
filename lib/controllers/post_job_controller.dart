// lib/controllers/job_controller.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../constants/pref_keys.dart';
import '../helper/database_helper.dart';
import '../models/job_model.dart';

class PostJobController extends GetxController {
  var isLoading = false.obs;

  // បង្កើត List សម្រាប់ផ្ទុកទិន្នន័យការងារ ដើម្បីងាយស្រួលទាញទៅបង្ហាញលើ UI
  var myPostedJobs = <JobModel>[].obs; // សម្រាប់ Employer មើលការងារខ្លួនឯង
  var allJobs = <JobModel>[].obs; // សម្រាប់ អ្នកស្វែងរកការងារមើលទូទៅ

  final DbHelper _dbHelper = DbHelper.instance;

  // មុខងារសម្រាប់រក្សាទុកការងារថ្មី (Post Job)
  // ប្តូរពី Future<void> ទៅជា Future<bool>
  Future<bool> postJob(JobModel newJob) async {
    isLoading.value = true; // ចាប់ផ្តើម Loading (ឃាត់កុំឱ្យចុចប៊ូតុងបានទៀត)
    try {
      final prefs = await SharedPreferences.getInstance();
      String? currentUid = prefs.getString(PrefKeys.sessionId);

      if (currentUid == null) return false;

      // បញ្ជូនទិន្នន័យទៅកាន់ SQLite
      await _dbHelper.insertJob(newJob.toMap(), currentUid);

      // Refresh List ការងារថ្មីៗ
      await fetchMyPostedJobs(currentUid);

      return true; // ជោគជ័យ
    } catch (e) {
      debugPrint("Post Job Error: $e");
      return false; // បរាជ័យ
    } finally {
      isLoading.value = false; // បិទ Loading វិញ
    }
  }

  // មុខងារសម្រាប់ទាញយកការងារដែល Employer នេះបាន Post
  Future<void> fetchMyPostedJobs(String uid) async {
    isLoading.value = true;
    try {
      final List<Map<String, dynamic>> jobData = await _dbHelper
          .getJobsByEmployer(uid);

      // បម្លែង Map ពី SQLite មកជា List នៃ JobModel វិញ
      myPostedJobs.value = jobData
          .map((data) => JobModel.fromMap(data))
          .toList();
    } catch (e) {
      debugPrint("Fetch Jobs Error: $e");
    } finally {
      isLoading.value = false;
    }
  }

  // មុខងារសម្រាប់កែប្រែការងារ (Update)
  Future<bool> updateJob(JobModel updatedJob) async {
    isLoading.value = true;
    try {
      final prefs = await SharedPreferences.getInstance();
      String? currentUid = prefs.getString(PrefKeys.sessionId);

      if (currentUid == null) return false;

      // ហៅទៅកាន់ _dbHelper ដើម្បី Update តាម id
      await _dbHelper.updateJob(updatedJob.id, updatedJob.toMap());

      // ទាញទិន្នន័យថ្មីមកបង្ហាញវិញ
      await fetchMyPostedJobs(currentUid);

      return true;
    } catch (e) {
      debugPrint("Update Job Error: $e");
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  // មុខងារសម្រាប់លុបការងារ (Delete)
  Future<void> deleteJob(int jobId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      String? currentUid = prefs.getString(PrefKeys.sessionId);

      if (currentUid == null) return;

      await _dbHelper.deleteJob(jobId);
      await fetchMyPostedJobs(currentUid); // ទាញទិន្នន័យថ្មីក្រោយពេលលុប

      // បិទផ្ទាំង Detail បន្ទាប់ពីលុប
      Get.back();

      Get.snackbar(
        "Deleted",
        "Job post has been deleted.",
        backgroundColor: Colors.orange,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      debugPrint("Delete Job Error: $e");
    }
  }
}
