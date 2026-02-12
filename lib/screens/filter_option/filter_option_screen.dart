import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:jobber_city_app/models/filter_option_model.dart';
import 'package:jobber_city_app/utils/theme/app_colors.dart';

class FilterOptionScreen extends StatefulWidget {
  const FilterOptionScreen({super.key});

  @override
  FilterOptionScreenState createState() => FilterOptionScreenState();
}

class FilterOptionScreenState extends State<FilterOptionScreen> {
  Set<String> selectedIds = {"jl_associate", "jl_mid", "et_full"};
  String selectedWorkTypeId = "wt_onsite";
  RangeValues _currentRangeValues = const RangeValues(5000, 10000);
  final String _selectedLocation = "Cambodia";
  String _salaryPeriod = "per month";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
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
            _buildSalarySection(), // ផ្នែកទីតាំង និងប្រាក់ខែ
            const SizedBox(height: 12),
            // Loop បង្ហាញ Sections ទាំងអស់ពី List របស់អ្នក
            ...filterSections.map((section) => _buildExpansionCard(section)),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomAction(),
    );
  }

  // Widget សម្រាប់ជម្រើសនីមួយៗដែលប្រើ ExpansionTile ធម្មតា
  Widget _buildExpansionCard(FilterSection section) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Card(
        elevation: 0,
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: Color(0xffEEEEEE)),
        ),
        child: Theme(
          data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
          child: ExpansionTile(
            maintainState: true,
            title: Text(
              section.title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            children: section.options.map((option) {
              // បើជាផ្នែក Work Type ឱ្យបង្ហាញ RadioListTile
              if (section.title == "Work Type") {
                return RadioListTile<String>(
                  title: Text(
                    option.label,
                    style: const TextStyle(fontSize: 14),
                  ),
                  activeColor: AppColors.primaryColor,
                  value: option.id,
                  groupValue:
                      selectedWorkTypeId, // តម្លៃដែលកំពុងជ្រើសរើសបច្ចុប្បន្ន
                  onChanged: (String? value) {
                    setState(() {
                      selectedWorkTypeId = value!;
                    });
                  },
                );
              }

              // ក្រៅពីនោះបង្ហាញ CheckboxListTile ធម្មតា
              return CheckboxListTile(
                controlAffinity: ListTileControlAffinity.leading,
                activeColor: AppColors.primaryColor,
                title: Text(option.label, style: const TextStyle(fontSize: 16)),
                value: selectedIds.contains(option.id),
                onChanged: (isChecked) {
                  setState(() {
                    if (isChecked == true) {
                      selectedIds.add(option.id);
                    } else {
                      selectedIds.remove(option.id);
                    }
                  });
                },
              );
            }).toList(),
          ),
        ),
      ),
    );
  }

  Widget _buildSalarySection() {
    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          initiallyExpanded: true,
          title: const Text(
            "Location & Salary",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          childrenPadding: const EdgeInsets.all(16),
          children: [
            TextField(
              readOnly: true,
              decoration: InputDecoration(
                hintText: _selectedLocation,
                hintStyle: const TextStyle(color: Colors.black),
                prefixIcon: const Icon(Icons.location_on, color: Colors.black),
                filled: true,
                fillColor: Colors.grey.shade50,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 20),
            RangeSlider(
              values: _currentRangeValues,
              min: 0,
              max: 50000,
              divisions: 50,
              activeColor: AppColors.primaryColor,
              inactiveColor: Colors.grey.shade300,
              labels: RangeLabels(
                "\$${_currentRangeValues.start.toInt()}k",
                "\$${_currentRangeValues.end.toInt()}k",
              ),
              onChanged: (val) => setState(() => _currentRangeValues = val),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: DropdownButton<String>(
                value: _salaryPeriod,
                isExpanded: true,
                underline: const SizedBox(),
                items: ["per month", "per year"]
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (val) => setState(() => _salaryPeriod = val!),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomAction() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.grey.shade100)),
      ),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton(
              onPressed: () => setState(() => selectedIds.clear()),
              style: OutlinedButton.styleFrom(
                backgroundColor: AppColors.primaryColor.withOpacity(0.05),
                side: BorderSide.none,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
                padding: const EdgeInsets.symmetric(vertical: 15),
              ),
              child: const Text(
                "Reset",
                style: TextStyle(color: AppColors.primaryColor),
              ),
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: ElevatedButton(
              onPressed: () {
                if (kDebugMode) {
                  print("Selected IDs: $selectedIds");
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
                padding: const EdgeInsets.symmetric(vertical: 15),
              ),
              child: const Text("Apply", style: TextStyle(color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }
}
