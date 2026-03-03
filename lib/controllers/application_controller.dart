import 'package:get/get.dart';
import 'package:jobber_city_app/data/application_data/applicationsList.dart'; // import static data ចាស់
import 'package:jobber_city_app/data/ds/applications.dart';
import 'package:jobber_city_app/models/job_model.dart';

class ApplicationController extends GetxController {
  // បង្កើត Reactive List សម្រាប់ផ្ទុកទិន្នន័យ
  var appliedJobsList = <Applicationslist>[].obs;

  @override
  void onInit() {
    super.onInit();
    // (ជម្រើស) បើចង់បង្ហាញទិន្នន័យ Static ចាស់សិន អាច Load វានៅទីនេះ
    appliedJobsList.assignAll(
      applicationData.map((e) => Applicationslist.fromMap(e)).toList(),
    );
  }

  // Method សម្រាប់បន្ថែមការងារថ្មីពេលចុច Apply
  void applyJob(JobModel job) {
    // បម្លែង JobModel ទៅជា Applicationslist
    // ចំណាំ៖ សូមកែតម្រូវ Key ខាងក្រោមឲ្យត្រូវទៅនឹង Map Structure នៃ Applicationslist.fromMap របស់អ្នក
    final newApplication = Applicationslist.fromMap({
      'title': job.jobTitle,
      'company': job.companyName,
      'logo': job.logoUrl,
      'status': 'Under Review', // កំណត់ Status ដំបូងពេលដាក់ពាក្យរួច
      // បន្ថែម fields ផ្សេងៗទៀតដែលទម្រង់ម៉ូដែលចាស់ទាមទារ...
    });

    // បន្ថែមទៅខាងដើមគេនៃ List (ដើម្បីឲ្យវាលោតមកលើគេ)
    appliedJobsList.insert(0, newApplication);
  }
}
