import 'package:get/get.dart';
import 'package:jobber_city_app/data/job_data/job_list.dart'; // ឆែកមើលផ្លូវ file នេះឱ្យត្រូវ
import 'package:jobber_city_app/models/job_model.dart';

class CategoryController extends GetxController {
  var categories = <String>[].obs;
  var selectedExpertise = <String>[].obs; // បញ្ជីជំនាញដែលរើស

  @override
  void onInit() {
    super.onInit();
    extractCategories();
  }

  void extractCategories() {
    final List<JobModel> allJobModels = jobList
        .map((job) => JobModel.fromMap(job))
        .toList();
    final distinctCategories = allJobModels
        .map((job) => job.category)
        .toSet()
        .where((cat) => cat != "General" && cat.isNotEmpty)
        .toList();

    distinctCategories.sort();
    categories.assignAll(distinctCategories);
  }

  void toggleExpertise(String category) {
    if (selectedExpertise.contains(category)) {
      selectedExpertise.remove(category);
    } else {
      if (selectedExpertise.length < 5) {
        selectedExpertise.add(category);
      } else {
        Get.snackbar("Limit", "You can select up to 5 categories");
      }
    }
  }
}
