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
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        scrolledUnderElevation: 0,
        title: Text(
          'Saved Jobs',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        automaticallyImplyLeading: false,
        actions: [
          Container(
            margin: EdgeInsets.all(12),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black, strokeAlign: 0),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.more_horiz),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            _buildSearchBar(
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
                return const Center(child: Text("No saved jobs yet"));
              }
              return ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),

                itemCount: savedJobs.length,
                itemBuilder: (context, index) {
                  final job = JobModel.fromMap(savedJobs[index]);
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
    required Function(String) onChanged,
    VoidCallback? onClear,
  }) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      keyboardType: TextInputType.webSearch,
      decoration: InputDecoration(
        hintText: 'Search for jobs or companies',
        hintStyle: TextStyle(color: AppColors.textSecondary),
        prefixIcon: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.asset(AssetIcon.search, height: 20),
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
                        builder: (context) => FilterOptionScreen(),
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
          borderSide: BorderSide.none,
        ),
        filled: true,
        fillColor: AppColors.textfieldfillcolor,
        focusColor: AppColors.primaryColor,
      ),
    );
  }

  void _showRemoveConfirmation(
    BuildContext context,
    JobModel job,
    BookmarkController controller,
  ) {
    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        title: const Text("Remove Bookmark?"),
        content: Text(
          "Are you sure you want to remove '${job.jobTitle}' from your saved jobs?",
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
            child: const Text("Remove", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
