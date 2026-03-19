import 'package:flutter/material.dart';
import 'package:get/get.dart'; // ✅ Required for .tr
import 'package:jobber_city_app/utils/theme/asset_icon.dart';
import 'package:jobber_city_app/utils/theme/color_screen/volunteering_exper_theme_helper.dart';

class VolunteeringExperScreen extends StatefulWidget {
  const VolunteeringExperScreen({super.key});

  @override
  State<VolunteeringExperScreen> createState() =>
      _VolunteeringExperScreenState();
}

class _VolunteeringExperScreenState extends State<VolunteeringExperScreen> {
  final TextEditingController _courseController = TextEditingController();
  final TextEditingController _roleController = TextEditingController();
  final TextEditingController _schoolController = TextEditingController();
  final TextEditingController _fromDateController = TextEditingController();
  final TextEditingController _toDateController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _websiteLinkController = TextEditingController();

  @override
  void dispose() {
    _courseController.dispose();
    _roleController.dispose();
    _schoolController.dispose();
    _fromDateController.dispose();
    _toDateController.dispose();
    _descriptionController.dispose();
    _websiteLinkController.dispose();
    super.dispose();
  }

  void _clearAllData() {
    setState(() {
      _courseController.clear();
      _roleController.clear();
      _schoolController.clear();
      _fromDateController.clear();
      _toDateController.clear();
      _descriptionController.clear();
      _websiteLinkController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: VolunteeringExperThemeHelper.getScaffoldBg(isDark),
      appBar: AppBar(
        scrolledUnderElevation: 0,
        backgroundColor: VolunteeringExperThemeHelper.getScaffoldBg(isDark),
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: VolunteeringExperThemeHelper.getTitleColor(isDark),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'volunteer_title_screen'.tr, // ✅ Localized
          style: TextStyle(
            color: VolunteeringExperThemeHelper.getTitleColor(isDark),
            fontSize: 20,
            fontWeight: FontWeight.w600,
            height: 1.3, // Vertical spacing for Khmer
          ),
        ),
        actions: [
          GestureDetector(
            onTap: _clearAllData,
            child: Image.asset(AssetIcon.delete, height: 27),
          ),
          const SizedBox(width: 15),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildLabel('volunteer_label_title'.tr, isDark),
                  const SizedBox(height: 10),
                  _buildTextField(
                    'volunteer_label_title'.tr,
                    _courseController,
                  ),
                  const SizedBox(height: 24),
                  _buildLabel('volunteer_label_org'.tr, isDark),
                  const SizedBox(height: 10),
                  _buildTextField('volunteer_label_org'.tr, _schoolController),
                  const SizedBox(height: 24),
                  _buildLabel('volunteer_label_role'.tr, isDark),
                  const SizedBox(height: 10),
                  _buildTextField('volunteer_label_role'.tr, _roleController),
                  const SizedBox(height: 24),
                  _buildFromDateAndTo(),
                  const SizedBox(height: 24),
                  _buildDescription(),
                  const SizedBox(height: 24),
                  _buildLabel('volunteer_label_link'.tr, isDark),
                  const SizedBox(height: 10),
                  _buildTextField(
                    'volunteer_label_link'.tr,
                    _websiteLinkController,
                  ),
                ],
              ),
            ),
          ),
          Container(padding: const EdgeInsets.all(20), child: _buildButton()),
        ],
      ),
    );
  }

  Widget _buildLabel(String text, bool isDark) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 15,
        color: VolunteeringExperThemeHelper.getSubtitleColor(isDark),
        fontWeight: FontWeight.w600,
        height: 1.4,
      ),
    );
  }

  Widget _buildButton() {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: VolunteeringExperThemeHelper.getAccentColor(),
          foregroundColor: Colors.white,
          elevation: 8,
          shadowColor: VolunteeringExperThemeHelper.getAccentColor()
              .withOpacity(0.3),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),
        ),
        onPressed: () {},
        child: Text(
          "save_btn".tr, // ✅ Localized
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            height: 1.4,
          ),
        ),
      ),
    );
  }

  Widget _buildDescription() {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel('volunteer_label_desc'.tr, isDark),
        const SizedBox(height: 8),
        TextField(
          controller: _descriptionController,
          maxLines: 8,
          decoration: InputDecoration(
            filled: true,
            fillColor: VolunteeringExperThemeHelper.getCardBg(isDark),
            hintText: 'hint_desc'.tr, // ✅ Localized
            hintStyle: TextStyle(
              color: VolunteeringExperThemeHelper.getHintColor(isDark),
              fontWeight: FontWeight.w400,
              fontSize: 15,
              height: 1.4,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: BorderSide(
                color: VolunteeringExperThemeHelper.getAccentColor(),
                width: 1.5,
              ),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 16,
            ),
          ),
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: VolunteeringExperThemeHelper.getBodyText(isDark),
            height: 1.5,
          ),
          onChanged: (_) => setState(() {}),
        ),
      ],
    );
  }

  Widget _buildFromDateAndTo() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Row(
      children: [
        Expanded(
          child: _buildDateInputField(
            label: 'volunteer_label_from'.tr,
            controller: _fromDateController,
            enabled: true,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildDateInputField(
            label: 'volunteer_label_to'.tr,
            controller: _toDateController,
            enabled: true,
          ),
        ),
      ],
    );
  }

  Widget _buildDateInputField({
    required String label,
    required TextEditingController controller,
    required bool enabled,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel(label, isDark),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: enabled ? () => _selectDate(context, controller) : null,
          child: AbsorbPointer(
            child: TextField(
              controller: controller,
              enabled: enabled,
              readOnly: true,
              decoration: InputDecoration(
                filled: true,
                fillColor: VolunteeringExperThemeHelper.getCardBg(isDark),
                hintText: 'hint_date'.tr, // ✅ Localized
                hintStyle: TextStyle(
                  color: VolunteeringExperThemeHelper.getHintColor(isDark),
                  fontWeight: FontWeight.w400,
                  fontSize: 15,
                  height: 1.4,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: BorderSide.none,
                ),
                suffixIcon: Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: enabled
                      ? VolunteeringExperThemeHelper.getBodyText(isDark)
                      : VolunteeringExperThemeHelper.getHintColor(isDark),
                ),
              ),
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: enabled
                    ? VolunteeringExperThemeHelper.getBodyText(isDark)
                    : VolunteeringExperThemeHelper.getHintColor(isDark),
                height: 1.4,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _selectDate(
    BuildContext context,
    TextEditingController controller,
  ) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1970),
      lastDate: DateTime(2030),
    );

    if (picked != null) {
      setState(() {
        controller.text = "${_monthName(picked.month)} ${picked.year}";
      });
    }
  }

  String _monthName(int month) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return months[month - 1];
  }

  Widget _buildTextField(String label, TextEditingController controller) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: controller,
          cursorColor: VolunteeringExperThemeHelper.getAccentColor(),
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: VolunteeringExperThemeHelper.getBodyText(isDark),
            height: 1.4,
          ),
          decoration: InputDecoration(
            filled: true,
            fillColor: VolunteeringExperThemeHelper.getCardBg(isDark),
            hintText: 'hint_enter_field'.trParams({
              'field': label,
            }), // ✅ Localized Dynamic Hint
            hintStyle: TextStyle(
              color: VolunteeringExperThemeHelper.getHintColor(isDark),
              fontWeight: FontWeight.w400,
              fontSize: 15,
              height: 1.4,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: BorderSide(
                color: VolunteeringExperThemeHelper.getAccentColor(),
                width: 1.5,
              ),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 16,
            ),
          ),
          onChanged: (_) => setState(() {}),
        ),
      ],
    );
  }
}
