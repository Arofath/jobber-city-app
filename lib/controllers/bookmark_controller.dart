import 'package:get/get.dart';
import 'package:jobber_city_app/controllers/home_filter_controller.dart'; // 🌟 កុំភ្លេច Import
import 'package:jobber_city_app/models/job_model.dart'; // 🌟 កុំភ្លេច Import
import 'package:shared_preferences/shared_preferences.dart';

class BookmarkController extends GetxController {
  // បង្កើត Set សម្រាប់ទុក ID (Observable)
  var savedJobIds = <String>{}.obs;
  static const String _key = 'saved_jobs';
  var searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _loadBookmarks();
  }

  // ទាញយកទិន្នន័យពី SharedPreferences
  Future<void> _loadBookmarks() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? savedList = prefs.getStringList(_key);
    if (savedList != null) {
      savedJobIds.addAll(savedList);
    }
  }

  // មុខងារ Toggle Save/Unsave
  Future<void> toggleBookmark(String jobId) async {
    if (savedJobIds.contains(jobId)) {
      savedJobIds.remove(jobId);
    } else {
      savedJobIds.add(jobId);
    }

    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_key, savedJobIds.toList());
  }

  // ឆែកមើលស្ថានភាពបច្ចុប្បន្ន
  bool isSaved(String jobId) => savedJobIds.contains(jobId);

  // 🌟 កែប្រែប្រភេទ Return ទៅជា List<JobModel>
  List<JobModel> get filteredSavedJobs {
    // 🌟 ១. ត្រូវប្រាកដថា HomeFilterController មានដំណើរការ
    if (!Get.isRegistered<HomeFilterController>()) return [];

    // 🌟 ២. ទាញយកបញ្ជីការងារទាំងអស់ (Static + Dynamic)
    final allJobs = Get.find<HomeFilterController>().allJobs;

    // 🌟 ៣. ចម្រាញ់យកតែការងារដែលបាន Save ទុក
    var saved = allJobs
        .where((job) => savedJobIds.contains(job.id.toString()))
        .toList();

    // 🌟 ៤. បើមានពាក្យស្វែងរក ត្រូវចម្រាញ់បន្តទៀត
    if (searchQuery.value.isEmpty) return saved;

    return saved.where((job) {
      final title = job.jobTitle.toLowerCase();
      // ប្រើ companyName របស់ JobModel ផ្ទាល់
      final company = job.companyName.toLowerCase();
      final query = searchQuery.value.toLowerCase();

      return title.contains(query) || company.contains(query);
    }).toList();
  }
}
