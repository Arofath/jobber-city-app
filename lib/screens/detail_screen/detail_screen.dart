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
import 'package:jobber_city_app/utils/fonts/app_text_style.dart';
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
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        scrolledUnderElevation: 0,
        title: Text(job.jobTitle),
        centerTitle: true,
        actions: [
          Obx(() {
            bool isSaved = bookmarkController.isSaved(job.id.toString());
            return IconButton(
              icon: isSaved
                  ? Image.asset(
                      AssetIcon.bookmarkFilled,
                      height: 25,
                      color: AppColors.primaryColor,
                    )
                  : Image.asset(
                      AssetIcon.bookmark,
                      height: 25,
                      color: AppColors.primaryColor,
                    ),
              onPressed: () =>
                  bookmarkController.toggleBookmark(job.id.toString()),
            );
          }),
          IconButton(
            icon: Image.asset(AssetIcon.telegram, height: 25),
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
                _buildDetailCard(),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildTabItem("Job Description", 0),
                    _buildTabItem("Minimum Qualifications", 1),
                    _buildTabItem("Perks", 2),
                  ],
                ),
                const SizedBox(height: 20),
                _buildTabContent(),
                const SizedBox(height: 100),
              ],
            ),
          ),
          Align(alignment: Alignment.bottomCenter, child: _buildApplyButton()),
        ],
      ),
    );
  }

  Widget _buildApplyButton() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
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
                    // ២. បើកការឆែកមើល CV ឡើងវិញ (ការពារការបញ្ជូនទិន្នន័យទទេទៅ Database)
                    if (cvCtrl.savedCvPath.value.isEmpty) {
                      Get.snackbar(
                        "No CV Selected",
                        "Please upload your CV first before applying.",
                        backgroundColor: Colors.orange,
                        colorText: Colors.white,
                      );
                      Get.toNamed(AppRoutes.cvAndResume);
                    } else {
                      if (!authCtrl.isLoggedIn) {
                        Get.snackbar(
                          "Not Logged In",
                          "Please login to apply for this job.",
                        );
                        Get.toNamed(AppRoutes.LoginScreen);
                        return;
                      }

                      // ៣. បញ្ជូន userId ពិតប្រាកដទៅកាន់ ApplicationController
                      appCtrl.applyJob(
                        job,
                        cvCtrl.savedCvPath.value,
                        authCtrl.userId, // 🌟 ហៅប្រើ Getter ដែលទើបបង្កើត
                      );

                      Get.toNamed(AppRoutes.ApplySuccessScreen);
                    }
                  },
            style: ElevatedButton.styleFrom(
              backgroundColor: isApplied
                  ? Colors.grey.shade400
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

  Widget _buildAboutSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "About:",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        Text(
          job.aboutCompany,
          textAlign: TextAlign.justify,
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey.shade700,
            height: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _buildJobSummary() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Jobs Summary:",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(child: _buildSummaryItem("Job level", job.jobLevel)),
            Expanded(child: _buildSummaryItem("Job Category", job.category)),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(child: _buildSummaryItem("Educational", job.education)),
            Expanded(child: _buildSummaryItem("Experience", job.experience)),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: _buildSummaryItem(
                "Vacancy",
                "${job.vacancy} opening",
                isBlack: true,
              ),
            ),
            Expanded(child: _buildSummaryItem("Website", job.website)),
          ],
        ),
      ],
    );
  }

  Widget _buildSummaryItem(String title, String value, {bool isBlack = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          value,
          style: TextStyle(
            color: isBlack ? Colors.black : AppColors.primaryColor,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildWorkingDaysAndHours() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Working Days & Hours:",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            const Icon(Icons.calendar_today, size: 16, color: Colors.black),
            const SizedBox(width: 5),
            Text(
              job.workingDays!,
              style: TextStyle(fontSize: 14, color: Colors.black),
            ),
            Spacer(),
            Text(
              job.workingHours!,
              style: TextStyle(fontSize: 14, color: Colors.black),
            ),
          ],
        ),
        const SizedBox(height: 10),
        if (job.specificSchedule != null) ...[
          ...job.specificSchedule!.entries.map(
            (entry) => Row(
              children: [
                const Icon(Icons.calendar_today, size: 16, color: Colors.black),
                const SizedBox(width: 5),
                Text(
                  entry.key,
                  style: TextStyle(fontSize: 14, color: Colors.black),
                ),
                Spacer(),
                Text(
                  entry.value,
                  style: TextStyle(fontSize: 14, color: Colors.black),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildTabItem(String title, int index) {
    bool isActive = _selectedTabIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedTabIndex = index),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isActive ? Colors.blue : Colors.transparent,
              width: 2,
            ),
          ),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: isActive ? AppColors.primaryColor : AppColors.textSecondary,
            fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
            fontSize: 16,
          ),
        ),
      ),
    );
  }

  Widget _buildTabContent() {
    switch (_selectedTabIndex) {
      case 0:
        return _buildBulletList("Job Description:", job.jobDescription);
      case 1:
        return _buildBulletList(
          "Minimum Qualifications:",
          job.minimumQualifications,
        );
      case 2:
        return _buildBulletList("Perks and Benefits:", job.perksAndBenefits);
      default:
        return const SizedBox();
    }
  }

  // Widget បង្ហាញបញ្ជីអត្ថបទ (Bullet Points)
  Widget _buildBulletList(String title, List<String> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        ...items.map(
          (text) => Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "• ",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                Expanded(
                  child: Text(
                    text,
                    style: const TextStyle(fontSize: 14, height: 1.5),
                  ),
                ),
              ],
            ),
          ),
        ),

        // បង្ហាញ Skills ខាងក្រោម Description
        if (_selectedTabIndex == 0) ...[
          const SizedBox(height: 20),
          const Text(
            "Required Skills:",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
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
                        fontSize: 14,
                      ),
                    ),
                    backgroundColor: Colors.white,
                    side: const BorderSide(
                      color: AppColors.primaryColor,
                      width: 1.5,
                    ),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 20),
          _buildJobSummary(),
          const SizedBox(height: 20),
          _buildWorkingDaysAndHours(),
          const SizedBox(height: 20),
          _buildAboutSection(),
        ],
      ],
    );
  }

  Container _buildDetailCard() {
    return Container(
      padding: EdgeInsets.all(16),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: AppColors.textSecondary,
          strokeAlign: 0,
          width: 0.5,
        ),
      ),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            width: 100,
            height: 100,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: AppColors.textSecondary,
                strokeAlign: 0,
                width: 0.5,
              ),
            ),
            child: DynamicImage(path: job.logoUrl, height: 50, width: 50),
          ),
          const SizedBox(height: 10),
          Text(
            job.jobTitle,
            style: TextStyle(
              fontSize: AppTextStyles.sizeHeading,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            job.companyName,
            style: TextStyle(
              fontSize: AppTextStyles.sizeTitle,
              color: AppColors.primaryColor,
            ),
          ),
          const SizedBox(height: 10),
          Divider(thickness: 1.5),
          const SizedBox(height: 10),
          Text(
            job.location,
            style: TextStyle(
              fontSize: AppTextStyles.sizeTitle,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            '\$${job.salaryMin.toInt()} - \$${job.salaryMax.toInt()} /month',
            style: TextStyle(
              color: AppColors.primaryColor,
              fontSize: AppTextStyles.sizeTitle,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              JobTypeWidget(jobType: job.timeType),
              const SizedBox(width: 8),
              JobTypeWidget(jobType: job.workMode),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            job.postedAt,
            style: TextStyle(color: AppColors.textSecondary, fontSize: 16),
          ),
        ],
      ),
    );
  }
}
