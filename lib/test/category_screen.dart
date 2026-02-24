import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jobber_city_app/controllers/category_controller.dart';
import 'package:jobber_city_app/data/job_data/job_list.dart';
import 'package:jobber_city_app/models/job_model.dart';
import 'package:jobber_city_app/utils/theme/app_colors.dart';

class CategoryTestScreen extends StatefulWidget {
  const CategoryTestScreen({super.key});

  @override
  State<CategoryTestScreen> createState() => _CategoryTestScreenState();
}

class _CategoryTestScreenState extends State<CategoryTestScreen> {
  late List<JobModel> allJobs;
  final categoryController = Get.put(CategoryController());

  String selectedCategory = "All";
  // ក្នុង State នៃ Widget របស់អ្នក
  List<String> selectedCategories =
      []; // ប្រើ List ជំនួស String ដើម្បីរើសបានច្រើន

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
    return Scaffold(
      body: SafeArea(
        child: Padding(
          //padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              children: [
                _buildCategory(),
                const SizedBox(height: 10),
                ListView.builder(
                  itemCount: categories.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: Colors.blue.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFF246AFD)),
                      ),
                      child: categories.isEmpty
                          ? const Text(
                              "❌ រកមិនឃើញ Category ទេ (បញ្ជីទទេ)",
                              style: TextStyle(
                                color: Colors.red,
                                fontWeight: FontWeight.bold,
                              ),
                            )
                          : Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: categories.map((cat) {
                                return Chip(
                                  label: Text(cat),
                                  backgroundColor: Colors.white,
                                  side: const BorderSide(
                                    color: Color(0xFF246AFD),
                                  ),
                                );
                              }).toList(),
                            ),
                    );
                  },
                ),
                Text("With Controller"),
                _buildCategory2(),
              ],
            ),
          ),
        ),
      ),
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

  SizedBox _buildCategory2() {
    return SizedBox(
      height: 40,
      child: Obx(() {
        return ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: categoryController.categories.length,
          itemBuilder: (context, index) {
            String category = categoryController.categories[index];

            // ឆែកមើលថា តើ Category នេះស្ថិតក្នុងបញ្ជីដែលបានរើសឬនៅ
            bool isSelected = selectedCategories.contains(category);

            return GestureDetector(
              onTap: () {
                setState(() {
                  if (isSelected) {
                    selectedCategories.remove(category); // បើមានហើយ គឺដកចេញវិញ
                  } else {
                    // កំណត់ឱ្យរើសបានត្រឹមតែ ៥ (ស្រដៀងនឹង SelectExpertiseScreen)
                    if (selectedCategories.length < 5) {
                      selectedCategories.add(category);
                    } else {
                      Get.snackbar(
                        "Reached Limit",
                        "You can select up to 5 categories",
                      );
                    }
                  }
                });
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.only(right: 8),
                padding: const EdgeInsets.symmetric(horizontal: 15),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primaryColor : Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.primaryColor),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // បន្ថែមរូប Checkbox Icon
                    Icon(
                      isSelected
                          ? Icons.check_box
                          : Icons.check_box_outline_blank,
                      size: 20,
                      color: isSelected ? Colors.white : AppColors.primaryColor,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      category,
                      style: TextStyle(
                        color: isSelected
                            ? Colors.white
                            : AppColors.primaryColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
