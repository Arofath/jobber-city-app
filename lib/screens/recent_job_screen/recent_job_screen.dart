import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jobber_city_app/controllers/bookmark_controller.dart';
import 'package:jobber_city_app/controllers/home_filter_controller.dart';
import 'package:jobber_city_app/models/job_model.dart';
import 'package:jobber_city_app/routes/app_routes.dart';
import 'package:jobber_city_app/screens/home_screen/widget/job_card_widget.dart';
import 'package:jobber_city_app/utils/theme/app_colors.dart';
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

  // Category Logic ដែលអ្នកចង់រក្សាទុកក្នុង Screen ដដែល
  List<JobModel> get filteredJobs {
    if (selectedCategory.value == "All") return filterController.allJobs;
    return filterController.allJobs
        .where((job) => job.category == selectedCategory.value)
        .toList();
  }

  List<String> get categories {
    final distinctCategories = filterController.allJobs
        .map((j) {
          // ១. កាត់ការដកឃ្លាចេញសងខាង
          String cat = j.category.trim();
          // ២. ធ្វើឱ្យអក្សរដំបូងជាអក្សរធំ (Title Case) ដើម្បីកុំឱ្យ "tech" និង "Tech" ក្លាយជា ២ ផ្សេងគ្នា
          if (cat.isNotEmpty) {
            cat = '${cat[0].toUpperCase()}${cat.substring(1)}';
          }
          return cat;
        })
        .where((c) => c.isNotEmpty) // ការពារកុំឱ្យមាន Category ទទេ
        .toSet() // ៣. toSet() នឹងលុបឈ្មោះដែលជាន់គ្នាចោលដោយស្វ័យប្រវត្តិ
        .toList();

    // តម្រៀបតាមអក្ខរក្រម (A-Z) ដើម្បីងាយស្រួលរក
    distinctCategories.sort();

    return ["All", ...distinctCategories];
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0,
        backgroundColor: Colors.white,
        title: Text(
          'Recent Jobs',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: InkWell(
              onTap: () {
                Navigator.pushNamed(context, AppRoutes.SearchScreen);
              },
              child: Image.asset(AssetIcon.search),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            SizedBox(height: 20),
            _buildCategory(),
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
      physics: NeverScrollableScrollPhysics(),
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

  SizedBox _buildCategory() {
    return SizedBox(
      height: 40,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          String category = categories[index];

          return GestureDetector(
            onTap: () => selectedCategory.value = category,
            // យើងដាក់ Obx តែត្រង់នេះ ដើម្បី Rebuild តែ Item ដែលមានការផ្លាស់ប្តូរ
            child: Obx(() {
              final isSelected = selectedCategory.value == category;

              return Container(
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
              );
            }),
          );
        },
      ),
    );
  }
}
