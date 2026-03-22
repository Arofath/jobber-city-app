// lib/screens/search_screen.dart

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
    // 🌟 ឆែកមើលពន្លឺ (Brightness) ថាជា Dark Mode ឬ Light Mode
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(
        context,
      ).scaffoldBackgroundColor, // 🌟 ប្តូរពណ៌ Background តាម Theme
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              const SizedBox(height: 10), // បន្ថែមគម្លាតពីលើបន្តិច
              Row(
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(
                        right: 8.0,
                        top: 8.0,
                        bottom: 8.0,
                      ),
                      child: Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: Theme.of(
                          context,
                        ).iconTheme.color, // 🌟 ប្តូរពណ៌ Icon តាម Theme
                        size: 20,
                      ),
                    ),
                  ),
                  const SizedBox(width: 5),
                  Expanded(
                    child: _buildSearchBar(
                      controller: searchCtrl,
                      onChanged: _onSearchChanged,
                      isDark: isDark, // 🌟 បោះ isDark ទៅឲ្យ SearchBar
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
                        color: Theme.of(
                          context,
                        ).textTheme.titleLarge?.color, // 🌟 ប្តូរពណ៌អក្សរ
                      ),
                    ),
                    _buildTransfer(isDark), // 🌟 បោះ isDark ទៅឲ្យ Filter Menu
                  ],
                ),
              const SizedBox(height: 10),
              Expanded(
                child: _buildBody(width, isDark),
              ), // 🌟 បោះ isDark ទៅទីនេះដែរ
            ],
          ),
        ),
      ),
    );
  }

  PopupMenuButton<String> _buildTransfer(bool isDark) {
    return PopupMenuButton<String>(
      icon: Image.asset(
        AssetIcon.transfer,
        height: 20,
        color: isDark
            ? Colors.blue[300]
            : Theme.of(context).primaryColor, // 🌟 សម្រួលពណ៌ Icon
      ),
      color: Theme.of(context).cardColor, // 🌟 ប្តូរពណ៌ផ្ទៃ PopupMenu
      surfaceTintColor: Colors.transparent, // ដកពណ៌ស្រមោលរំខានរបស់ Material 3
      onSelected: (String value) {
        setState(() {
          selectedSort = value;
          // បញ្ជាក់៖ អ្នកអាចហៅ API ដើម្បី Sort ទិន្នន័យនៅទីនេះ
        });
      },
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: isDark
            ? const BorderSide(color: Colors.white10)
            : BorderSide.none, // 🌟 បន្ថែមបន្ទាត់ស៊ុមពេល Dark Mode
      ),
      itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
        _buildPopupItem("Alphabetical (A to Z)", isDark),
        const PopupMenuDivider(),
        _buildPopupItem("Most Relevant", isDark),
        const PopupMenuDivider(),
        _buildPopupItem("Highest Salary", isDark),
        const PopupMenuDivider(),
        _buildPopupItem("Newly Posted", isDark),
        const PopupMenuDivider(),
        _buildPopupItem("Ending Soon", isDark),
      ],
    );
  }

  PopupMenuItem<String> _buildPopupItem(String title, bool isDark) {
    final isSelected = selectedSort == title;

    return PopupMenuItem<String>(
      value: title,
      child: Text(
        title,
        style: TextStyle(
          fontSize: 14,
          fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
          color: isSelected
              ? (isDark
                    ? Colors.blue[300]
                    : Theme.of(context).primaryColor) // បន្លិចអក្សរដែលបានរើស
              : Theme.of(
                  context,
                ).textTheme.bodyMedium?.color, // 🌟 ប្តូរពណ៌អក្សរធម្មតា
        ),
      ),
    );
  }

  Widget _buildBody(double width, bool isDark) {
    if (isLoading) {
      return Center(
        child: Lottie.asset('assets/lotties/Circle-Load.json', height: 100),
      );
    }

    if (searchQuery.isNotEmpty && searchResults.isEmpty) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.search_off_rounded,
            size: 80,
            color: Theme.of(context).hintColor.withOpacity(0.3), // 🌟
          ),
          const SizedBox(height: 16),
          Text(
            "Not Found",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).textTheme.titleLarge?.color, // 🌟
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "Sorry, we couldn't find any jobs for '$searchQuery'",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Theme.of(context).hintColor, // 🌟
            ),
          ),
        ],
      );
    }

    if (searchQuery.isEmpty) {
      return Center(
        child: Text(
          "Type something to search jobs",
          style: TextStyle(color: Theme.of(context).hintColor), // 🌟
        ),
      );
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
    required bool isDark, // 🌟 ទទួលយកអថេរ isDark
    VoidCallback? onClear,
  }) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      keyboardType: TextInputType.webSearch,
      style: TextStyle(
        color: Theme.of(
          context,
        ).textTheme.bodyLarge?.color, // 🌟 ប្តូរពណ៌អក្សរវាយបញ្ចូល
      ),
      decoration: InputDecoration(
        hintText: 'Search for jobs or companies',
        hintStyle: TextStyle(
          color: Theme.of(context).hintColor.withOpacity(0.6),
        ), // 🌟
        prefixIcon: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Image.asset(
            AssetIcon.search,
            height: 20,
            color: Theme.of(context).hintColor, // 🌟 ប្តូរពណ៌ Icon Search
          ),
        ),
        suffixIcon: controller.text.isNotEmpty
            ? IconButton(
                icon: Icon(
                  Icons.clear_rounded,
                  color: isDark
                      ? Colors.blue[300]
                      : Theme.of(context).primaryColor, // 🌟
                  size: 20,
                ),
                onPressed: onClear,
              )
            : Padding(
                padding: const EdgeInsets.all(12.0),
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
                    color: isDark
                        ? Colors.blue[300]
                        : Theme.of(context).primaryColor, // 🌟
                  ),
                ),
              ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        filled: true,
        // 🌟 ប្តូរពណ៌ Background ប្រអប់ Search ពេល Dark Mode ឲ្យដូចនឹង Screen ផ្សេង
        fillColor: isDark
            ? Theme.of(context).dividerColor.withOpacity(0.05)
            : AppColors.textfieldfillcolor,
        contentPadding: const EdgeInsets.symmetric(vertical: 0),
      ),
    );
  }
}
