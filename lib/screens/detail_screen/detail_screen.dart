import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jobber_city_app/controllers/application_controller.dart';
import 'package:jobber_city_app/controllers/auth_controller.dart';
import 'package:jobber_city_app/controllers/bookmark_controller.dart';
import 'package:jobber_city_app/controllers/cv_controller.dart';
import 'package:jobber_city_app/models/job_model.dart';
import 'package:jobber_city_app/routes/app_routes.dart';
import 'package:jobber_city_app/screens/home_screen/widget/job_type_widget.dart';
import 'package:jobber_city_app/utils/dynamic_image.dart';
import 'package:jobber_city_app/utils/theme/app_colors.dart';
import 'package:jobber_city_app/utils/theme/asset_icon.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  final BookmarkController bookmarkController = Get.put(BookmarkController());
  final CvController cvCtrl = Get.put(CvController());
  final ApplicationController appCtrl = Get.put(ApplicationController());
  final authCtrl = Get.find<AuthController>();
  late JobModel job;
  int _selectedTabIndex = 0;

  @override
  void didChangeDependencies() {
    job = ModalRoute.of(context)!.settings.arguments as JobModel;
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    // 🌟 កំណត់ពណ៌តាម Theme
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? const Color(0xFF121212) : Colors.white;
    final textColor = isDark ? Colors.white : Colors.black;
    final subTextColor = isDark ? Colors.grey[400] : Colors.grey[700];

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        scrolledUnderElevation: 0,
        iconTheme: IconThemeData(color: textColor),
        title: Text(
          job.jobTitle,
          style: TextStyle(color: textColor, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          Obx(() {
            bool isSaved = bookmarkController.isSaved(job.id.toString());
            return IconButton(
              icon: Image.asset(
                isSaved ? AssetIcon.bookmarkFilled : AssetIcon.bookmark,
                height: 25,
                color: AppColors.primaryColor,
              ),
              onPressed: () =>
                  bookmarkController.toggleBookmark(job.id.toString()),
            );
          }),
          IconButton(
            icon: Image.asset(
              AssetIcon.telegram,
              height: 25,
              color: isDark ? Colors.white : null,
            ),
            onPressed: () {},
          ),
        ],
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildDetailCard(isDark, textColor),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildTabItem("Description", 0, isDark),
                    _buildTabItem("Qualifications", 1, isDark),
                    _buildTabItem("Perks", 2, isDark),
                  ],
                ),
                const SizedBox(height: 20),
                _buildTabContent(isDark, textColor, subTextColor!),
                const SizedBox(height: 100),
              ],
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: _buildApplyButton(isDark, bgColor),
          ),
        ],
      ),
    );
  }

  Widget _buildApplyButton(bool isDark, Color bgColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: BoxDecoration(
        color: bgColor,
        boxShadow: [
          BoxShadow(
            color: isDark
                ? Colors.black.withOpacity(0.3)
                : Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SizedBox(
        width: double.infinity,
        height: 55,
        child: Obx(() {
          bool isApplied = appCtrl.hasApplied(job.id.toString());
          return ElevatedButton(
            onPressed: isApplied
                ? null
                : () {
                    if (cvCtrl.savedCvPath.value.isEmpty) {
                      Get.snackbar(
                        "No CV",
                        "Please upload your CV first.",
                        backgroundColor: Colors.orange,
                        colorText: Colors.white,
                      );
                      Get.toNamed(AppRoutes.cvAndResume);
                    } else {
                      if (!authCtrl.isLoggedIn) {
                        Get.toNamed(AppRoutes.LoginScreen);
                        return;
                      }
                      appCtrl.applyJob(
                        job,
                        cvCtrl.savedCvPath.value,
                        authCtrl.userId,
                      );
                      Get.toNamed(AppRoutes.ApplySuccessScreen);
                    }
                  },
            style: ElevatedButton.styleFrom(
              backgroundColor: isApplied
                  ? Colors.grey.shade600
                  : AppColors.primaryColor,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              elevation: isApplied ? 0 : 2,
            ),
            child: Text(
              isApplied ? "Applied ✓" : "Apply",
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildTabItem(String title, int index, bool isDark) {
    bool isActive = _selectedTabIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedTabIndex = index),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isActive ? AppColors.primaryColor : Colors.transparent,
              width: 2,
            ),
          ),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: isActive
                ? AppColors.primaryColor
                : (isDark ? Colors.grey[500] : AppColors.textSecondary),
            fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
            fontSize: 15,
          ),
        ),
      ),
    );
  }

  Widget _buildTabContent(bool isDark, Color textColor, Color subTextColor) {
    switch (_selectedTabIndex) {
      case 0:
        return _buildBulletList(
          "Job Description:",
          job.jobDescription,
          isDark,
          textColor,
        );
      case 1:
        return _buildBulletList(
          "Minimum Qualifications:",
          job.minimumQualifications,
          isDark,
          textColor,
        );
      case 2:
        return _buildBulletList(
          "Perks and Benefits:",
          job.perksAndBenefits,
          isDark,
          textColor,
        );
      default:
        return const SizedBox();
    }
  }

  Widget _buildBulletList(
    String title,
    List<String> items,
    bool isDark,
    Color textColor,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        ),
        const SizedBox(height: 10),
        ...items.map(
          (text) => Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "• ",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),
                Expanded(
                  child: Text(
                    text,
                    style: TextStyle(
                      fontSize: 14,
                      height: 1.5,
                      color: isDark ? Colors.grey[300] : Colors.black87,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        if (_selectedTabIndex == 0) ...[
          const SizedBox(height: 20),
          _buildSkillsWrap(isDark, textColor),
          const SizedBox(height: 20),
          _buildJobSummary(isDark, textColor),
          const SizedBox(height: 20),
          _buildWorkingDaysAndHours(isDark, textColor),
          const SizedBox(height: 20),
          _buildAboutSection(isDark, textColor),
        ],
      ],
    );
  }

  Widget _buildSkillsWrap(bool isDark, Color textColor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Required Skills:",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          children: job.requiredSkills
              .map(
                (skill) => Chip(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                  label: Text(
                    skill,
                    style: const TextStyle(
                      color: AppColors.primaryColor,
                      fontSize: 13,
                    ),
                  ),
                  backgroundColor: isDark
                      ? const Color(0xFF2C2C2C)
                      : Colors.white,
                  side: const BorderSide(
                    color: AppColors.primaryColor,
                    width: 1,
                  ),
                ),
              )
              .toList(),
        ),
      ],
    );
  }

  Widget _buildJobSummary(bool isDark, Color textColor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Jobs Summary:",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        ),
        const SizedBox(height: 12),
        _buildSummaryRow(
          "Job level",
          job.jobLevel,
          "Category",
          job.category,
          isDark,
          textColor,
        ),
        const SizedBox(height: 12),
        _buildSummaryRow(
          "Education",
          job.education,
          "Experience",
          job.experience,
          isDark,
          textColor,
        ),
        const SizedBox(height: 12),
        _buildSummaryRow(
          "Vacancy",
          "${job.vacancy} opening",
          "Website",
          job.website,
          isDark,
          textColor,
          val1Black: true,
        ),
      ],
    );
  }

  Widget _buildSummaryRow(
    String t1,
    String v1,
    String t2,
    String v2,
    bool isDark,
    Color textColor, {
    bool val1Black = false,
  }) {
    return Row(
      children: [
        Expanded(
          child: _buildSummaryItem(
            t1,
            v1,
            isDark,
            textColor,
            isValBlack: val1Black,
          ),
        ),
        Expanded(child: _buildSummaryItem(t2, v2, isDark, textColor)),
      ],
    );
  }

  Widget _buildSummaryItem(
    String title,
    String value,
    bool isDark,
    Color textColor, {
    bool isValBlack = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            color: isDark ? Colors.grey[400] : Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 13,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            color: isValBlack ? textColor : AppColors.primaryColor,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildWorkingDaysAndHours(bool isDark, Color textColor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Working Days & Hours:",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        ),
        const SizedBox(height: 10),
        _rowInfo(
          Icons.calendar_today,
          job.workingDays!,
          job.workingHours!,
          textColor,
        ),
        if (job.specificSchedule != null) ...[
          const SizedBox(height: 5),
          ...job.specificSchedule!.entries.map(
            (e) => _rowInfo(Icons.calendar_today, e.key, e.value, textColor),
          ),
        ],
      ],
    );
  }

  Widget _rowInfo(IconData icon, String left, String right, Color textColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Icon(icon, size: 14, color: textColor),
          const SizedBox(width: 6),
          Text(left, style: TextStyle(fontSize: 14, color: textColor)),
          const Spacer(),
          Text(right, style: TextStyle(fontSize: 14, color: textColor)),
        ],
      ),
    );
  }

  Widget _buildAboutSection(bool isDark, Color textColor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "About:",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          job.aboutCompany,
          textAlign: TextAlign.justify,
          style: TextStyle(
            fontSize: 14,
            color: isDark ? Colors.grey[300] : Colors.grey[700],
            height: 1.5,
          ),
        ),
      ],
    );
  }

  Container _buildDetailCard(bool isDark, Color textColor) {
    return Container(
      padding: const EdgeInsets.all(16),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isDark
              ? Colors.grey[800]!
              : AppColors.textSecondary.withOpacity(0.3),
          width: 0.5,
        ),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(15),
            width: 90,
            height: 90,
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF2C2C2C) : Colors.white,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: isDark
                    ? Colors.grey[700]!
                    : AppColors.textSecondary.withOpacity(0.2),
              ),
            ),
            child: DynamicImage(path: job.logoUrl, height: 50, width: 50),
          ),
          const SizedBox(height: 12),
          Text(
            job.jobTitle,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            job.companyName,
            style: const TextStyle(fontSize: 16, color: AppColors.primaryColor),
          ),
          const SizedBox(height: 12),
          Divider(
            thickness: 1,
            color: isDark ? Colors.grey[800] : Colors.grey[200],
          ),
          const SizedBox(height: 12),
          Text(
            job.location,
            style: TextStyle(
              fontSize: 14,
              color: isDark ? Colors.grey[400] : AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '\$${job.salaryMin.toInt()} - \$${job.salaryMax.toInt()} /month',
            style: const TextStyle(
              color: AppColors.primaryColor,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              JobTypeWidget(jobType: job.timeType),
              const SizedBox(width: 8),
              JobTypeWidget(jobType: job.workMode),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            job.postedAt,
            style: TextStyle(
              color: isDark ? Colors.grey[500] : AppColors.textSecondary,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}
