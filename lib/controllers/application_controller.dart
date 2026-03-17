import 'package:get/get.dart';
import 'package:jobber_city_app/controllers/auth_controller.dart';
import 'package:jobber_city_app/controllers/cv_controller.dart';
import 'package:jobber_city_app/data/application_data/applicationsList.dart';
import 'package:jobber_city_app/data/ds/applications.dart'; // កន្លែងផ្ទុក applicationData ចាស់
import 'package:jobber_city_app/helper/database_helper.dart';
import 'package:jobber_city_app/models/job_model.dart';

class ApplicationController extends GetxController {
  // ប្រកាស List ជាលក្ខណៈ Reactive (.obs)
  var appliedJobsList = <Applicationslist>[].obs;

  @override
  void onInit() {
    super.onInit();
    // ទាញទិន្នន័យ applicationData ចាស់មកបញ្ចូលក្នុង List ពេលផ្ដើមដំបូង
    appliedJobsList.assignAll(
      applicationData.map((e) => Applicationslist.fromMap(e)).toList(),
    );
  }

  bool hasApplied(String jobId) {
    // ឆែកមើលថាតើក្នុង List មានការងារដែលមាន ID នេះឬទេ
    return appliedJobsList.any((app) => app.jobId.toString() == jobId);
  }

  // អនុគមន៍សម្រាប់បញ្ជូនទិន្នន័យពី DetailScreen
  Future<void> applyJob(JobModel job) async {
    try {
      // ១. ទាញយក ID អ្នកដាក់ពាក្យ (Seeker ID) និង CV ដែលគាត់រើស
      final seekerId = Get.find<AuthController>().authData.value?.id;
      final cvPath = Get.find<CvController>().savedCvPath.value;

      if (seekerId == null) return; // បញ្ឈប់បើអត់មាន Account

      // ២. រៀបចំទិន្នន័យដើម្បី Save ចូល SQLite ក្នុង Table 'applications'
      Map<String, dynamic> dbData = {
        'job_id': job.id,
        'seeker_id': seekerId,
        'employer_id':
            job.user_id, // 🌟 សំខាន់ណាស់! នេះជា ID របស់ថៅកែដែល Post ការងារនេះ
        'status': 'Pending',
        'applied_at': DateTime.now().toIso8601String(),
        'cv_path': cvPath,
      };

      // ៣. បញ្ជូនទៅកាន់ SQLite
      await DbHelper.instance.insertApplication(dbData);

      // ៤. Update UI របស់ Seeker (កូដចាស់របស់អ្នក)
      String formattedSalary =
          "\$${job.salaryMin.toInt()} - \$${job.salaryMax.toInt()} /month";
      Map<String, dynamic> newApplicationMap = {
        "jobId": job.id.toString(),
        "title": job.jobTitle,
        // ... (កូដ Map ផ្សេងទៀតរក្សាដដែល)
      };
      final newApplication = Applicationslist.fromMap(newApplicationMap);
      appliedJobsList.insert(0, newApplication);
    } catch (e) {
      print("Apply Job Error: $e");
    }
  }
}
