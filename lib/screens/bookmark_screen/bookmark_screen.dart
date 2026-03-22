import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jobber_city_app/controllers/bookmark_controller.dart';
import 'package:jobber_city_app/models/job_model.dart';
import 'package:jobber_city_app/routes/app_routes.dart';
import 'package:jobber_city_app/screens/filter_option/filter_option_screen.dart';
import 'package:jobber_city_app/screens/home_screen/widget/job_card_widget.dart';
import 'package:jobber_city_app/utils/theme/app_colors.dart';
import 'package:jobber_city_app/utils/theme/asset_icon.dart';

// ── Adaptive Tokens (Pure Dark Mode) ──────────────────────────
class _Tok {
  static Color scaffoldBg(bool d) => d ? const Color(0xFF121212) : Colors.white;

  static Color searchBg(bool d) =>
      d ? const Color(0xFF1E1E1E) : AppColors.textfieldfillcolor;
  static Color border(bool d) =>
      d ? const Color(0xFF383838) : Colors.transparent;
  static Color ink(bool d) => d ? Colors.white : Colors.black;
  static Color sub(bool d) =>
      d ? const Color(0xFFAAAAAA) : AppColors.textSecondary;
  static Color primary(bool d) =>
      d ? const Color(0xFF6B94FF) : AppColors.primaryColor;
  static Color dialogBg(bool d) => d ? const Color(0xFF2C2C2C) : Colors.white;
}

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
    // 🌟 ឆែក Theme បច្ចុប្បន្ន
    final isDark = Theme.of(context).brightness == Brightness.dark;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: _Tok.scaffoldBg(isDark), // 🌟 ពណ៌ផ្ទៃ Background
      appBar: AppBar(
        backgroundColor: _Tok.scaffoldBg(isDark), // 🌟 ពណ៌ផ្ទៃ AppBar
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        title: Text(
          'Saved Jobs',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: _Tok.ink(isDark), // 🌟 ពណ៌ចំណងជើង
          ),
        ),
        automaticallyImplyLeading: false,
        actions: [
          Container(
            margin: const EdgeInsets.all(12),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              border: Border.all(
                color: _Tok.ink(isDark), // 🌟 ពណ៌គែម Menu Button
                strokeAlign: 0,
              ),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.more_horiz,
              color: _Tok.ink(isDark), // 🌟 ពណ៌ Menu Icon
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            _buildSearchBar(
              controller: searchCtrl,
              isDark: isDark, // 🌟 បញ្ជូន Theme State ទៅ Search Bar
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
                  child: Text(
                    "No saved jobs yet",
                    style: TextStyle(
                      color: _Tok.sub(isDark),
                    ), // 🌟 ពណ៌អក្សរ Empty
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
                        isDark, // 🌟 បញ្ជូន Theme State ទៅ Dialog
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
    required TextEditingController controller,
    required bool isDark, // 🌟 ទទួលយក Theme State
    required Function(String) onChanged,
    VoidCallback? onClear,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: _Tok.searchBg(isDark), // 🌟 ពណ៌ Background របស់ Search
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: _Tok.border(isDark),
          width: 0.75,
        ), // 🌟 បន្ថែម Border ពេល Dark
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.2 : 0.03),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        keyboardType: TextInputType.webSearch,
        style: TextStyle(
          color: _Tok.ink(isDark), // 🌟 ពណ៌អក្សរពេលវាយ
          fontSize: 15,
        ),
        decoration: InputDecoration(
          hintText: 'Search for jobs or companies',
          hintStyle: TextStyle(color: _Tok.sub(isDark)), // 🌟 ពណ៌ Hint
          prefixIcon: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Image.asset(
              AssetIcon.search,
              height: 18,
              color: _Tok.sub(isDark), // 🌟 ពណ៌ Search Icon
            ),
          ),
          suffixIcon: controller.text.isNotEmpty
              ? IconButton(
                  icon: Icon(Icons.clear, color: _Tok.primary(isDark)),
                  onPressed: onClear,
                )
              : Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const FilterOptionScreen(),
                        ),
                      );
                    },
                    child: Image.asset(
                      AssetIcon.filter,
                      height: 20,
                      color: _Tok.primary(isDark), // 🌟 ពណ៌ Filter Icon
                    ),
                  ),
                ),
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 14),
        ),
      ),
    );
  }

  void _showRemoveConfirmation(
    BuildContext context,
    JobModel job,
    BookmarkController controller,
    bool isDark, // 🌟 ទទួលយក Theme State
  ) {
    Get.dialog(
      AlertDialog(
        backgroundColor: _Tok.dialogBg(isDark), // 🌟 ពណ៌ផ្ទៃ Dialog
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        title: Text(
          "Remove Bookmark?",
          style: TextStyle(color: _Tok.ink(isDark)), // 🌟 ពណ៌ចំណងជើង Dialog
        ),
        content: Text(
          "Are you sure you want to remove '${job.jobTitle}' from your saved jobs?",
          style: TextStyle(color: _Tok.sub(isDark)), // 🌟 ពណ៌អត្ថបទ Dialog
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(), // បិទ Dialog
            child: const Text("Cancel", style: TextStyle(color: Colors.grey)),
          ),
          TextButton(
            onPressed: () {
              controller.toggleBookmark(job.id.toString());
              Get.back(); // បិទ Dialog បន្ទាប់ពីលុប
            },
            child: const Text(
              "Remove",
              style: TextStyle(color: Colors.redAccent),
            ),
          ),
        ],
      ),
    );
  }
}
