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

  var selectedCategory = "All".obs;

  List<JobModel> get filteredJobs {
    if (selectedCategory.value == "All") return filterController.allJobs;
    return filterController.allJobs
        .where((job) => job.category == selectedCategory.value)
        .toList();
  }

  List<String> get categories {
    final distinctCategories = filterController.allJobs
        .map((j) {
          String cat = j.category.trim();
          if (cat.isNotEmpty) {
            cat = '${cat[0].toUpperCase()}${cat.substring(1)}';
          }
          return cat;
        })
        .where((c) => c.isNotEmpty)
        .toSet()
        .toList();

    distinctCategories.sort();
    return ["All", ...distinctCategories];
  }

  ImageProvider? _getAvatarImage(String? path) {
    if (path == null || path.trim().isEmpty) return null;
    if (path.startsWith('http') || path.startsWith('https')) {
      return NetworkImage(path);
    } else {
      return FileImage(File(path));
    }
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    // 🌟 ឆែកមើលថាតើជា Dark Mode ឬអត់
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = Theme.of(context).primaryColor;
    final textColor = Theme.of(context).textTheme.titleLarge?.color;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor, // 🌟
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(65),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(left: 16, right: 16, top: 8),
            child: Obx(() {
              final profile = _authController.profileData.value;
              if (profile == null) {
                return const Center(child: CircularProgressIndicator());
              }
              return _buildAppBar(
                "${profile.lastName} ${profile.firstName} ",
                profile.photoUrl,
              );
            }),
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              children: [
                const SizedBox(height: 20),
                _buildSearchField(isDark), // 🌟 បញ្ជូន isDark ទៅ
                const SizedBox(height: 20),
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
                        color: textColor, // 🌟 ប្តូរពណ៌អក្សរតាម Theme
                      ),
                    ),
                    Text(
                      'See All',
                      style: GoogleFonts.roboto(
                        fontSize: 14,
                        color: isDark ? Colors.blue[300] : primaryColor, // 🌟
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                _buildRecommendation(height, width, textColor),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Recent Jobs',
                      style: GoogleFonts.roboto(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: textColor, // 🌟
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
                          color: isDark ? Colors.blue[300] : primaryColor, // 🌟
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                _buildCategory(isDark, primaryColor), // 🌟 បញ្ជូនពណ៌
                const SizedBox(height: 10),
                _buildRecentJobs(width, textColor),
                const SizedBox(height: 10),
              ],
            ),
          ),
        ),
      ),
    );
  }

  SizedBox _buildRecommendation(double height, double width, Color? textColor) {
    return SizedBox(
      height: height * 0.27,
      child: Obx(() {
        final displayJobs = filterController.recommendedJobs;

        if (displayJobs.isEmpty) {
          return Center(
            child: Text(
              "No matching jobs found.",
              style: TextStyle(color: Theme.of(context).hintColor),
            ), // 🌟
          );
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

  Widget _buildRecentJobs(double width, Color? textColor) {
    return Obx(() {
      if (filterController.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }

      final jobsToShow = filteredJobs;
      if (jobsToShow.isEmpty) {
        return Center(
          child: Text(
            "No jobs found.",
            style: TextStyle(color: Theme.of(context).hintColor),
          ), // 🌟
        );
      }

      return ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: jobsToShow.length,
        itemBuilder: (context, index) {
          var job = jobsToShow[index];

          return GestureDetector(
            onTap: () {
              Get.toNamed(AppRoutes.DetailScreen, arguments: job);
            },
            child: Obx(() {
              bool isSaved = bookmarkController.isSaved(job.id.toString());

              return JobCardWidget(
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
                onTap: () =>
                    bookmarkController.toggleBookmark(job.id.toString()),
              );
            }),
          );
        },
      );
    });
  }

  SizedBox _buildCategory(bool isDark, Color primaryColor) {
    return SizedBox(
      height: 40,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          String category = categories[index];

          return GestureDetector(
            onTap: () => selectedCategory.value = category,
            child: Obx(() {
              final isSelected = selectedCategory.value == category;

              return Container(
                margin: const EdgeInsets.only(right: 8),
                padding: const EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  // 🌟 ប្តូរពណ៌ Background របស់ Category ពេល Dark Mode
                  color: isSelected
                      ? primaryColor
                      : (isDark ? Theme.of(context).cardColor : Colors.white),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isSelected
                        ? primaryColor
                        : (isDark ? Colors.white24 : primaryColor),
                  ),
                ),
                child: Center(
                  child: Text(
                    category,
                    style: TextStyle(
                      // 🌟 ប្តូរពណ៌អក្សររបស់ Category
                      color: isSelected
                          ? Colors.white
                          : (isDark ? Colors.white70 : primaryColor),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              );
            }),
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
      images: slideShows,
      height: 180,
      autoPlay: true,
      autoPlayInterval: const Duration(seconds: 4),
    );
  }

  Widget _buildSearchField(bool isDark) {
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
                // 🌟 ប្តូរពណ៌ប្រអប់ Search ពេល Dark Mode
                color: isDark
                    ? Theme.of(context).dividerColor.withOpacity(0.05)
                    : AppColors.textfieldfillcolor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Image.asset(
                    AssetIcon.search,
                    height: 25,
                    color: Theme.of(context).iconTheme.color, // 🌟
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Search for jobs or companies',
                      style: TextStyle(
                        color: Theme.of(context).hintColor, // 🌟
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
              filterController.applyCompleteFilter(results);
            }
          },
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).primaryColor, // 🌟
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
    final bool hasAvatar = avatarPath != null && avatarPath.trim().isNotEmpty;
    final isDark = Theme.of(context).brightness == Brightness.dark; // 🌟

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // ── Avatar ──────────────────────────────────────────────
        GestureDetector(
          onTap: () {
            Navigator.of(
              context,
              rootNavigator: true,
            ).pushNamed(AppRoutes.ProfileScreen);
          },
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              // Glow ring
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    colors: [Color(0xFF2E5BFF), Color(0xFF5B7FFF)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF2E5BFF).withOpacity(0.25),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
              ),
              // Avatar / initials
              Positioned(
                top: 2,
                left: 2,
                child: Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    // 🌟 ពណ៌ផ្ទៃពេលអត់រូប
                    color: isDark
                        ? const Color(0xFF16181E)
                        : const Color(0xFFEAEEFF),
                    image: hasAvatar
                        ? DecorationImage(
                            image: _getAvatarImage(avatarPath)!,
                            fit: BoxFit.cover,
                          )
                        : null,
                  ),
                  child: !hasAvatar
                      ? Center(
                          child: Text(
                            name.isNotEmpty
                                ? name.trim()[0].toUpperCase()
                                : '?',
                            style: TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.w700,
                              color: isDark
                                  ? Colors.blue[300]
                                  : const Color(0xFF2E5BFF), // 🌟
                              letterSpacing: -0.5,
                            ),
                          ),
                        )
                      : null,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(width: 14),

        // ── Greeting + Name ─────────────────────────────────────
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                GreetingUtil.getGreeting(),
                style: TextStyle(
                  fontSize: 12.5,
                  color: Theme.of(context).hintColor, // 🌟
                  fontWeight: FontWeight.w400,
                  letterSpacing: 0.1,
                ),
              ),
              const SizedBox(height: 1),
              Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: Theme.of(context).textTheme.titleLarge?.color, // 🌟
                  letterSpacing: -0.4,
                  height: 1.2,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(width: 12),

        // ── Notification Bell ────────────────────────────────────
        GestureDetector(
          onTap: () {
            Navigator.of(
              context,
              rootNavigator: true,
            ).pushNamed(AppRoutes.NotificationScreen);
          },
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              // Button container
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  // 🌟 ពណ៌ Background និង Border កណ្តឹងពេល Dark Mode
                  color: isDark
                      ? Theme.of(context).dividerColor.withOpacity(0.05)
                      : const Color(0xFFF7F8FC),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: isDark ? Colors.white10 : const Color(0xFFEBEDF5),
                    width: 1,
                  ),
                ),
                child: Center(
                  child: Image.asset(
                    AssetIcon.notifications,
                    width: 22,
                    height: 22,
                    color: Theme.of(context).iconTheme.color, // 🌟 ពណ៌ Icon
                  ),
                ),
              ),

              // Unread dot
              Positioned(
                top: 9,
                right: 9,
                child: Container(
                  width: 9,
                  height: 9,
                  decoration: BoxDecoration(
                    color: const Color(0xFFEF4444),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Theme.of(
                        context,
                      ).scaffoldBackgroundColor, // 🌟 Border របស់សញ្ញាក្រហម
                      width: 1.5,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFEF4444).withOpacity(0.40),
                        blurRadius: 5,
                        offset: const Offset(0, 1),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
