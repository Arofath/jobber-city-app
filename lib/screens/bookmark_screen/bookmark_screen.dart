import 'package:flutter/material.dart';
import 'package:get/get.dart'; // ✅ Required for .tr
import 'package:jobber_city_app/controllers/bookmark_controller.dart';
import 'package:jobber_city_app/models/job_model.dart';
import 'package:jobber_city_app/routes/app_routes.dart';
import 'package:jobber_city_app/screens/filter_option/filter_option_screen.dart';
import 'package:jobber_city_app/screens/home_screen/widget/job_card_widget.dart';
import 'package:jobber_city_app/utils/theme/app_colors.dart';
import 'package:jobber_city_app/utils/theme/asset_icon.dart';

class BookmarkScreen extends StatefulWidget {
  const BookmarkScreen({super.key});

  @override
  State<BookmarkScreen> createState() => _BookmarkScreenState();
}

class _BookmarkScreenState extends State<BookmarkScreen> {
  final searchCtrl = TextEditingController();
  final bookmarkController = Get.find<BookmarkController>();

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final scaffoldBg = isDark ? const Color(0xFF0F1014) : Colors.white;
    final appBarBg = isDark ? const Color(0xFF0F1014) : Colors.white;
    final titleColor = isDark ? const Color(0xFFEDF0FF) : Colors.black;
    final actionBg = isDark ? const Color(0xFF1C1F2A) : Colors.transparent;
    final actionBorder = isDark ? const Color(0xFF252836) : Colors.black;
    final actionIcon = isDark ? const Color(0xFFEDF0FF) : Colors.black;
    final emptyText = isDark ? const Color(0xFF8B93B0) : Colors.black54;
    final dividerCol = isDark
        ? const Color(0xFF1E2130)
        : const Color(0xFFEBEDF5);

    final searchFill = isDark
        ? const Color(0xFF16181E)
        : AppColors.textfieldfillcolor;
    final hintColor = isDark
        ? const Color(0xFF5A6285)
        : AppColors.textSecondary;
    final searchBorder = isDark ? const Color(0xFF252836) : Colors.transparent;

    return Scaffold(
      backgroundColor: scaffoldBg,
      appBar: AppBar(
        backgroundColor: appBarBg,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        title: Text(
          'saved_jobs_title'.tr, // ✅ Localized
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: titleColor,
            height: 1.3,
          ), // ✅ Typography fix
        ),
        automaticallyImplyLeading: false,
        actions: [
          Container(
            margin: const EdgeInsets.all(12),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: actionBg,
              border: Border.all(color: actionBorder, width: 0.75),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.more_horiz, color: actionIcon),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(0.5),
          child: Container(height: 0.5, color: dividerCol),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            const SizedBox(height: 12),
            _buildSearchBar(
              isDark: isDark,
              searchFill: searchFill,
              hintColor: hintColor,
              searchBorder: searchBorder,
              controller: searchCtrl,
              onChanged: (value) =>
                  bookmarkController.searchQuery.value = value,
              onClear: () {
                searchCtrl.clear();
                bookmarkController.searchQuery.value = '';
              },
            ),
            const SizedBox(height: 20),
            Obx(() {
              final savedJobs = bookmarkController.filteredSavedJobs;

              if (savedJobs.isEmpty) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 60),
                    child: Text(
                      'no_saved_jobs'.tr, // ✅ Localized
                      style: TextStyle(
                        color: emptyText,
                        fontSize: 16,
                        height: 1.4,
                      ), // ✅ Typography fix
                    ),
                  ),
                );
              }

              return ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: savedJobs.length,
                itemBuilder: (context, index) {
                  final job = savedJobs[index];
                  return InkWell(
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
                      icon: AssetIcon.bookmarkFilled,
                      onTap: () => _showRemoveConfirmation(
                        context,
                        job,
                        bookmarkController,
                        isDark,
                      ),
                    ),
                  );
                },
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar({
    required bool isDark,
    required Color searchFill,
    required Color hintColor,
    required Color searchBorder,
    required TextEditingController controller,
    required Function(String) onChanged,
    VoidCallback? onClear,
  }) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      style: TextStyle(
        color: isDark ? const Color(0xFFEDF0FF) : Colors.black87,
        height: 1.4, // ✅ Typography fix
      ),
      keyboardType: TextInputType.webSearch,
      decoration: InputDecoration(
        hintText: 'search_jobs_hint'.tr, // ✅ Localized
        hintStyle: TextStyle(color: hintColor, height: 1.4), // ✅ Typography fix
        prefixIcon: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.asset(
            AssetIcon.search,
            height: 20,
            color: isDark ? const Color(0xFF8B93B0) : null,
          ),
        ),
        suffixIcon: controller.text.isNotEmpty
            ? IconButton(
                icon: Icon(Icons.clear, color: AppColors.primaryColor),
                onPressed: onClear,
              )
            : Padding(
                padding: const EdgeInsets.all(10.0),
                child: InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const FilterOptionScreen(),
                      ),
                    );
                  },
                  child: Image.asset(
                    AssetIcon.filter,
                    height: 20,
                    color: AppColors.primaryColor,
                  ),
                ),
              ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: isDark
              ? BorderSide(color: searchBorder, width: 0.75)
              : BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: isDark
              ? BorderSide(color: searchBorder, width: 0.75)
              : BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: isDark
                ? AppColors.primaryColor.withOpacity(0.6)
                : AppColors.primaryColor,
            width: 1.2,
          ),
        ),
        filled: true,
        fillColor: searchFill,
        focusColor: AppColors.primaryColor,
      ),
    );
  }

  void _showRemoveConfirmation(
    BuildContext context,
    JobModel job,
    BookmarkController controller,
    bool isDark,
  ) {
    Get.dialog(
      AlertDialog(
        backgroundColor: isDark ? const Color(0xFF16181E) : Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
          side: isDark
              ? const BorderSide(color: Color(0xFF252836), width: 0.75)
              : BorderSide.none,
        ),
        title: Text(
          'remove_bookmark_title'.tr, // ✅ Localized
          style: TextStyle(
            color: isDark ? const Color(0xFFEDF0FF) : Colors.black87,
            height: 1.3,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Text(
          'remove_bookmark_msg'.trParams({
            'jobTitle': job.jobTitle,
          }), // ✅ Localized with dynamic parameter
          style: TextStyle(
            color: isDark ? const Color(0xFF8B93B0) : Colors.black54,
            height: 1.4,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text(
              'cancel'.tr, // ✅ Localized
              style: TextStyle(
                color: isDark ? const Color(0xFF5A6285) : Colors.grey,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              controller.toggleBookmark(job.id.toString());
              Get.back();
            },
            child: Text(
              'remove'.tr,
              style: const TextStyle(
                color: Colors.red,
                fontWeight: FontWeight.bold,
              ),
            ), // ✅ Localized
          ),
        ],
      ),
    );
  }
}
