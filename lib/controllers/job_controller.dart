import 'package:get/get.dart';
import 'package:jobber_city_app/data/ds/job.dart';
import 'package:jobber_city_app/models/job_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class JobController extends GetxController {
  var allJobs = <JobModel>[].obs;
  var filteredJobs = <JobModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchAndFilterJobs();
  }

  Future<void> fetchAndFilterJobs() async {
    // ១. បំប្លែង mockup data (jobList) ទៅជា Objects
    allJobs.value = jobList.map((e) => JobModel.fromMap(e)).toList();

    // ២. ទាញយក Preference ពី SharedPreferences
    final prefs = await SharedPreferences.getInstance();
    List<String> favExpertise =
        prefs.getStringList('selected_expertise_list') ?? [];

    // ៣. ធ្វើការ Filter: បង្ហាញតែការងារណាដែលស្ថិតក្នុង Category ដែល User បានរើស
    if (favExpertise.isEmpty) {
      filteredJobs.assignAll(allJobs); // បង្ហាញទាំងអស់បើមិនទាន់រើស
    } else {
      filteredJobs.value = allJobs.where((job) {
        // ប្រៀបធៀប category ក្នុងការងារ ជាមួយបញ្ជីដែល User រើស
        return favExpertise.contains(job.category);
      }).toList();
    }
  }
}
