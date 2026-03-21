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
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0F1014) : Colors.white,
      appBar: _buildAppBar(isDark),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildDetailCard(isDark),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildTabItem('Job Description', 0, isDark),
                    _buildTabItem('Minimum Qualifications', 1, isDark),
                    _buildTabItem('Perks', 2, isDark),
                  ],
                ),
                const SizedBox(height: 20),
                _buildTabContent(isDark),
                const SizedBox(height: 100),
              ],
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: _buildApplyButton(isDark),
          ),
        ],
      ),
    );
  }

  // ── AppBar ────────────────────────────────────────────────
  PreferredSizeWidget _buildAppBar(bool isDark) {
    final appBarBg = isDark ? const Color(0xFF0F1014) : Colors.white;
    final titleColor = isDark ? const Color(0xFFEDF0FF) : Colors.black87;
    final divider = isDark ? const Color(0xFF1E2130) : const Color(0xFFEBEDF5);

    return AppBar(
      backgroundColor: appBarBg,
      scrolledUnderElevation: 0,
      surfaceTintColor: Colors.transparent,
      title: Text(job.jobTitle, style: TextStyle(color: titleColor)),
      centerTitle: true,
      iconTheme: IconThemeData(color: titleColor),
      actions: [
        Obx(() {
          final isSaved = bookmarkController.isSaved(job.id.toString());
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
          icon: Image.asset(AssetIcon.telegram, height: 25),
          onPressed: () {},
        ),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(0.5),
        child: Container(height: 0.5, color: divider),
      ),
    );
  }

  // ── Apply button ──────────────────────────────────────────
  Widget _buildApplyButton(bool isDark) {
    final barBg = isDark ? const Color(0xFF0F1014) : Colors.white;
    final shadowCol = Colors.black.withOpacity(isDark ? 0.35 : 0.05);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: BoxDecoration(
        color: barBg,
        boxShadow: [
          BoxShadow(
            color: shadowCol,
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

  // ── Detail card ───────────────────────────────────────────
  Widget _buildDetailCard(bool isDark) {
    final cardBg = isDark ? const Color(0xFF16181E) : Colors.white;
    final cardBorder = isDark
        ? const Color(0xFF252836)
        : AppColors.textSecondary;
    final logoBorder = isDark
        ? const Color(0xFF252836)
        : AppColors.textSecondary;
    final titleColor = isDark ? const Color(0xFFEDF0FF) : Colors.black87;
    final subColor = isDark ? const Color(0xFF8B93B0) : AppColors.textSecondary;
    final dividerCol = isDark ? const Color(0xFF1E2130) : Colors.grey.shade300;

    return Container(
      padding: const EdgeInsets.all(16),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: cardBorder, width: 0.75),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.3 : 0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // Logo
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            width: 100,
            height: 100,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1C1F2A) : Colors.white,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: logoBorder, width: 0.75),
            ),
            child: DynamicImage(path: job.logoUrl, height: 50, width: 50),
          ),
          const SizedBox(height: 10),
          Text(
            job.jobTitle,
            style: TextStyle(
              fontSize: AppTextStyles.sizeHeading,
              fontWeight: FontWeight.w600,
              color: titleColor,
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
          Divider(color: dividerCol, thickness: 1),
          const SizedBox(height: 10),
          Text(
            job.location,
            style: TextStyle(
              fontSize: AppTextStyles.sizeTitle,
              color: subColor,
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
          Text(job.postedAt, style: TextStyle(color: subColor, fontSize: 16)),
        ],
      ),
    );
  }

  // ── Tab item ──────────────────────────────────────────────
  Widget _buildTabItem(String title, int index, bool isDark) {
    final isActive = _selectedTabIndex == index;
    final activeCol = AppColors.primaryColor;
    final inactiveCol = isDark
        ? const Color(0xFF5A6285)
        : AppColors.textSecondary;

    return GestureDetector(
      onTap: () => setState(() => _selectedTabIndex = index),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isActive ? activeCol : Colors.transparent,
              width: 2,
            ),
          ),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: isActive ? activeCol : inactiveCol,
            fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
            fontSize: 16,
          ),
        ),
      ),
    );
  }

  // ── Tab content ───────────────────────────────────────────
  Widget _buildTabContent(bool isDark) {
    switch (_selectedTabIndex) {
      case 0:
        return _buildBulletList('Job Description:', job.jobDescription, isDark);
      case 1:
        return _buildBulletList(
          'Minimum Qualifications:',
          job.minimumQualifications,
          isDark,
        );
      case 2:
        return _buildBulletList(
          'Perks and Benefits:',
          job.perksAndBenefits,
          isDark,
        );
      default:
        return const SizedBox();
    }
  }

  Widget _buildBulletList(String title, List<String> items, bool isDark) {
    final headingCol = isDark ? const Color(0xFFEDF0FF) : Colors.black87;
    final bodyCol = isDark ? const Color(0xFFB0BAD4) : Colors.black87;
    final bulletCol = isDark ? const Color(0xFF6B94FF) : Colors.black87;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: headingCol,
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
                  '• ',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: bulletCol,
                  ),
                ),
                Expanded(
                  child: Text(
                    text,
                    style: TextStyle(fontSize: 14, height: 1.5, color: bodyCol),
                  ),
                ),
              ],
            ),
          ),
        ),

        // Extra content under Job Description tab
        if (_selectedTabIndex == 0) ...[
          const SizedBox(height: 20),
          _buildRequiredSkills(isDark),
          const SizedBox(height: 20),
          _buildJobSummary(isDark),
          const SizedBox(height: 20),
          _buildWorkingDaysAndHours(isDark),
          const SizedBox(height: 20),
          _buildAboutSection(isDark),
        ],
      ],
    );
  }

  // ── Required skills ───────────────────────────────────────
  Widget _buildRequiredSkills(bool isDark) {
    final headingCol = isDark ? const Color(0xFFEDF0FF) : Colors.black87;
    final chipBg = isDark ? const Color(0xFF16181E) : Colors.white;
    final chipBorder = isDark
        ? AppColors.primaryColor.withOpacity(0.5)
        : AppColors.primaryColor;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Required Skills:',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: headingCol,
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 6,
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
                  backgroundColor: chipBg,
                  side: BorderSide(color: chipBorder, width: 1.5),
                ),
              )
              .toList(),
        ),
      ],
    );
  }

  // ── Job summary ───────────────────────────────────────────
  Widget _buildJobSummary(bool isDark) {
    final headingCol = isDark ? const Color(0xFFEDF0FF) : Colors.black87;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Jobs Summary:',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: headingCol,
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: _buildSummaryItem('Job level', job.jobLevel, isDark),
            ),
            Expanded(
              child: _buildSummaryItem('Job Category', job.category, isDark),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: _buildSummaryItem('Educational', job.education, isDark),
            ),
            Expanded(
              child: _buildSummaryItem('Experience', job.experience, isDark),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: _buildSummaryItem(
                'Vacancy',
                '${job.vacancy} opening',
                isDark,
                isBlack: true,
              ),
            ),
            Expanded(child: _buildSummaryItem('Website', job.website, isDark)),
          ],
        ),
      ],
    );
  }

  Widget _buildSummaryItem(
    String title,
    String value,
    bool isDark, {
    bool isBlack = false,
  }) {
    final titleCol = isDark ? const Color(0xFFEDF0FF) : Colors.black;
    final valueCol = isBlack
        ? (isDark ? const Color(0xFFB0BAD4) : Colors.black)
        : AppColors.primaryColor;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            color: titleCol,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          value,
          style: TextStyle(
            color: valueCol,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  // ── Working days & hours ──────────────────────────────────
  Widget _buildWorkingDaysAndHours(bool isDark) {
    final headingCol = isDark ? const Color(0xFFEDF0FF) : Colors.black87;
    final textCol = isDark ? const Color(0xFFB0BAD4) : Colors.black;
    final iconCol = isDark ? const Color(0xFF8B93B0) : Colors.black;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Working Days & Hours:',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: headingCol,
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Icon(Icons.calendar_today, size: 16, color: iconCol),
            const SizedBox(width: 5),
            Text(
              job.workingDays!,
              style: TextStyle(fontSize: 14, color: textCol),
            ),
            const Spacer(),
            Text(
              job.workingHours!,
              style: TextStyle(fontSize: 14, color: textCol),
            ),
          ],
        ),
        const SizedBox(height: 10),
        if (job.specificSchedule != null)
          ...job.specificSchedule!.entries.map(
            (entry) => Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                children: [
                  Icon(Icons.calendar_today, size: 16, color: iconCol),
                  const SizedBox(width: 5),
                  Text(
                    entry.key,
                    style: TextStyle(fontSize: 14, color: textCol),
                  ),
                  const Spacer(),
                  Text(
                    entry.value,
                    style: TextStyle(fontSize: 14, color: textCol),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  // ── About section ─────────────────────────────────────────
  Widget _buildAboutSection(bool isDark) {
    final headingCol = isDark ? const Color(0xFFEDF0FF) : Colors.black87;
    final bodyCol = isDark ? const Color(0xFF8B93B0) : Colors.grey.shade700;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'About:',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: headingCol,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          job.aboutCompany,
          textAlign: TextAlign.justify,
          style: TextStyle(fontSize: 14, color: bodyCol, height: 1.5),
        ),
      ],
    );
  }
}
