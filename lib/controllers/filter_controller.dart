import 'package:get/get.dart';
import 'package:jobber_city_app/data/job_data/job_list.dart';
import 'package:shared_preferences/shared_preferences.dart'; // ផ្លូវទៅកាន់ data របស់អ្នក

class FilterController extends GetxController {
  var selectedIds = <String>{}.obs;

  // មិនចាំបាច់មាន selectedWorkMode ទេ ព្រោះវាចូលក្នុង selectedIds ហើយ
  // var selectedWorkMode = "Onsite".obs;

  // បន្ថែមសម្រាប់ Salary និង Location
  var salaryPeriod = "per month".obs;
  var currentLocation = "Cambodia".obs;

  var selectedSalaryOption = "All Salaries".obs;

  // បញ្ជីចន្លោះប្រាក់ខែ
  final List<Map<String, dynamic>> salaryOptions = [
    {"label": "All Salaries", "min": 0, "max": 100000},
    {"label": "\$0 - \$5,000", "min": 0, "max": 5000},
    {"label": "\$5,000 - \$10,000", "min": 5000, "max": 10000},
    {"label": "\$10,000 - \$20,000", "min": 10000, "max": 20000},
    {"label": "\$20,000+", "min": 20000, "max": 100000},
  ];

  @override
  void onInit() async {
    super.onInit();
    await _loadSavedCity();
  }

  // ទាញយក Options ដោយស្វ័យប្រវត្តិពី Data
  List<String> get dynamicJobLevels => [
    "All",
    ...jobList.map((j) => j['jobLevel'].toString()).toSet().toList()..sort(),
  ];
  List<String> get dynamicEmploymentTypes => [
    "All",
    ...jobList.map((j) => j['timeType'].toString()).toSet().toList()..sort(),
  ];
  List<String> get dynamicJobExperiences => [
    "All",
    ...jobList.map((j) => j['experience'].toString()).toSet().toList()..sort(),
  ];
  List<String> get dynamicEducations => [
    "All",
    ...jobList.map((j) => j['education'].toString()).toSet().toList()..sort(),
  ];
  List<String> get dynamicJobFunctions => [
    "All",
    ...jobList.map((j) => j['category'].toString()).toSet().toList()..sort(),
  ];

  void toggleSelection(String id) {
    if (id == "All") {
      selectedIds.clear();
      selectedIds.add("All");
    } else {
      selectedIds.remove("All");
      if (selectedIds.contains(id)) {
        selectedIds.remove(id);
      } else {
        selectedIds.add(id);
      }
    }
  }

  Future<void> _loadSavedCity() async {
    final prefs = await SharedPreferences.getInstance();
    String? savedCity = prefs.getString('selected_city');
    if (savedCity != null) {
      currentLocation.value = savedCity;
    }
  }

  // អនុគមន៍ Reset ដែលបានកែសម្រួលរួច
  void resetFilters() async {
    selectedIds.clear();
    selectedSalaryOption.value = "All Salaries";
    salaryPeriod.value = "per month";
    await _loadSavedCity(); // ទាញយកទីតាំងដើមមកវិញ
  }
}
