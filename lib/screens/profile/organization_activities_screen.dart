import 'package:flutter/material.dart';
import 'package:get/get.dart'; // ✅ Required for .tr
import 'package:jobber_city_app/utils/theme/asset_icon.dart';
import 'package:jobber_city_app/utils/theme/color_screen/organization_activities_theme_helper.dart';

class OrganizationActivitiesScreen extends StatefulWidget {
  const OrganizationActivitiesScreen({super.key});

  @override
  State<OrganizationActivitiesScreen> createState() =>
      _OrganizationActivitiesScreenState();
}

class _OrganizationActivitiesScreenState
    extends State<OrganizationActivitiesScreen> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _organizationController = TextEditingController();
  final TextEditingController _fromDateController = TextEditingController();
  final TextEditingController _toDateController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  bool _doesNotExpire = false;

  @override
  void dispose() {
    _titleController.dispose();
    _organizationController.dispose();
    _fromDateController.dispose();
    _toDateController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: OrganizationActivitiesThemeHelper.getScaffoldBg(isDark),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: OrganizationActivitiesThemeHelper.getScaffoldBg(
          isDark,
        ),
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: OrganizationActivitiesThemeHelper.getTitleColor(isDark),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'org_act_title'.tr, // ✅ Localized
          style: TextStyle(
            color: OrganizationActivitiesThemeHelper.getTitleColor(isDark),
            fontSize: 22,
            fontWeight: FontWeight.w600,
            height: 1.3, // Typography fix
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
                  _buildTextField('org_label'.tr, _titleController),
                  const SizedBox(height: 20),
                  _buildTextField('role_label'.tr, _organizationController),
                  const SizedBox(height: 20),
                  _buildFromDateAndTo(),
                  const SizedBox(height: 24),
                  _buildDoesNotExpireCheckbox(),
                  const SizedBox(height: 24),
                  _buildDescription(),
                ],
              ),
            ),
          ),
          Container(padding: const EdgeInsets.all(20), child: _buildButton()),
        ],
      ),
    );
  }

  Widget _buildDescription() {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'description_label'.tr, // ✅ Localized
          style: TextStyle(
            fontSize: 15,
            color: OrganizationActivitiesThemeHelper.getSubtitleColor(isDark),
            fontWeight: FontWeight.w600,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _descriptionController,
          maxLines: 8,
          decoration: InputDecoration(
            filled: true,
            fillColor: OrganizationActivitiesThemeHelper.getCardBg(isDark),
            hintText: 'hint_desc'.tr, // ✅ Localized
            hintStyle: TextStyle(
              color: OrganizationActivitiesThemeHelper.getHintColor(isDark),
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
                color: OrganizationActivitiesThemeHelper.getAccentColor(),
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
            color: OrganizationActivitiesThemeHelper.getBodyText(isDark),
            height: 1.4,
          ),
          onChanged: (_) => setState(() {}),
        ),
      ],
    );
  }

  Widget _buildButton() {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: OrganizationActivitiesThemeHelper.getAccentColor(),
          foregroundColor: Colors.white,
          elevation: 8,
          shadowColor: OrganizationActivitiesThemeHelper.getAccentColor()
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

  Widget _buildDoesNotExpireCheckbox() {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Checkbox(
          value: _doesNotExpire,
          activeColor: OrganizationActivitiesThemeHelper.getCheckboxColor(
            isDark,
          ),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
          onChanged: (bool? value) {
            setState(() {
              _doesNotExpire = value ?? false;
              if (_doesNotExpire) _toDateController.clear();
            });
          },
        ),
        const SizedBox(width: 2),
        Expanded(
          child: Text(
            'still_member_label'.tr, // ✅ Localized
            style: TextStyle(
              fontSize: 16,
              color: OrganizationActivitiesThemeHelper.getBodyText(isDark),
              fontWeight: FontWeight.w500,
              height: 1.4,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFromDateAndTo() {
    return Row(
      children: [
        Expanded(
          child: _buildDateInputField(
            label: 'date_issue_label'.tr,
            controller: _fromDateController,
            enabled: true,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildDateInputField(
            label: 'date_expiry_label'.tr,
            controller: _toDateController,
            enabled: !_doesNotExpire,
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
        Text(
          label,
          style: TextStyle(
            fontSize: 15,
            color: OrganizationActivitiesThemeHelper.getSubtitleColor(isDark),
            fontWeight: FontWeight.w600,
            height: 1.4,
          ),
        ),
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
                fillColor: OrganizationActivitiesThemeHelper.getCardBg(isDark),
                hintText: 'hint_date'.tr, // ✅ Localized
                hintStyle: TextStyle(
                  color: OrganizationActivitiesThemeHelper.getHintColor(isDark),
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
                      ? OrganizationActivitiesThemeHelper.getBodyText(isDark)
                      : OrganizationActivitiesThemeHelper.getHintColor(isDark),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
              ),
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: enabled
                    ? OrganizationActivitiesThemeHelper.getBodyText(isDark)
                    : OrganizationActivitiesThemeHelper.getHintColor(isDark),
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
        Text(
          label,
          style: TextStyle(
            fontSize: 15,
            color: OrganizationActivitiesThemeHelper.getSubtitleColor(isDark),
            fontWeight: FontWeight.w600,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          cursorColor: OrganizationActivitiesThemeHelper.getAccentColor(),
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: OrganizationActivitiesThemeHelper.getBodyText(isDark),
            height: 1.4,
          ),
          decoration: InputDecoration(
            filled: true,
            fillColor: OrganizationActivitiesThemeHelper.getCardBg(isDark),
            hintText: 'hint_enter_field'.trParams({
              'field': label,
            }), // ✅ Dynamic Localized Hint
            hintStyle: TextStyle(
              color: OrganizationActivitiesThemeHelper.getHintColor(isDark),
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
                color: OrganizationActivitiesThemeHelper.getAccentColor(),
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

  void _clearAllData() {
    setState(() {
      _titleController.clear();
      _organizationController.clear();
      _fromDateController.clear();
      _toDateController.clear();
      _descriptionController.clear();
      _doesNotExpire = false;
    });
  }
}
