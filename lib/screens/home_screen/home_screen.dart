import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jobber_city_app/controllers/auth_controller.dart';
import 'package:jobber_city_app/controllers/bookmark_controller.dart';
import 'package:jobber_city_app/data/job_data/job_list.dart';
import 'package:jobber_city_app/models/job_model.dart';
import 'package:jobber_city_app/routes/app_routes.dart';
import 'package:jobber_city_app/screens/home_screen/widget/job_card_widget.dart';
import 'package:jobber_city_app/utils/greeting_util.dart';
import 'package:jobber_city_app/utils/theme/app_colors.dart';
import 'package:jobber_city_app/utils/theme/asset_icon.dart';
import 'package:jobber_city_app/utils/theme/asset_image.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _authController = Get.find<AuthController>();
  final BookmarkController bookmarkController = Get.put(BookmarkController());
  late List<JobModel> allJobs;
  var recommendedJobs = <JobModel>[].obs;

  String selectedCategory = "All";

  List<String> userExpertise = [];
  String selectedCity = "";

  @override
  void initState() {
    super.initState();
    allJobs = jobList.map((job) => JobModel.fromMap(job)).toList();
    // ហៅការទាញ Preferences ជាមុន
    _loadUserPreferences();
  }

  List<JobModel> get matchingJobs {
    return allJobs.where((job) {
      // ត្រូវប្រើ .contains() និង .toLowerCase() ដើម្បីឱ្យការធៀបទីតាំងកាន់តែសុក្រឹត
      bool matchCity =
          selectedCity.isEmpty ||
          job.location.toLowerCase().contains(selectedCity.toLowerCase());

      bool matchExpertise =
          userExpertise.isEmpty || userExpertise.contains(job.category);

      return matchCity && matchExpertise;
    }).toList();
  }

  Future<void> _loadUserPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    // កុំប្រើ setState ត្រង់នេះដើម្បីឱ្យកូដដើរលឿន
    userExpertise = prefs.getStringList('selected_expertise_list') ?? [];
    selectedCity = prefs.getString('selected_city') ?? "";

    // បន្ទាប់ពីបាន City និង Expertise ហើយ ទើបយើង Update recommendedJobs
    recommendedJobs.assignAll(matchingJobs); // ប្រើ assignAll សម្រាប់ RxList
  }

  // Logic សម្រាប់ច្រោះយកតែការងារណាដែលត្រូវនឹង Category
  List<JobModel> get filteredJobs {
    if (selectedCategory == "All") {
      return allJobs;
    }
    return allJobs.where((job) => job.category == selectedCategory).toList();
  }

  // បង្កើត List នៃឈ្មោះ Category សម្រាប់បង្ហាញលើប៊ូតុង (Unique Categories)
  List<String> get categories {
    final distinctCategories = allJobs.map((j) => j.category).toSet().toList();
    return ["All", ...distinctCategories];
  }

  // នៅក្នុង _HomeScreenState
  void _applyCompleteFilter(Map<String, dynamic> results) {
    final filteredList = allJobs.where((job) {
      // ១. Filter ទីតាំង (Province)
      bool matchLoc =
          results["province"] == "Cambodia" ||
          results["province"] == "All Provinces" ||
          job.location.contains(results["province"]);

      // ២. Filter ប្រាក់ខែ
      double minFilter = results["salaryRange"].start * 1000;
      double maxFilter = results["salaryRange"].end * 1000;
      bool matchSalary =
          job.salaryMin >= minFilter && job.salaryMin <= maxFilter;

      // ៣. Filter ជម្រើសផ្សេងៗ (Job Level, Category, ...)
      Set<String> selectedIds = results["selectedIds"];
      bool matchOther =
          selectedIds.isEmpty ||
          selectedIds.contains(job.jobLevel) ||
          selectedIds.contains(job.jobType) ||
          selectedIds.contains(job.category);

      // ៤. Filter Work Mode
      bool matchWorkMode = results["workMode"] == job.workMode;

      return matchLoc && matchSalary && matchWorkMode && matchOther;
    }).toList();

    // Update តម្លៃទៅឱ្យ RxList ភ្លាមៗ
    recommendedJobs.assignAll(filteredList);
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(65),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(left: 16, right: 16, top: 8),
            child: Obx(() {
              final profile = _authController.profileData.value;
              if (profile == null) {
                return const Center(child: CircularProgressIndicator());
              }
              return _buildAppBar(profile.name);
            }),
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          //padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              children: [
                SizedBox(height: 20),
                _buildSearchField(),
                SizedBox(height: 20),
                _buildCardPoster(context),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Recommendation',
                      style: GoogleFonts.roboto(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'See All',
                      style: GoogleFonts.roboto(
                        fontSize: 14,
                        color: AppColors.primaryColor,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                _buildRecommendation(height, width),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Recent Jobs',
                      style: GoogleFonts.roboto(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        Navigator.of(
                          context,
                          rootNavigator: true,
                        ).pushNamed(AppRoutes.RecentJobScreen);
                      },
                      child: Text(
                        'See All',
                        style: GoogleFonts.roboto(
                          fontSize: 14,
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                _buildCategory(),
                const SizedBox(height: 10),
                _buildRecentJobs(width),
                const SizedBox(height: 10),
              ],
            ),
          ),
        ),
      ),
    );
  }

  SizedBox _buildRecommendation(double height, double width) {
    return SizedBox(
      height: height * 0.27,
      child: Obx(() {
        // បន្ថែម Obx នៅទីនេះ
        // ប្រសិនបើ recommendedJobs ទទេ ឱ្យវាបង្ហាញ matchingJobs ជា Default
        final displayJobs = recommendedJobs.isEmpty
            ? matchingJobs
            : recommendedJobs;

        if (displayJobs.isEmpty) {
          return const Center(child: Text("No matching jobs found."));
        }

        return ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: displayJobs.length,
          itemBuilder: (context, index) {
            var job = displayJobs[index];
            return GestureDetector(
              onTap: () => Get.toNamed(AppRoutes.DetailScreen, arguments: job),
              child: Obx(() {
                bool isSaved = bookmarkController.isSaved(job.id.toString());
                return JobCardWidget(
                  width: width * 0.82,
                  rightPadding: 16,
                  logoUrl: job.logoUrl,
                  jobTitle: job.jobTitle,
                  companyName: job.companyName,
                  location: job.location,
                  salaryMin: job.salaryMin,
                  salaryMax: job.salaryMax,
                  jobType: job.jobType,
                  workMode: job.workMode,
                  icon: isSaved ? AssetIcon.bookmarkFilled : AssetIcon.bookmark,
                  onTap: () =>
                      bookmarkController.toggleBookmark(job.id.toString()),
                );
              }),
            );
          },
        );
      }),
    );
  }

  ListView _buildRecentJobs(double width) {
    return ListView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: filteredJobs.length,
      itemBuilder: (context, index) {
        var job = filteredJobs[index];
        return Obx(() {
          bool isSaved = bookmarkController.isSaved(job.id.toString());
          return GestureDetector(
            onTap: () {
              Get.toNamed(AppRoutes.DetailScreen, arguments: job);
            },
            child: JobCardWidget(
              width: width,
              logoUrl: job.logoUrl,
              jobTitle: job.jobTitle,
              companyName: job.companyName,
              location: job.location,
              salaryMin: job.salaryMin,
              salaryMax: job.salaryMax,
              jobType: job.jobType,
              workMode: job.workMode,
              icon: isSaved ? AssetIcon.bookmarkFilled : AssetIcon.bookmark,
              onTap: () => bookmarkController.toggleBookmark(job.id.toString()),
            ),
          );
        });
      },
    );
  }

  SizedBox _buildCategory() {
    return SizedBox(
      height: 40,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          String category = categories[index];
          bool isSelected = selectedCategory == category;

          return GestureDetector(
            onTap: () {
              setState(() {
                selectedCategory = category;
              });
            },
            child: Container(
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primaryColor : Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.primaryColor),
              ),
              child: Center(
                child: Text(
                  category,
                  style: TextStyle(
                    color: isSelected ? Colors.white : AppColors.primaryColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildCardPoster(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Image.asset(AssetImages.poster3, fit: BoxFit.cover),
    );
  }

  Widget _buildSearchField() {
    return Row(
      children: [
        Expanded(
          child: InkWell(
            onTap: () {
              Navigator.of(
                context,
                rootNavigator: true,
              ).pushNamed(AppRoutes.SearchScreen);
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              decoration: BoxDecoration(
                color: AppColors.textfieldfillcolor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Image.asset(AssetIcon.search, height: 25),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Search for jobs or companies',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        InkWell(
          onTap: () async {
            final results = await Get.toNamed(AppRoutes.FilterOptionScreen);

            if (results != null && results is Map<String, dynamic>) {
              _applyCompleteFilter(results); // ហៅ Logic ដើម្បី Update UI
            }
          },
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.primaryColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Image.asset(
              AssetIcon.filter,
              height: 25,
              color: Colors.white,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAppBar(String name) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          radius: 28,
          backgroundImage: NetworkImage(
            'https://plus.unsplash.com/premium_photo-1689568126014-06fea9d5d341?fm=jpg&q=60&w=3000&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8cHJvZmlsZXxlbnwwfHwwfHx8MA%3D%3D',
          ),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              GreetingUtil.getGreeting(),
              style: TextStyle(fontSize: 14, color: AppColors.textSecondary),
            ),
            Text(
              name,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        Spacer(),
        Stack(
          clipBehavior: Clip.none,
          children: [
            InkWell(
              onTap: () {
                Navigator.of(
                  context,
                  rootNavigator: true,
                ).pushNamed(AppRoutes.NotificationScreen);
              },
              child: Container(
                padding: EdgeInsets.all(16),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  shape: BoxShape.circle,
                ),
                child: Image.asset(AssetIcon.notifications),
              ),
            ),
            Positioned(
              right: 19,
              top: 15,
              child: Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
