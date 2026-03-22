// lib/screens/filter_option/filter_option_screen.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jobber_city_app/controllers/filter_controller.dart';

import '../../controllers/city_controller.dart';

class FilterOptionScreen extends StatefulWidget {
  const FilterOptionScreen({super.key});

  @override
  State<FilterOptionScreen> createState() => _FilterOptionScreenState();
}

class _FilterOptionScreenState extends State<FilterOptionScreen> {
  final cityController = Get.put(CityController());
  final controller = Get.put(FilterController());

  @override
  Widget build(BuildContext context) {
    final isDark =
        Theme.of(context).brightness == Brightness.dark; // 🌟 ឆែកពន្លឺ
    final primaryColor = Theme.of(context).primaryColor;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor, // 🌟
      appBar: AppBar(
        scrolledUnderElevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(
            Icons.close_rounded,
            color: Theme.of(context).iconTheme.color, // 🌟
          ),
        ),
        title: Text(
          "Filter Options",
          style: TextStyle(
            color: Theme.of(context).textTheme.titleLarge?.color, // 🌟
            fontWeight: FontWeight.bold,
          ),
        ),
        elevation: 0,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor, // 🌟
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildSalarySection(context, controller, isDark), // 🌟
            const SizedBox(height: 12),
            _buildDynamicSection(
              "Work Type",
              ["All", "Onsite", "Remote"],
              controller,
              isDark,
            ), // 🌟
            _buildDynamicSection(
              "Job Level",
              controller.dynamicJobLevels,
              controller,
              isDark,
            ),
            _buildDynamicSection(
              "Employment Type",
              controller.dynamicEmploymentTypes,
              controller,
              isDark,
            ),
            _buildDynamicSection(
              "Experience",
              controller.dynamicJobExperiences,
              controller,
              isDark,
            ),
            _buildDynamicSection(
              "Education",
              controller.dynamicEducations,
              controller,
              isDark,
            ),
            _buildDynamicSection(
              "Job Function",
              controller.dynamicJobFunctions,
              controller,
              isDark,
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomAction(
        controller,
        primaryColor,
        isDark,
      ), // 🌟
    );
  }

  Widget _buildDynamicSection(
    String title,
    List<String> options,
    FilterController controller,
    bool isDark, // 🌟
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Card(
        elevation: 0,
        color: Theme.of(context).cardColor, // 🌟
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color: isDark ? Colors.white10 : const Color(0xffEEEEEE),
          ), // 🌟
        ),
        child: Theme(
          data: Theme.of(context).copyWith(
            dividerColor: Colors.transparent,
          ), // 🌟 រក្សា Theme ចាស់ ហើយលាក់បន្ទាត់
          child: ExpansionTile(
            maintainState: true,
            iconColor: Theme.of(context).primaryColor, // 🌟 ពណ៌សញ្ញាព្រួញពេលបើក
            collapsedIconColor: Theme.of(
              context,
            ).hintColor, // 🌟 ពណ៌សញ្ញាព្រួញពេលបិទ
            title: Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: Theme.of(context).textTheme.titleLarge?.color, // 🌟
              ),
            ),
            children: options.map((option) {
              return Obx(
                () => CheckboxListTile(
                  controlAffinity: ListTileControlAffinity.leading,
                  activeColor: Theme.of(context).primaryColor, // 🌟
                  checkColor: Colors.white, // 🌟 ពណ៌សញ្ញាគ្រីសខាងក្នុង
                  title: Text(
                    option,
                    style: TextStyle(
                      fontSize: 16,
                      color: Theme.of(context).textTheme.bodyLarge?.color, // 🌟
                    ),
                  ),
                  value: controller.selectedIds.contains(option),
                  onChanged: (val) => controller.toggleSelection(option),
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }

  Widget _buildSalarySection(
    BuildContext context,
    FilterController controller,
    bool isDark, // 🌟
  ) {
    return Card(
      elevation: 0,
      color: Theme.of(context).cardColor, // 🌟
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: isDark ? Colors.white10 : Colors.grey.shade200,
        ), // 🌟
      ),
      child: Theme(
        data: Theme.of(
          context,
        ).copyWith(dividerColor: Colors.transparent), // 🌟
        child: ExpansionTile(
          initiallyExpanded: true,
          iconColor: Theme.of(context).primaryColor,
          collapsedIconColor: Theme.of(context).hintColor,
          title: Text(
            "Location & Salary",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
              color: Theme.of(context).textTheme.titleLarge?.color, // 🌟
            ),
          ),
          childrenPadding: const EdgeInsets.symmetric(horizontal: 16),
          children: [
            _buildLocationPicker(context, controller, isDark), // 🌟
            const SizedBox(height: 10),
            Divider(
              color: Theme.of(
                context,
              ).dividerColor.withOpacity(isDark ? 0.1 : 0.5),
            ), // 🌟
            ...controller.salaryOptions.map((option) {
              return Obx(
                () => RadioListTile<String>(
                  title: Text(
                    option['label'],
                    style: TextStyle(
                      fontSize: 16,
                      color: Theme.of(context).textTheme.bodyLarge?.color, // 🌟
                    ),
                  ),
                  value: option['label'],
                  groupValue: controller.selectedSalaryOption.value,
                  activeColor: Theme.of(context).primaryColor, // 🌟
                  onChanged: (val) {
                    controller.selectedSalaryOption.value = val!;
                  },
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomAction(
    FilterController controller,
    Color primaryColor,
    bool isDark,
  ) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        20,
        20,
        20,
        MediaQuery.of(context).padding.bottom + 20,
      ),
      decoration: BoxDecoration(
        color: Theme.of(
          context,
        ).scaffoldBackgroundColor, // 🌟 បិទមិនឲ្យធ្លុះពណ៌ពីខាងក្រោម
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(
              isDark ? 0.4 : 0.05,
            ), // 🌟 ស្រមោលស្តើងៗ
            blurRadius: 10,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: primaryColor), // 🌟
                padding: const EdgeInsets.symmetric(
                  vertical: 14,
                ), // 🌟 សម្រួលកម្ពស់ប៊ូតុង
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: controller.resetFilters,
              child: Text(
                "Reset",
                style: TextStyle(
                  color: isDark ? Colors.blue[300] : primaryColor, // 🌟
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: ElevatedButton(
              onPressed: () {
                Get.back(
                  result: {
                    "province": controller.currentLocation.value,
                    "salaryLabel": controller.selectedSalaryOption.value,
                    "selectedIds": controller.selectedIds.toSet(),
                  },
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor, // 🌟
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                "Apply",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLocationPicker(
    BuildContext context,
    FilterController controller,
    bool isDark, // 🌟
  ) {
    return InkWell(
      onTap: () => _showLocationBottomSheet(context, controller, isDark), // 🌟
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: isDark
              ? Theme.of(context).dividerColor.withOpacity(0.05)
              : Colors.grey.shade50, // 🌟
          borderRadius: BorderRadius.circular(12),
          border: isDark ? Border.all(color: Colors.white10) : null, // 🌟
        ),
        child: Row(
          children: [
            Icon(
              Icons.location_on_rounded,
              color: Theme.of(context).hintColor,
            ), // 🌟
            const SizedBox(width: 10),
            Expanded(
              child: Obx(
                () => Text(
                  controller.currentLocation.value,
                  style: TextStyle(
                    color: Theme.of(context).textTheme.bodyLarge?.color, // 🌟
                    fontSize: 15,
                  ),
                ),
              ),
            ),
            Icon(
              Icons.keyboard_arrow_down_rounded,
              color: Theme.of(context).hintColor,
            ), // 🌟
          ],
        ),
      ),
    );
  }

  void _showLocationBottomSheet(
    BuildContext context,
    FilterController controller,
    bool isDark, // 🌟
  ) {
    final primaryColor = Theme.of(context).primaryColor;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(
        context,
      ).cardColor, // 🌟 ប្តូរពណ៌ Background បាត
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.7,
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: Theme.of(context).dividerColor,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Text(
                "Select Province",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).textTheme.titleLarge?.color, // 🌟
                ),
              ),
              const SizedBox(height: 10),
              Divider(
                color: Theme.of(
                  context,
                ).dividerColor.withOpacity(isDark ? 0.1 : 0.5),
              ), // 🌟
              Expanded(
                child: ListView.builder(
                  physics: const BouncingScrollPhysics(),
                  itemCount: cityController.provinces.length,
                  itemBuilder: (context, index) {
                    final provinceName = cityController.provinces[index];
                    return Obx(() {
                      final isSelected =
                          controller.currentLocation.value == provinceName;
                      return ListTile(
                        leading: Icon(
                          Icons.location_city_rounded,
                          color: isSelected
                              ? primaryColor
                              : Theme.of(context).hintColor, // 🌟
                        ),
                        title: Text(
                          provinceName,
                          style: TextStyle(
                            color: isSelected
                                ? (isDark ? Colors.blue[300] : primaryColor)
                                : Theme.of(
                                    context,
                                  ).textTheme.bodyLarge?.color, // 🌟
                            fontWeight: isSelected
                                ? FontWeight.bold
                                : FontWeight.normal,
                          ),
                        ),
                        trailing: isSelected
                            ? Icon(
                                Icons.check_rounded,
                                color: isDark ? Colors.blue[300] : primaryColor,
                              ) // 🌟
                            : null,
                        onTap: () {
                          controller.currentLocation.value = provinceName;
                          Navigator.pop(context);
                        },
                      );
                    });
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
