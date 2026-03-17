import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jobber_city_app/helper/database_helper.dart';
import 'package:jobber_city_app/models/job_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/job_data/job_list.dart';

class HomeFilterController extends GetxController {
  var allJobs = <JobModel>[].obs;

  // ប្រើ RxList ដើម្បីឱ្យ UI Update ស្វ័យប្រវត្តិ
  var recommendedJobs = <JobModel>[].obs;
  var isLoading = true.obs;

  String selectedCity = "";
  List<String> userExpertise = [];

  @override
  void onInit() {
    super.onInit();
    allJobs.value = jobList.map((job) => JobModel.fromMap(job)).toList();
    _loadInitialData();
    fetchAllJobs();
  }

  Future<void> fetchAllJobs() async {
    isLoading.value = true;
    try {
      // ក. ទាញ Dynamic Data ពី SQLite
      final List<Map<String, dynamic>> dbJobsMap = await DbHelper.instance
          .getAllJobs();
      final List<JobModel> dynamicJobs = dbJobsMap
          .map((map) => JobModel.fromMap(map))
          .toList();

      // ខ. ទាញ Static Data ពីឯកសារគំរូ
      final List<JobModel> staticJobs = jobList
          .map((job) => JobModel.fromMap(job))
          .toList();

      // គ. Merge បញ្ចូលគ្នា (ដាក់ Dynamic លើគេ ដើម្បីឱ្យឃើញការងារថ្មីមុនគេ)
      allJobs.value = [...dynamicJobs, ...staticJobs];

      // ឃ. ហៅការ Filter ដើម្បីចែកទៅ Recommended
      _applyInitialFilter();
    } catch (e) {
      debugPrint("Error fetching combined jobs: $e");
    } finally {
      isLoading.value = false;
    }
  }

  // ទាញទិន្នន័យ Preference ដំបូង
  Future<void> _loadInitialData() async {
    final prefs = await SharedPreferences.getInstance();
    selectedCity = prefs.getString('selected_city') ?? "";
    userExpertise = prefs.getStringList('selected_expertise_list') ?? [];

    _applyInitialFilter();
    isLoading.value = false;
  }

  // Filter ដំបូង (ពេលបើក App)
  void _applyInitialFilter() {
    final matching = allJobs.where((job) {
      bool matchCity =
          selectedCity.isEmpty ||
          job.location.toLowerCase().contains(selectedCity.toLowerCase());
      bool matchExpertise =
          userExpertise.isEmpty || userExpertise.contains(job.category);
      return matchCity && matchExpertise;
    }).toList();

    recommendedJobs.assignAll(matching);
  }

  void applyCompleteFilter(Map<String, dynamic> results) {
    Set<String> selectedIds = results["selectedIds"] ?? {};

    // ប្រសិនបើ User ចុច "All" គឺយើងមិនបាច់ឆែកលក្ខខណ្ឌ Checkbox ស្មុគស្មាញទេ
    bool isAllSelected = selectedIds.contains("All");

    // ១. ទាញយកជម្រើសទាំងអស់ដែលមានក្នុង Data ដើម្បីងាយស្រួលបំបែកប្រភេទ
    Set<String> allWorkModes = allJobs.map((j) => j.workMode).toSet();
    Set<String> allJobLevels = allJobs.map((j) => j.jobLevel).toSet();
    Set<String> allTimeTypes = allJobs.map((j) => j.timeType).toSet();
    Set<String> allEducations = allJobs.map((j) => j.education).toSet();
    Set<String> allExperiences = allJobs.map((j) => j.experience).toSet();
    Set<String> allCategories = allJobs.map((j) => j.category).toSet();

    // ២. ឆែកមើលថា តើ User មានបាន Check លើប្រភេទណាមួយឬអត់? (Intersection)
    // ឧទាហរណ៍: បើ selectedIds មានពាក្យ "Onsite" នោះ hasWorkModeFilter នឹងទៅជា true
    bool hasWorkModeFilter = selectedIds.intersection(allWorkModes).isNotEmpty;
    bool hasJobLevelFilter = selectedIds.intersection(allJobLevels).isNotEmpty;
    bool hasTimeTypeFilter = selectedIds.intersection(allTimeTypes).isNotEmpty;
    bool hasEducationFilter = selectedIds
        .intersection(allEducations)
        .isNotEmpty;
    bool hasExperienceFilter = selectedIds
        .intersection(allExperiences)
        .isNotEmpty;
    bool hasCategoryFilter = selectedIds.intersection(allCategories).isNotEmpty;

    final filteredList = allJobs.where((job) {
      // ៣. ផ្ទៀងផ្ទាត់ទីតាំង (Location)
      bool matchLoc =
          results["province"] == "Cambodia" ||
          results["province"] == "All Provinces" ||
          job.location.toLowerCase().contains(
            results["province"].toLowerCase(),
          );

      // ៤. ផ្ទៀងផ្ទាត់ប្រាក់ខែ (Salary)
      String salaryLabel = results["salaryLabel"] ?? "All Salaries";
      bool matchSalary = true;

      if (salaryLabel == "\$0 - \$5,000") {
        matchSalary = job.salaryMin <= 5000;
      } else if (salaryLabel == "\$5,000 - \$10,000") {
        matchSalary = job.salaryMin >= 5000 && job.salaryMin <= 10000;
      } else if (salaryLabel == "\$10,000 - \$20,000") {
        matchSalary = job.salaryMin >= 10000 && job.salaryMin <= 20000;
      } else if (salaryLabel == "\$20,000+") {
        matchSalary = job.salaryMin >= 20000;
      }

      // ៥. ផ្ទៀងផ្ទាត់ Checkbox ដាច់ដោយឡែកពីគ្នា (AND Logic)
      // ប្រសិនបើ User មិនបានរើស WorkMode ទេ (!hasWorkModeFilter) នោះវា True ស្វ័យប្រវត្តិ
      // តែបើរើស នោះ job.workMode ត្រូវតែមាននៅក្នុង selectedIds
      bool matchWorkMode =
          !hasWorkModeFilter || selectedIds.contains(job.workMode);
      bool matchJobLevel =
          !hasJobLevelFilter || selectedIds.contains(job.jobLevel);
      bool matchTimeType =
          !hasTimeTypeFilter || selectedIds.contains(job.timeType);
      bool matchEducation =
          !hasEducationFilter || selectedIds.contains(job.education);
      bool matchExperience =
          !hasExperienceFilter || selectedIds.contains(job.experience);
      bool matchCategory =
          !hasCategoryFilter || selectedIds.contains(job.category);

      // ប្រសិនបើ User ជ្រើសរើស "All" គឺយើង Filter តែខេត្តនិងប្រាក់ខែប៉ុណ្ណោះ
      if (isAllSelected || selectedIds.isEmpty) {
        return matchLoc && matchSalary;
      }

      // ៦. លទ្ធផលចុងក្រោយ គឺត្រូវតែត្រូវទាំង Location, Salary ព្រមទាំងគ្រប់ Section ដែលបាន Check
      return matchLoc &&
          matchSalary &&
          matchWorkMode &&
          matchJobLevel &&
          matchTimeType &&
          matchEducation &&
          matchExperience &&
          matchCategory;
    }).toList();

    recommendedJobs.assignAll(filteredList);
  }
}
