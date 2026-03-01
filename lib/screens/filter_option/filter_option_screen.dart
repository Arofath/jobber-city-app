import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jobber_city_app/controllers/filter_controller.dart';
import 'package:jobber_city_app/utils/theme/app_colors.dart';

import '../../controllers/city_controller.dart';

class FilterOptionScreen extends StatefulWidget {
  const FilterOptionScreen({super.key});

  @override
  State<FilterOptionScreen> createState() => _FilterOptionScreenState();
}

class _FilterOptionScreenState extends State<FilterOptionScreen> {
  // ១. ផ្លាស់ទី Get.put មកប្រកាសនៅទីនេះ (Level Class) ដើម្បីកុំឱ្យវាកើតឡើងវិញពេល Rebuild
  final cityController = Get.put(CityController());
  final controller = Get.put(FilterController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        scrolledUnderElevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.close, color: Colors.black),
        ),
        title: const Text(
          "Filter Options",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        elevation: 0,
        backgroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildSalarySection(context, controller),
            const SizedBox(height: 12),
            // ២. បន្ថែម "All" ទៅក្នុងជម្រើស Work Type
            _buildDynamicSection("Work Type", [
              "All",
              "Onsite",
              "Remote",
            ], controller),
            _buildDynamicSection(
              "Job Level",
              controller.dynamicJobLevels,
              controller,
            ),
            _buildDynamicSection(
              "Employment Type",
              controller.dynamicEmploymentTypes,
              controller,
            ),
            _buildDynamicSection(
              "Experience",
              controller.dynamicJobExperiences,
              controller,
            ),
            _buildDynamicSection(
              "Education",
              controller.dynamicEducations,
              controller,
            ),
            _buildDynamicSection(
              "Job Function",
              controller.dynamicJobFunctions,
              controller,
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomAction(controller),
    );
  }

  // អនុគមន៍ _buildDynamicSection ទុកដូចដើមគ្មានកែប្រែ
  Widget _buildDynamicSection(
    String title,
    List<String> options,
    FilterController controller,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Card(
        elevation: 0,
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: Color(0xffEEEEEE)),
        ),
        child: Theme(
          data: ThemeData().copyWith(dividerColor: Colors.transparent),
          child: ExpansionTile(
            maintainState: true,
            title: Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            children: options.map((option) {
              return Obx(
                () => CheckboxListTile(
                  controlAffinity: ListTileControlAffinity.leading,
                  activeColor: const Color(0xFF246AFD),
                  title: Text(option, style: const TextStyle(fontSize: 16)),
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

  // អនុគមន៍ _buildSalarySection ទុកដូចដើមគ្មានកែប្រែ
  Widget _buildSalarySection(
    BuildContext context,
    FilterController controller,
  ) {
    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: Theme(
        data: ThemeData().copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          initiallyExpanded: true,
          title: const Text(
            "Location & Salary",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          childrenPadding: const EdgeInsets.symmetric(horizontal: 16),
          children: [
            _buildLocationPicker(context, controller),
            const SizedBox(height: 10),
            const Divider(),
            ...controller.salaryOptions.map((option) {
              return Obx(
                () => RadioListTile<String>(
                  title: Text(
                    option['label'],
                    style: const TextStyle(fontSize: 16),
                  ),
                  value: option['label'],
                  groupValue: controller.selectedSalaryOption.value,
                  activeColor: const Color(0xFF246AFD),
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

  // ប៊ូតុង Reset & Apply
  Widget _buildBottomAction(FilterController controller) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: AppColors.primaryColor),
              ),
              onPressed: controller.resetFilters,
              child: const Text("Reset", style: TextStyle(color: Colors.black)),
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: ElevatedButton(
              onPressed: () {
                // ៣. បញ្ជូនតែ ៣ Key នេះទៅបានហើយ ព្រោះ Onsite/Remote វាចូលទៅក្នុង selectedIds បាត់ហើយ
                Get.back(
                  result: {
                    "province": controller.currentLocation.value,
                    "salaryLabel": controller.selectedSalaryOption.value,
                    "selectedIds": controller.selectedIds.toSet(),
                  },
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF246AFD),
              ),
              child: const Text("Apply", style: TextStyle(color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }

  // អនុគមន៍ _buildLocationPicker ទុកដូចដើមគ្មានកែប្រែ
  Widget _buildLocationPicker(
    BuildContext context,
    FilterController controller,
  ) {
    return InkWell(
      onTap: () => _showLocationBottomSheet(context, controller),
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.grey.shade50,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            const Icon(Icons.location_on),
            const SizedBox(width: 10),
            Obx(
              () => Text(
                controller.currentLocation.value,
                style: const TextStyle(color: Colors.black),
              ),
            ),
            const Spacer(),
            const Icon(Icons.keyboard_arrow_down, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  // អនុគមន៍ _showLocationBottomSheet ទុកដូចដើមគ្មានកែប្រែ
  void _showLocationBottomSheet(
    BuildContext context,
    FilterController controller,
  ) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.7,
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const Text(
                "Select Province",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const Divider(),
              Expanded(
                child: ListView.builder(
                  itemCount: cityController.provinces.length,
                  itemBuilder: (context, index) {
                    final provinceName = cityController.provinces[index];
                    return Obx(() {
                      final isSelected =
                          controller.currentLocation.value == provinceName;
                      return ListTile(
                        leading: Icon(
                          Icons.location_city,
                          color: isSelected
                              ? const Color(0xFF246AFD)
                              : Colors.grey,
                        ),
                        title: Text(
                          provinceName,
                          style: TextStyle(
                            color: isSelected
                                ? const Color(0xFF246AFD)
                                : Colors.black,
                            fontWeight: isSelected
                                ? FontWeight.bold
                                : FontWeight.normal,
                          ),
                        ),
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
