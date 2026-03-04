import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jobber_city_app/data/application_data/applicationsList.dart';
import 'package:jobber_city_app/data/ds/applications.dart'; // កន្លែងផ្ទុក applicationData ចាស់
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

  // អនុគមន៍សម្រាប់បញ្ជូនទិន្នន័យពី DetailScreen
  void applyJob(JobModel job) {
    // រៀបចំទម្រង់ប្រាក់ខែ (ឧទាហរណ៍៖ $10000 - $25000 /month)
    String formattedSalary =
        "\$${job.salaryMin.toInt()} - \$${job.salaryMax.toInt()} /month";

    // បម្លែងទិន្នន័យពី JobModel ទៅជា Map ឲ្យដូចទម្រង់ applicationData
    Map<String, dynamic> newApplicationMap = {
      "title": job.jobTitle,
      "company": job.companyName, // ឬ job.company អាស្រ័យលើ Model របស់អ្នក
      "location": job.location,
      "salary": formattedSalary,
      "jobType": job.timeType.toLowerCase(), // "Full Time" -> "full time"
      "workStyle": job.workMode,
      "status": "Application send", // កំណត់ Status ថ្មីជានិច្ច
      "logo": job.logoUrl, // ឬ job.logo
      "statusColor": const Color(0xff6799fd), // ពណ៌លំនាំដើម
      "bgColor": const Color(0xffb4ccfe), // ពណ៌លំនាំដើម
      "width": 40.0,
      "height": 40.0,
    };

    // បង្កើត Object ថ្មី
    final newApplication = Applicationslist.fromMap(newApplicationMap);

    // បញ្ចូលវាទៅទីតាំងទី 0 (ខាងលើគេបង្អស់)
    appliedJobsList.insert(0, newApplication);
  }
}
