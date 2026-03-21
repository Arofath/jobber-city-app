import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jobber_city_app/data/application_data/applicationsList.dart';
import 'package:jobber_city_app/data/ds/applications.dart';
// 🌟 បានបើក Import DbHelper មកវិញ
import 'package:jobber_city_app/helper/database_helper.dart';
import 'package:jobber_city_app/models/job_model.dart';

class ApplicationController extends GetxController {
  // ប្រកាស List ជាលក្ខណៈ Reactive (.obs) សម្រាប់បង្ហាញលើ UI
  var appliedJobsList = <Applicationslist>[].obs;

  @override
  void onInit() {
    super.onInit();
    // ពេល Controller ដើរដំបូង ត្រូវទាញ Static Data មកបង្ហាញមុនគេ
    _loadStaticData();
  }

  // អនុគមន៍សម្រាប់ Load ទិន្នន័យចាស់ (Static) មកបង្ហាញ
  void _loadStaticData() {
    // បំប្លែង Map ពី applicationData ទៅជា Object របស់ Model
    var parsedData = applicationData
        .map((e) => Applicationslist.fromMap(e))
        .toList();
    appliedJobsList.assignAll(parsedData);
  }

  // ១. ឆែកមើលថាបានដាក់ពាក្យឬនៅ (ការពារកុំឱ្យដាក់ពាក្យជាន់គ្នាលើ Job តែមួយ)
  bool hasApplied(String jobId) {
    return appliedJobsList.any((app) => app.jobId == jobId);
  }

  // ២. អនុគមន៍ដាក់ពាក្យស្នូល (រួមបញ្ចូលទាំង UI និង Database)
  Future<void> applyJob(
    JobModel job,
    String cvPath,
    String currentUserId,
  ) async {
    String formattedSalary =
        "\$${job.salaryMin.toInt()} - \$${job.salaryMax.toInt()} /month";

    // =========================================================
    // គោលដៅទី ១៖ Apply Static Data (សម្រាប់បង្ហាញលើ UI ភ្លាមៗ)
    // =========================================================
    Map<String, dynamic> localStaticData = {
      "jobId": job.id.toString(),
      "title": job.jobTitle,
      "company": job.companyName,
      "location": job.location,
      "salary": formattedSalary,
      "jobType": job.timeType.toLowerCase(),
      "workStyle": job.workMode,
      "status": "Pending",
      "logo": job.logoUrl,
      // រក្សាទុកកូដសមាជិករបស់អ្នកនៅដដែល
      "statusColor": const Color(0xff6799fd),
      "bgColor": const Color(0xffb4ccfe),
      "width": 40.0,
      "height": 40.0,
    };

    final newApplication = Applicationslist.fromMap(localStaticData);

    // 🌟 បញ្ចូលការងារថ្មីទៅខាងលើគេបង្អស់ (Index 0)
    appliedJobsList.insert(0, newApplication);

    // =========================================================
    // គោលដៅទី ២៖ Apply Dynamic Data (បញ្ជូនទៅ Database ឱ្យ Company)
    // =========================================================
    try {
      Map<String, dynamic> dbData = {
        'job_id': job.id,
        'seeker_id': currentUserId, // អ្នកសុំការងារ
        'employer_id': job.user_id, // ថៅកែ (យកចេញពី JobModel)
        'status': 'Pending',
        'applied_at': DateTime.now().toIso8601String(),
        'cv_path': cvPath,
      };

      // 🌟 កូដ Database ត្រូវបានបើកដំណើរការ (Uncommented)
      await DbHelper.instance.insertApplication(dbData);

      print("✅ ការដាក់ពាក្យជោគជ័យ៖ បានបង្ហាញលើ UI និងរក្សាទុកក្នុង Database!");
    } catch (e) {
      // 🌟 ដោះស្រាយបញ្ហា (Rollback)
      // បើ Database មានបញ្ហា ត្រូវដកការងារដែលទើបបញ្ចូលនោះចេញពី UI វិញកុំឱ្យ User យល់ច្រឡំ
      print("❌ បរាជ័យក្នុងការរក្សាទុកទៅ Database: $e");
      appliedJobsList.removeWhere((app) => app.jobId == job.id.toString());

      Get.snackbar(
        "Application Failed",
        "មានបញ្ហាក្នុងការភ្ជាប់ទិន្នន័យ។ សូមសាកល្បងម្តងទៀត។",
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
    }
  }
}
