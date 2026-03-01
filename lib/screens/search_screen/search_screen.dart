import 'package:flutter/material.dart';
import 'package:jobber_city_app/data/job_data/job_list.dart';
import 'package:jobber_city_app/models/job_model.dart';
import 'package:jobber_city_app/screens/filter_option/filter_option_screen.dart';
import 'package:jobber_city_app/screens/home_screen/widget/job_card_widget.dart';
import 'package:jobber_city_app/utils/fonts/app_text_style.dart';
import 'package:jobber_city_app/utils/theme/app_colors.dart';
import 'package:jobber_city_app/utils/theme/asset_icon.dart';
import 'package:lottie/lottie.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final searchCtrl = TextEditingController();
  String searchQuery = '';
  bool isLoading = false;
  List<JobModel> searchResults = [];
  late List<JobModel> allJobs;
  String selectedSort = "Most Relevant";

  void _onSearchChanged(String query) {
    setState(() {
      searchQuery = query;
      if (query.isEmpty) {
        searchResults = [];
        isLoading = false;
        return;
      }
      isLoading = true;
    });

    Future.delayed(const Duration(milliseconds: 500), () {
      setState(() {
        searchResults = allJobs.where((job) {
          return job.jobTitle.toLowerCase().contains(query.toLowerCase()) ||
              job.companyName.toLowerCase().contains(query.toLowerCase());
        }).toList();
        isLoading = false;
      });
    });
  }

  @override
  void initState() {
    super.initState();
    allJobs = jobList.map((job) => JobModel.fromMap(job)).toList();
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              Row(
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                    child: Icon(Icons.arrow_back),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _buildSearchBar(
                      controller: searchCtrl,
                      onChanged: _onSearchChanged,
                      onClear: () {
                        searchCtrl.clear();
                        _onSearchChanged('');
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              if (!isLoading && searchQuery.isNotEmpty)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "${searchResults.length} found",
                      style: TextStyle(
                        fontSize: AppTextStyles.sizeTitle,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    _buildTransfer(),
                  ],
                ),
              const SizedBox(height: 10),
              Expanded(child: _buildBody(width)),
            ],
          ),
        ),
      ),
    );
  }

  PopupMenuButton<String> _buildTransfer() {
    return PopupMenuButton<String>(
      icon: Image.asset(
        AssetIcon.transfer,
        height: 20,
        color: AppColors.primaryColor,
      ),
      color: Color(0xFFFFFFFF),
      onSelected: (String value) {
        setState(() {
          selectedSort = value;
          // បញ្ជាក់៖ អ្នកអាចហៅ API ដើម្បី Sort ទិន្នន័យនៅទីនេះ
        });
      },
      // រចនាប័ទ្មប្រអប់ទម្លាក់ (Shape & Color)
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
        _buildPopupItem("Alphabetical (A to Z)"),
        const PopupMenuDivider(), // បន្ទាត់ខណ្ឌ
        _buildPopupItem("Most Relevant"),
        const PopupMenuDivider(),
        _buildPopupItem("Highest Salary"),
        const PopupMenuDivider(),
        _buildPopupItem("Newly Posted"),
        const PopupMenuDivider(),
        _buildPopupItem("Ending Soon"),
      ],
    );
  }

  PopupMenuItem<String> _buildPopupItem(String title) {
    return PopupMenuItem<String>(
      value: title,
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: Colors.black,
        ),
      ),
    );
  }

  Widget _buildBody(double width) {
    if (isLoading) {
      return Center(
        child: Lottie.asset('assets/lotties/Circle-Load.json', height: 100),
      );
    }

    if (searchQuery.isNotEmpty && searchResults.isEmpty) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search_off, size: 80, color: Colors.grey[400]),
          const SizedBox(height: 10),
          const Text(
            "Not Found",
            style: TextStyle(fontSize: 20, color: Colors.grey),
          ),
          Text(
            "Sorry, we couldn't find any jobs for '$searchQuery'",
            textAlign: TextAlign.center,
          ),
        ],
      );
    }

    if (searchQuery.isEmpty) {
      return const Center(child: Text("Type something to search jobs"));
    }

    return ListView.builder(
      physics: const BouncingScrollPhysics(),
      itemCount: searchResults.length,
      itemBuilder: (context, index) {
        final job = searchResults[index];
        return JobCardWidget(
          width: width,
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
}
