// lib/screens/recent_job_screen.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jobber_city_app/controllers/bookmark_controller.dart';
import 'package:jobber_city_app/controllers/home_filter_controller.dart';
import 'package:jobber_city_app/models/job_model.dart';
import 'package:jobber_city_app/routes/app_routes.dart';
import 'package:jobber_city_app/screens/home_screen/widget/job_card_widget.dart';
import 'package:jobber_city_app/utils/theme/asset_icon.dart';

class RecentJobScreen extends StatefulWidget {
  const RecentJobScreen({super.key});

  @override
  State<RecentJobScreen> createState() => _RecentJobScreenState();
}

class _RecentJobScreenState extends State<RecentJobScreen> {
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

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    final isDark =
        Theme.of(context).brightness == Brightness.dark; // 🌟 ឆែកមើល Dark Mode

    return Scaffold(
      backgroundColor: Theme.of(
        context,
      ).scaffoldBackgroundColor, // 🌟 ប្តូរពណ៌ Background ទៅតាម Theme
      appBar: AppBar(
        scrolledUnderElevation: 0,
        backgroundColor: Theme.of(
          context,
        ).scaffoldBackgroundColor, // 🌟 ប្តូរពណ៌ AppBar Background
        leading: GestureDetector(
          onTap: () => Navigator.of(context).pop(),
          child: Icon(
            Icons.arrow_back_ios_new_rounded,
            size: 18,
            color: Theme.of(
              context,
            ).iconTheme.color, // 🌟 ប្តូរពណ៌ Icon ត្រឡប់ក្រោយ
          ),
        ),
        title: Text(
          'Recent Jobs',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            color: Theme.of(
              context,
            ).textTheme.titleLarge?.color, // 🌟 ប្តូរពណ៌អក្សរចំណងជើង
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: InkWell(
              onTap: () {
                Navigator.pushNamed(context, AppRoutes.SearchScreen);
              },
              child: Image.asset(
                AssetIcon.search,
                color: Theme.of(
                  context,
                ).iconTheme.color, // 🌟 ដូរពណ៌ Icon Search ទៅតាម Theme
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            const SizedBox(height: 20),
            _buildCategory(isDark), // 🌟 បោះ isDark ទៅឱ្យ Category
            const SizedBox(height: 20),
            _buildRecentJobs(width),
          ],
        ),
      ),
    );
  }

  ListView _buildRecentJobs(double width) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: filteredJobs.length,
      itemBuilder: (context, index) {
        var job = filteredJobs[index];
        return JobCardWidget(
          width: double.infinity,
          logoUrl: job.logoUrl,
          jobTitle: job.jobTitle,
          companyName: job.companyName,
          location: job.location,
          salaryMin: job.salaryMin,
          salaryMax: job.salaryMax,
          jobType: job.timeType,
          workMode: job.workMode,
          icon: job.isSaved ? AssetIcon.bookmarkFilled : AssetIcon.bookmark,
        );
      },
    );
  }

  SizedBox _buildCategory(bool isDark) {
    final primaryColor = Theme.of(
      context,
    ).primaryColor; // 🌟 ទាញយកពណ៌ Primary ពី Theme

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
                  // 🌟 ប្តូរពណ៌ Background របស់ Category
                  color: isSelected
                      ? primaryColor
                      : (isDark ? Theme.of(context).cardColor : Colors.white),
                  borderRadius: BorderRadius.circular(20),
                  // 🌟 ប្តូរពណ៌ Border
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
                      // 🌟 ប្តូរពណ៌អក្សរនៅខាងក្នុង Category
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
}
