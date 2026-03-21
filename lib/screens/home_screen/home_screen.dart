import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart'; // ✅ REQUIRED for .tr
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

  var selectedCategory = 'All'.obs;

  List<JobModel> get filteredJobs {
    if (selectedCategory.value == 'All') return filterController.allJobs;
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
    return ['All', ...distinctCategories];
  }

  ImageProvider? _getAvatarImage(String? path) {
    if (path == null || path.trim().isEmpty) return null;
    if (path.startsWith('http') || path.startsWith('https')) {
      return NetworkImage(path);
    }
    return FileImage(File(path));
  }

  final List<String> slideShows = [
    AssetImages.poster3,
    AssetImages.poster4,
    AssetImages.poster5,
  ];

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final scaffoldBg = isDark ? const Color(0xFF0F1014) : Colors.white;
    final sectionTitle = isDark ? const Color(0xFFEDF0FF) : Colors.black;
    final emptyText = isDark ? const Color(0xFF8B93B0) : Colors.black54;

    // Determine font family based on language
    final isKhmer = Get.locale?.languageCode == 'km';
    final headerStyle = isKhmer
        ? TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: sectionTitle,
            height: 1.3,
          )
        : GoogleFonts.roboto(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: sectionTitle,
          );

    return Scaffold(
      backgroundColor: scaffoldBg,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(65),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(left: 16, right: 16, top: 8),
            child: Obx(() {
              final profile = _authController.profileData.value;
              if (profile == null) {
                return Center(
                  child: CircularProgressIndicator(
                    color: AppColors.primaryColor,
                  ),
                );
              }
              return _buildAppBar(
                '${profile.lastName} ${profile.firstName} ',
                profile.photoUrl,
                isDark,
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
                _buildSearchField(isDark),
                const SizedBox(height: 20),
                _buildCardPoster(context),
                const SizedBox(height: 20),

                // ── Recommendation header ─────────────────
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'recommendation'.tr,
                      style: headerStyle,
                    ), // ✅ Localized
                    Text(
                      'see_all'.tr,
                      style: GoogleFonts.roboto(
                        fontSize: 14,
                        color: AppColors.primaryColor,
                      ),
                    ), // ✅ Localized
                  ],
                ),
                const SizedBox(height: 10),
                _buildRecommendation(height, width, emptyText),
                const SizedBox(height: 10),

                // ── Recent Jobs header ────────────────────
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('recent_jobs'.tr, style: headerStyle), // ✅ Localized
                    InkWell(
                      onTap: () {
                        Navigator.of(
                          context,
                          rootNavigator: true,
                        ).pushNamed(AppRoutes.RecentJobScreen);
                      },
                      child: Text(
                        'see_all'.tr,
                        style: GoogleFonts.roboto(
                          fontSize: 14,
                          color: AppColors.primaryColor,
                        ),
                      ), // ✅ Localized
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                _buildCategory(isDark),
                const SizedBox(height: 10),
                _buildRecentJobs(width, emptyText),
                const SizedBox(height: 10),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRecommendation(double height, double width, Color emptyText) {
    return SizedBox(
      height: height * 0.27,
      child: Obx(() {
        final displayJobs = filterController.recommendedJobs;
        if (displayJobs.isEmpty) {
          return Center(
            child: Text(
              'no_matching_jobs'.tr,
              style: TextStyle(color: emptyText, height: 1.4),
            ), // ✅ Localized
          );
        }
        return ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: displayJobs.length,
          itemBuilder: (context, index) {
            final job = displayJobs[index];
            return GestureDetector(
              onTap: () => Get.toNamed(AppRoutes.DetailScreen, arguments: job),
              child: Obx(() {
                final isSaved = bookmarkController.isSaved(job.id.toString());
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

  Widget _buildRecentJobs(double width, Color emptyText) {
    return Obx(() {
      if (filterController.isLoading.value) {
        return Center(
          child: CircularProgressIndicator(color: AppColors.primaryColor),
        );
      }
      final jobsToShow = filteredJobs;
      if (jobsToShow.isEmpty) {
        return Center(
          child: Text(
            'no_jobs_found'.tr,
            style: TextStyle(color: emptyText, height: 1.4),
          ), // ✅ Localized
        );
      }
      return ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: jobsToShow.length,
        itemBuilder: (context, index) {
          final job = jobsToShow[index];
          return GestureDetector(
            onTap: () => Get.toNamed(AppRoutes.DetailScreen, arguments: job),
            child: Obx(() {
              final isSaved = bookmarkController.isSaved(job.id.toString());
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

  SizedBox _buildCategory(bool isDark) {
    final inactiveBg = isDark ? const Color(0xFF16181E) : Colors.white;
    final inactiveBorder = isDark
        ? AppColors.primaryColor.withOpacity(0.4)
        : AppColors.primaryColor;
    final inactiveText = isDark
        ? AppColors.primaryColor.withOpacity(0.85)
        : AppColors.primaryColor;

    return SizedBox(
      height: 40,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          return GestureDetector(
            onTap: () => selectedCategory.value = category,
            child: Obx(() {
              final isSelected = selectedCategory.value == category;
              return Container(
                margin: const EdgeInsets.only(right: 8),
                padding: const EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primaryColor : inactiveBg,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isSelected ? AppColors.primaryColor : inactiveBorder,
                  ),
                ),
                child: Center(
                  child: Text(
                    category.tr, // ✅ Localized dynamically generated categories
                    style: TextStyle(
                      color: isSelected ? Colors.white : inactiveText,
                      fontWeight: FontWeight.bold,
                      height: 1.2,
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

  Widget _buildCardPoster(BuildContext context) {
    return CarouselCardSlider(
      images: slideShows,
      height: 180,
      autoPlay: true,
      autoPlayInterval: const Duration(seconds: 4),
    );
  }

  Widget _buildSearchField(bool isDark) {
    final searchBg = isDark
        ? const Color(0xFF16181E)
        : AppColors.textfieldfillcolor;
    final searchBorder = isDark ? const Color(0xFF252836) : Colors.transparent;
    final hintColor = isDark
        ? const Color(0xFF5A6285)
        : AppColors.textSecondary;
    final iconTint = isDark ? const Color(0xFF5A6285) : null;

    return Row(
      children: [
        Expanded(
          child: InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () => Navigator.of(
              context,
              rootNavigator: true,
            ).pushNamed(AppRoutes.SearchScreen),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              decoration: BoxDecoration(
                color: searchBg,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: searchBorder, width: 0.75),
              ),
              child: Row(
                children: [
                  Image.asset(AssetIcon.search, height: 25, color: iconTint),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'search_hint'.tr, // ✅ Localized
                      style: TextStyle(
                        color: hintColor,
                        fontSize: 16,
                        height: 1.4,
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
          borderRadius: BorderRadius.circular(12),
          onTap: () async {
            final results = await Get.toNamed(AppRoutes.FilterOptionScreen);
            if (results != null && results is Map<String, dynamic>) {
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

  Widget _buildAppBar(String name, String? avatarPath, bool isDark) {
    final hasAvatar = avatarPath != null && avatarPath.trim().isNotEmpty;
    final greetColor = isDark
        ? const Color(0xFF8B93B0)
        : const Color(0xFF8A8A8A);
    final nameColor = isDark
        ? const Color(0xFFEDF0FF)
        : const Color(0xFF0F0F0F);
    final notifBg = isDark ? const Color(0xFF16181E) : const Color(0xFFF7F8FC);
    final notifBorder = isDark
        ? const Color(0xFF252836)
        : const Color(0xFFEBEDF5);
    final avatarBg = isDark ? const Color(0xFF1E2235) : const Color(0xFFEAEEFF);
    final dotBorder = isDark ? const Color(0xFF0F1014) : Colors.white;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: () {
            // but profile in inner navigator to avoid bottom nav bar
            Navigator.of(
              context,
              rootNavigator: true,
            ).pushNamed(AppRoutes.ProfileScreen);
          },
          child: Stack(
            clipBehavior: Clip.none,
            children: [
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
                      color: const Color(
                        0xFF2E5BFF,
                      ).withOpacity(isDark ? 0.35 : 0.25),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
              ),
              Positioned(
                top: 2,
                left: 2,
                child: Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: avatarBg,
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
                            style: const TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF2E5BFF),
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
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                GreetingUtil.getGreeting(),
                style: TextStyle(
                  fontSize: 12.5,
                  color: greetColor,
                  fontWeight: FontWeight.w400,
                  letterSpacing: 0.1,
                  height: 1.4,
                ),
              ), // Assume GreetingUtil handles localization internally
              const SizedBox(height: 1),
              Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: nameColor,
                  letterSpacing: -0.4,
                  height: 1.2,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        GestureDetector(
          onTap: () => Navigator.of(
            context,
            rootNavigator: true,
          ).pushNamed(AppRoutes.NotificationScreen),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: notifBg,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: notifBorder, width: 1),
                ),
                child: Center(
                  child: Image.asset(
                    AssetIcon.notifications,
                    width: 22,
                    height: 22,
                    color: isDark ? const Color(0xFF8B93B0) : null,
                  ),
                ),
              ),
              Positioned(
                top: 9,
                right: 9,
                child: Container(
                  width: 9,
                  height: 9,
                  decoration: BoxDecoration(
                    color: const Color(0xFFEF4444),
                    shape: BoxShape.circle,
                    border: Border.all(color: dotBorder, width: 1.5),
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
