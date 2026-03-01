import 'package:flutter/material.dart';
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

  String selectedCategory = "All";

  @override
  void initState() {
    super.initState();
    allJobs = jobList.map((job) => JobModel.fromMap(job)).toList();
  }

  // Logic សម្រាប់ច្រោះយកតែការងារណាដែលត្រូវនឹង Category
  List<JobModel> get filteredJobs {
    if (selectedCategory == "All") {
      return allJobs;
    }
    return allJobs.where((job) => job.category == selectedCategory).toList();
  }

  // បង្កើត List នៃឈ្មោះ Category សម្រាប់បង្ហាញលើប៊ូតុង (Unique Categories)
  List<String> get categories {
    final distinctCategories = allJobs.map((j) => j.category).toSet().toList();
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
          bool isSelected = selectedCategory == category;

          return GestureDetector(
            onTap: () {
              setState(() {
                selectedCategory = category;
              });
            },
            child: Container(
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
            ),
          );
        },
      ),
    );
  }
}
