import 'package:flutter/material.dart';
import 'package:get/get.dart'; // ✅ Required for .tr
import 'package:jobber_city_app/controllers/filter_controller.dart';
import 'package:jobber_city_app/utils/theme/app_colors.dart';
import '../../controllers/city_controller.dart';

class FilterOptionScreen extends StatefulWidget {
  const FilterOptionScreen({super.key});

  @override
  State<FilterOptionScreen> createState() => _FilterOptionScreenState();
}

class _FilterOptionScreenState extends State<FilterOptionScreen> {
  final cityController = Get.put(CityController());
  final controller = Get.put(FilterController());

  static const Color _accent = Color(0xFF246AFD);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final scaffoldBg = isDark ? const Color(0xFF0F1014) : Colors.white;
    final appBarBg = isDark ? const Color(0xFF0F1014) : Colors.white;
    final titleColor = isDark ? const Color(0xFFEDF0FF) : Colors.black;
    final closeColor = isDark ? const Color(0xFFEDF0FF) : Colors.black;
    final divider = isDark ? const Color(0xFF1E2130) : const Color(0xFFEEEEEE);

    return Scaffold(
      backgroundColor: scaffoldBg,
      appBar: AppBar(
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(Icons.close, color: closeColor),
        ),
        title: Text(
          'filter_options_title'.tr, // ✅ Localized
          style: TextStyle(
            color: titleColor,
            fontWeight: FontWeight.bold,
            height: 1.3,
          ),
        ),
        elevation: 0,
        backgroundColor: appBarBg,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(0.5),
          child: Container(height: 0.5, color: divider),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildSalarySection(context, controller, isDark),
            const SizedBox(height: 12),
            _buildDynamicSection(
              'work_type_title'.tr, // ✅ Localized
              ['All', 'Onsite', 'Remote'],
              controller,
              isDark,
            ),
            _buildDynamicSection(
              'job_level_title'.tr, // ✅ Localized
              controller.dynamicJobLevels,
              controller,
              isDark,
            ),
            _buildDynamicSection(
              'emp_type_title'.tr, // ✅ Localized
              controller.dynamicEmploymentTypes,
              controller,
              isDark,
            ),
            _buildDynamicSection(
              'experience_title'.tr, // ✅ Localized
              controller.dynamicJobExperiences,
              controller,
              isDark,
            ),
            _buildDynamicSection(
              'education_title'.tr, // ✅ Localized
              controller.dynamicEducations,
              controller,
              isDark,
            ),
            _buildDynamicSection(
              'job_function_title'.tr, // ✅ Localized
              controller.dynamicJobFunctions,
              controller,
              isDark,
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomAction(controller, isDark),
    );
  }

  // ── Dynamic section ───────────────────────────────────────
  Widget _buildDynamicSection(
    String title,
    List<String> options,
    FilterController controller,
    bool isDark,
  ) {
    final cardBg = isDark ? const Color(0xFF16181E) : Colors.white;
    final cardBorder = isDark
        ? const Color(0xFF252836)
        : const Color(0xFFEEEEEE);
    final titleCol = isDark ? const Color(0xFFEDF0FF) : Colors.black;
    final optionCol = isDark ? const Color(0xFFB0BAD4) : Colors.black87;
    final iconCol = isDark ? const Color(0xFF8B93B0) : Colors.black54;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Card(
        elevation: 0,
        color: cardBg,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: cardBorder, width: 0.75),
        ),
        child: Theme(
          data: Theme.of(context).copyWith(
            dividerColor: isDark ? const Color(0xFF1E2130) : Colors.transparent,
          ),
          child: ExpansionTile(
            maintainState: true,
            iconColor: iconCol,
            collapsedIconColor: iconCol,
            title: Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: titleCol,
                height: 1.3,
              ),
            ),
            children: options.map((option) {
              return Obx(
                () => CheckboxListTile(
                  controlAffinity: ListTileControlAffinity.leading,
                  activeColor: _accent,
                  checkColor: Colors.white,
                  title: Text(
                    option
                        .toString()
                        .tr, // ✅ Fix applied: Safe translation for dynamics
                    style: TextStyle(
                      fontSize: 16,
                      color: optionCol,
                      height: 1.4,
                    ),
                  ),
                  value: controller.selectedIds.contains(option),
                  onChanged: (_) => controller.toggleSelection(option),
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }

  // ── Salary + Location section ─────────────────────────────
  Widget _buildSalarySection(
    BuildContext context,
    FilterController controller,
    bool isDark,
  ) {
    final cardBg = isDark ? const Color(0xFF16181E) : Colors.white;
    final cardBorder = isDark ? const Color(0xFF252836) : Colors.grey.shade200;
    final titleCol = isDark ? const Color(0xFFEDF0FF) : Colors.black;
    final optionCol = isDark ? const Color(0xFFB0BAD4) : Colors.black87;
    final iconCol = isDark ? const Color(0xFF8B93B0) : Colors.black54;
    final dividerCol = isDark ? const Color(0xFF1E2130) : Colors.grey.shade300;

    return Card(
      elevation: 0,
      color: cardBg,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: cardBorder, width: 0.75),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(
          dividerColor: isDark ? const Color(0xFF1E2130) : Colors.transparent,
        ),
        child: ExpansionTile(
          initiallyExpanded: true,
          iconColor: iconCol,
          collapsedIconColor: iconCol,
          title: Text(
            'loc_salary_title'.tr, // ✅ Localized
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
              color: titleCol,
              height: 1.3,
            ),
          ),
          childrenPadding: const EdgeInsets.symmetric(horizontal: 16),
          children: [
            _buildLocationPicker(context, controller, isDark),
            const SizedBox(height: 10),
            Divider(color: dividerCol),
            ...controller.salaryOptions.map((option) {
              return Obx(
                () => RadioListTile<String>(
                  title: Text(
                    option['label']
                        .toString()
                        .tr, // ✅ Fix applied: Safe translation for map items
                    style: TextStyle(
                      fontSize: 16,
                      color: optionCol,
                      height: 1.4,
                    ),
                  ),
                  value: option['label']!,
                  groupValue: controller.selectedSalaryOption.value,
                  activeColor: _accent,
                  onChanged: (val) =>
                      controller.selectedSalaryOption.value = val!,
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  // ── Bottom bar ────────────────────────────────────────────
  Widget _buildBottomAction(FilterController controller, bool isDark) {
    final barBg = isDark ? const Color(0xFF0F1014) : Colors.white;
    final barBorder = isDark ? const Color(0xFF1E2130) : Colors.transparent;
    final shadowCol = Colors.black.withOpacity(isDark ? 0.35 : 0.06);
    final resetText = isDark ? const Color(0xFFEDF0FF) : Colors.black;

    return Container(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
      decoration: BoxDecoration(
        color: barBg,
        border: Border(top: BorderSide(color: barBorder, width: 0.75)),
        boxShadow: [
          BoxShadow(
            color: shadowCol,
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: _accent),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: controller.resetFilters,
              child: Text(
                'reset_btn'.tr, // ✅ Localized
                style: TextStyle(
                  color: resetText,
                  fontWeight: FontWeight.w600,
                  height: 1.4,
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
                    'province': controller.currentLocation.value,
                    'salaryLabel': controller.selectedSalaryOption.value,
                    'selectedIds': controller.selectedIds.toSet(),
                  },
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: _accent,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 0,
              ),
              child: Text(
                'apply_btn'.tr, // ✅ Localized
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  height: 1.4,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Location picker ───────────────────────────────────────
  Widget _buildLocationPicker(
    BuildContext context,
    FilterController controller,
    bool isDark,
  ) {
    final pickerBg = isDark ? const Color(0xFF1C1F2A) : Colors.grey.shade50;
    final textCol = isDark ? const Color(0xFFEDF0FF) : Colors.black;
    final arrowCol = isDark ? const Color(0xFF5A6285) : Colors.grey;

    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () => _showLocationBottomSheet(context, controller, isDark),
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: pickerBg,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            const Icon(Icons.location_on, color: _accent),
            const SizedBox(width: 10),
            Obx(
              () => Text(
                controller
                    .currentLocation
                    .value
                    .tr, // ✅ Localized dynamic location
                style: TextStyle(
                  color: textCol,
                  fontWeight: FontWeight.w500,
                  height: 1.4,
                ),
              ),
            ),
            const Spacer(),
            Icon(Icons.keyboard_arrow_down, color: arrowCol),
          ],
        ),
      ),
    );
  }

  // ── Location bottom sheet ─────────────────────────────────
  void _showLocationBottomSheet(
    BuildContext context,
    FilterController controller,
    bool isDark,
  ) {
    final sheetBg = isDark ? const Color(0xFF16181E) : Colors.white;
    final headingCol = isDark ? const Color(0xFFEDF0FF) : Colors.black;
    final dividerCol = isDark ? const Color(0xFF1E2130) : Colors.grey.shade300;
    final inactiveIcon = isDark ? const Color(0xFF8B93B0) : Colors.grey;
    final inactiveText = isDark ? const Color(0xFFB0BAD4) : Colors.black;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: sheetBg,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.7,
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Text(
                'select_province_title'.tr, // ✅ Localized
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: headingCol,
                  height: 1.3,
                ),
              ),
              Divider(color: dividerCol),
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
                          Icons.location_city,
                          color: isSelected ? _accent : inactiveIcon,
                        ),
                        title: Text(
                          provinceName
                              .toString()
                              .tr, // ✅ Fix applied: Safe translation for dynamic provinces
                          style: TextStyle(
                            color: isSelected ? _accent : inactiveText,
                            fontWeight: isSelected
                                ? FontWeight.bold
                                : FontWeight.normal,
                            height: 1.4,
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
