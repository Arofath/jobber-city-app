import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jobber_city_app/data/job_data/job_list.dart';
import 'package:shared_preferences/shared_preferences.dart'; // ផ្លូវទៅកាន់ data របស់អ្នក

class FilterController extends GetxController {
  var selectedIds = <String>{}.obs;
  var selectedWorkMode = "Onsite".obs;

  // បន្ថែមសម្រាប់ Salary និង Location
  var currentRangeValues = const RangeValues(5000, 25000).obs;
  var salaryPeriod = "per month".obs;
  var currentLocation = "Cambodia".obs;

  @override
  void onInit() async {
    super.onInit();
    await _loadSavedCity();
  }

  // ទាញយក Options ដោយស្វ័យប្រវត្តិពី Data
  List<String> get dynamicJobLevels =>
      jobList.map((j) => j['jobLevel'].toString()).toSet().toList()..sort();

  List<String> get dynamicEmploymentTypes =>
      jobList.map((j) => j['timeType'].toString()).toSet().toList()..sort();

  List<String> get dynamicJobExperiences =>
      jobList.map((j) => j['experience'].toString()).toSet().toList()..sort();

  List<String> get dynamicEducations =>
      jobList.map((j) => j['education'].toString()).toSet().toList()..sort();

  List<String> get dynamicJobFunctions =>
      jobList.map((j) => j['category'].toString()).toSet().toList()..sort();

  void toggleSelection(String id) {
    if (selectedIds.contains(id)) {
      selectedIds.remove(id);
    } else {
      selectedIds.add(id);
    }
  }

  Future<void> _loadSavedCity() async {
    final prefs = await SharedPreferences.getInstance();
    // ចាប់យកខេត្តដែលបាន Setup (Key 'selected_city')
    String? savedCity = prefs.getString('selected_city');
    if (savedCity != null) {
      currentLocation.value = savedCity; // Update ទៅឱ្យ Controller
    }
  }

  void resetFilters() {
    selectedIds.clear();
    currentRangeValues.value = const RangeValues(5000, 25000);
    selectedWorkMode.value = "Onsite";
  }
}
