import 'package:get/get.dart';
import 'package:jobber_city_app/data/job_data/job_list.dart';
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

  List<Map<String, dynamic>> get filteredSavedJobs {
    // ១. ចម្រាញ់យកតែការងារដែលបាន Save ទុក
    var saved = jobList
        .where((job) => savedJobIds.contains(job['id'].toString()))
        .toList();

    // ២. បើមានពាក្យស្វែងរក ត្រូវចម្រាញ់បន្តទៀត
    if (searchQuery.value.isEmpty) return saved;

    return saved.where((job) {
      final title = job['jobTitle'].toString().toLowerCase();
      final company = job['company'].toString().toLowerCase();
      final query = searchQuery.value.toLowerCase();
      return title.contains(query) || company.contains(query);
    }).toList();
  }
}
