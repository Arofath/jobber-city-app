import 'package:flutter/material.dart';
import 'package:get/get.dart'; // ✅ Required for .tr
import 'package:jobber_city_app/data/job_data/job_list.dart';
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
  late List<JobModel> allJobs;
  String selectedCategory = 'All';

  @override
  void initState() {
    super.initState();
    allJobs = jobList.map((job) => JobModel.fromMap(job)).toList();
  }

  List<JobModel> get filteredJobs {
    if (selectedCategory == 'All') return allJobs;
    return allJobs.where((job) => job.category == selectedCategory).toList();
  }

  List<String> get categories {
    final distinctCategories = allJobs.map((j) => j.category).toSet().toList();
    return ['All', ...distinctCategories];
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final scaffoldBg = isDark ? const Color(0xFF0F1014) : Colors.white;
    final appBarBg = isDark ? const Color(0xFF0F1014) : Colors.white;
    final titleColor = isDark ? const Color(0xFFEDF0FF) : Colors.black;
    final divider = isDark ? const Color(0xFF1E2130) : const Color(0xFFEBEDF5);
    final iconTint = isDark ? const Color(0xFF8B93B0) : null;

    final inactiveBg = isDark ? const Color(0xFF16181E) : Colors.white;
    final inactiveBorder = isDark
        ? AppColors.primaryColor.withOpacity(0.4)
        : AppColors.primaryColor;
    final inactiveText = isDark
        ? AppColors.primaryColor.withOpacity(0.85)
        : AppColors.primaryColor;

    return Scaffold(
      backgroundColor: scaffoldBg,
      appBar: AppBar(
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        backgroundColor: appBarBg,
        title: Text(
          'recent_jobs_title'.tr, // ✅ Localized
          style: TextStyle(
            fontWeight: FontWeight.w700,
            color: titleColor,
            height: 1.3,
          ),
        ),
        iconTheme: IconThemeData(
          color: isDark ? const Color(0xFFEDF0FF) : Colors.black,
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: InkWell(
              onTap: () => Navigator.pushNamed(context, AppRoutes.SearchScreen),
              child: Image.asset(AssetIcon.search, color: iconTint),
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(0.5),
          child: Container(height: 0.5, color: divider),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            const SizedBox(height: 20),
            _buildCategory(isDark, inactiveBg, inactiveBorder, inactiveText),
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
        final job = filteredJobs[index];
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

  SizedBox _buildCategory(
    bool isDark,
    Color inactiveBg,
    Color inactiveBorder,
    Color inactiveText,
  ) {
    return SizedBox(
      height: 40,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          final isSelected = selectedCategory == category;

          return GestureDetector(
            onTap: () => setState(() => selectedCategory = category),
            child: Container(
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
                  category.tr, // ✅ Localized dynamic category
                  style: TextStyle(
                    color: isSelected ? Colors.white : inactiveText,
                    fontWeight: FontWeight.bold,
                    height: 1.3, // Typography fix
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
