import 'package:flutter/material.dart';
import 'package:get/get.dart';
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

    // ── Adaptive tokens ───────────────────────────────────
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

    // Search bar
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
          'Saved Jobs',
          style: TextStyle(fontWeight: FontWeight.bold, color: titleColor),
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
        // Hairline divider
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
                      'No saved jobs yet',
                      style: TextStyle(color: emptyText),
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

  // ── Search bar ────────────────────────────────────────────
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
      ),
      keyboardType: TextInputType.webSearch,
      decoration: InputDecoration(
        hintText: 'Search for jobs or companies',
        hintStyle: TextStyle(color: hintColor),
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
                      MaterialPageRoute(builder: (_) => FilterOptionScreen()),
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

  // ── Remove confirmation dialog ────────────────────────────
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
          'Remove Bookmark?',
          style: TextStyle(
            color: isDark ? const Color(0xFFEDF0FF) : Colors.black87,
          ),
        ),
        content: Text(
          "Are you sure you want to remove '${job.jobTitle}' from your saved jobs?",
          style: TextStyle(
            color: isDark ? const Color(0xFF8B93B0) : Colors.black54,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text(
              'Cancel',
              style: TextStyle(
                color: isDark ? const Color(0xFF5A6285) : Colors.grey,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              controller.toggleBookmark(job.id.toString());
              Get.back();
            },
            child: const Text('Remove', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
