import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jobber_city_app/controllers/auth_controller.dart';
import 'package:jobber_city_app/controllers/bookmark_controller.dart';
import 'package:jobber_city_app/controllers/home_filter_controller.dart';
import 'package:jobber_city_app/models/job_model.dart';
import 'package:jobber_city_app/routes/app_routes.dart';
import 'package:jobber_city_app/screens/home_screen/widget/carousel_card_slider.dart';
import 'package:jobber_city_app/screens/home_screen/widget/job_card_widget.dart';
import 'package:jobber_city_app/utils/greeting_util.dart';
import 'package:jobber_city_app/utils/theme/app_colors.dart';
import 'package:jobber_city_app/utils/theme/asset_icon.dart';
import 'package:jobber_city_app/utils/theme/asset_image.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _authController = Get.find<AuthController>();
  final BookmarkController bookmarkController = Get.put(BookmarkController());
  final filterController = Get.put(HomeFilterController());

  String selectedCategory = "All";

  // Category Logic ដែលអ្នកចង់រក្សាទុកក្នុង Screen ដដែល
  List<JobModel> get filteredJobs {
    if (selectedCategory == "All") return filterController.allJobs;
    return filterController.allJobs
        .where((job) => job.category == selectedCategory)
        .toList();
  }

  List<String> get categories {
    final distinctCategories = filterController.allJobs
        .map((j) => j.category)
        .toSet()
        .toList();
    return ["All", ...distinctCategories];
  }

  ImageProvider? _getAvatarImage(String? path) {
    if (path == null || path.trim().isEmpty) {
      return null; // គ្មានរូបភាព
    }
    if (path.startsWith('http') || path.startsWith('https')) {
      return NetworkImage(path); // ជារូបភាពពី Google ឬ Internet
    } else {
      return FileImage(File(path)); // ជារូបភាពដែលរើសចេញពី Gallery ទូរស័ព្ទ
    }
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
              return _buildAppBar(
                "${profile.firstName} ${profile.lastName}",
                profile.photoUrl,
              );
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
        final displayJobs = filterController.recommendedJobs;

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
                  jobType: job.timeType,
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
              jobType: job.timeType,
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

  List<String> slideShows = [
    AssetImages.poster3,
    AssetImages.poster4,
    AssetImages.poster5,
  ];

  Widget _buildCardPoster(BuildContext context) {
    return CarouselCardSlider(
      images: slideShows, // your existing list
      height: 180,
      autoPlay: true,
      autoPlayInterval: Duration(seconds: 4),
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
              // ហៅ Logic ពី Controller
              filterController.applyCompleteFilter(results);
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

  Widget _buildAppBar(String name, String? avatarPath) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          radius: 28,
          backgroundImage: _getAvatarImage(avatarPath),
          child: (avatarPath == null || avatarPath.trim().isEmpty)
              ? Icon(Icons.person, size: 50, color: Colors.grey[400])
              : null,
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
