import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart'; // ✅ Required for .tr
import 'package:jobber_city_app/utils/theme/asset_icon.dart';
import 'package:jobber_city_app/utils/theme/color_screen/project_theme_helper.dart';

class ProjectScreen extends StatefulWidget {
  const ProjectScreen({super.key});

  @override
  State<ProjectScreen> createState() => _ProjectScreenState();
}

class _ProjectScreenState extends State<ProjectScreen> {
  final TextEditingController _courseController = TextEditingController();
  final TextEditingController _schoolController = TextEditingController();
  final TextEditingController _fromDateController = TextEditingController();
  final TextEditingController _toDateController = TextEditingController();
  final TextEditingController _gpaController = TextEditingController();
  final TextEditingController _urlController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  String? selectedScale;
  String? selectedAssociatedWith;

  bool _isGraduated = false;

  @override
  void dispose() {
    _courseController.dispose();
    _schoolController.dispose();
    _fromDateController.dispose();
    _toDateController.dispose();
    _gpaController.dispose();
    _urlController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _clearAllData() {
    setState(() {
      _courseController.clear();
      _schoolController.clear();
      _fromDateController.clear();
      _toDateController.clear();
      _gpaController.clear();
      _urlController.clear();
      _descriptionController.clear();
      selectedScale = null;
      selectedAssociatedWith = null;
      _isGraduated = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: ProjectThemeHelper.getScaffoldBg(isDark),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: ProjectThemeHelper.getScaffoldBg(isDark),
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: ProjectThemeHelper.getTitleColor(isDark),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'project_title'.tr, // ✅ Localized
          style: TextStyle(
            color: ProjectThemeHelper.getTitleColor(isDark),
            fontSize: 22,
            fontWeight: FontWeight.w600,
            height: 1.3, // Prevents Khmer clipping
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
                  _buildTextField(
                    'project_name'.tr,
                    'enter_project_name'.tr,
                    _courseController,
                  ),
                  const SizedBox(height: 24),
                  _buildTextField(
                    'role'.tr,
                    'enter_role'.tr,
                    _schoolController,
                  ),
                  const SizedBox(height: 24),
                  _buildFromDateAndTo(),
                  const SizedBox(height: 32),
                  _buildGraduatedSwitch(),
                  const SizedBox(height: 24),
                  _buildGpaAndScale(),
                  const SizedBox(height: 24),
                  _buildAssociatedWithField(),
                  const SizedBox(height: 24),
                  _buildDescription(),
                  const SizedBox(height: 24),
                  _buildTextField(
                    'project_url'.tr,
                    'enter_url'.tr,
                    _urlController,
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

  Widget _buildButton() {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: ProjectThemeHelper.getAccentColor(),
          foregroundColor: Colors.white,
          elevation: 8,
          shadowColor: ProjectThemeHelper.getAccentColor().withOpacity(0.3),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),
        ),
        onPressed: () {},
        child: Text(
          "save".tr, // ✅ Localized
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
        Text(
          'description_optional'.tr, // ✅ Localized
          style: TextStyle(
            fontSize: 15,
            color: ProjectThemeHelper.getSubtitleColor(isDark),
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
            fillColor: ProjectThemeHelper.getCardBg(isDark),
            hintText: 'description_hint'.tr, // ✅ Localized
            hintStyle: TextStyle(
              color: ProjectThemeHelper.getHintColor(isDark),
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
                color: ProjectThemeHelper.getAccentColor(),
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
            color: ProjectThemeHelper.getBodyText(isDark),
            height: 1.5,
          ),
          onChanged: (_) => setState(() {}),
        ),
      ],
    );
  }

  Widget _buildGpaAndScale() {
    return Row(
      children: [
        Expanded(
          child: _buildTextField('gpa_optional'.tr, 'GPA', _gpaController),
        ),
        const SizedBox(width: 12),
        Expanded(child: _buildScaleField()),
      ],
    );
  }

  Widget _buildScaleField() {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'scale'.tr, // ✅ Localized
          style: TextStyle(
            fontSize: 15,
            color: ProjectThemeHelper.getSubtitleColor(isDark),
            fontWeight: FontWeight.w600,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: () => _showScalePicker(context),
          child: _selectBox(
            text: selectedScale ?? 'select_scale'.tr,
            selected: selectedScale != null,
          ),
        ),
      ],
    );
  }

  void _showScalePicker(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final scales = ['4.0', '5.0', '10.0', '100'];

    showModalBottomSheet(
      context: context,
      backgroundColor: ProjectThemeHelper.getCardBg(isDark),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 5,
              decoration: BoxDecoration(
                color: ProjectThemeHelper.getBorderColor(isDark),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'select_gpa_scale'.tr,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: ProjectThemeHelper.getTitleColor(isDark),
                height: 1.4,
              ),
            ),
            const SizedBox(height: 16),
            ...scales.map(
              (s) => ListTile(
                title: Text(
                  s,
                  style: TextStyle(
                    color: ProjectThemeHelper.getTitleColor(isDark),
                  ),
                ),
                onTap: () {
                  setState(() => selectedScale = s);
                  Navigator.pop(context);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGraduatedSwitch() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Row(
      children: [
        Text(
          'current_project'.tr, // ✅ Localized
          style: TextStyle(
            fontSize: 16,
            color: ProjectThemeHelper.getSubtitleColor(isDark),
            fontWeight: FontWeight.w600,
            height: 1.4,
          ),
        ),
        const SizedBox(width: 16),
        Transform.scale(
          scale: 0.9,
          child: CupertinoSwitch(
            value: _isGraduated,
            activeTrackColor: ProjectThemeHelper.getSwitchColor(isDark),
            onChanged: (value) {
              setState(() {
                _isGraduated = value;
                if (!value) _toDateController.clear();
              });
            },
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
            label: 'from'.tr,
            controller: _fromDateController,
            enabled: true,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildDateInputField(
            label: 'to'.tr,
            controller: _toDateController,
            enabled: _isGraduated,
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
            color: ProjectThemeHelper.getSubtitleColor(isDark),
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
                fillColor: ProjectThemeHelper.getCardBg(isDark),
                hintText: 'MM YYYY',
                hintStyle: TextStyle(
                  color: ProjectThemeHelper.getHintColor(isDark),
                  fontSize: 15,
                  height: 1.4,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                suffixIcon: const Icon(Icons.keyboard_arrow_down_rounded),
              ),
              style: TextStyle(
                fontSize: 16,
                color: enabled
                    ? ProjectThemeHelper.getBodyText(isDark)
                    : ProjectThemeHelper.getHintColor(isDark),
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
    if (picked != null)
      setState(() => controller.text = "${picked.month}/${picked.year}");
  }

  Widget _buildTextField(
    String label,
    String hint,
    TextEditingController controller,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 15,
            color: ProjectThemeHelper.getSubtitleColor(isDark),
            fontWeight: FontWeight.w600,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          cursorColor: ProjectThemeHelper.getAccentColor(),
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: ProjectThemeHelper.getBodyText(isDark),
            height: 1.4,
          ),
          decoration: InputDecoration(
            filled: true,
            fillColor: ProjectThemeHelper.getCardBg(isDark),
            hintText: hint,
            hintStyle: TextStyle(
              color: ProjectThemeHelper.getHintColor(isDark),
              fontSize: 15,
              height: 1.4,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: BorderSide.none,
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 16,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAssociatedWithField() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'associated_with'.tr,
          style: TextStyle(
            fontSize: 15,
            color: ProjectThemeHelper.getSubtitleColor(isDark),
            fontWeight: FontWeight.w600,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: () => _showAssociatedWithPicker(context),
          child: _selectBox(
            text: selectedAssociatedWith != null
                ? selectedAssociatedWith!.tr
                : 'select_option'.tr,
            selected: selectedAssociatedWith != null,
          ),
        ),
      ],
    );
  }

  void _showAssociatedWithPicker(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final options = [
      'personal_proj',
      'freelance_work',
      'open_source',
      'academic_proj',
      'internship',
      'volunteer_work',
    ];

    showModalBottomSheet(
      context: context,
      backgroundColor: ProjectThemeHelper.getCardBg(isDark),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'select_associated_with'.tr,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: ProjectThemeHelper.getTitleColor(isDark),
                height: 1.4,
              ),
            ),
            const SizedBox(height: 16),
            ...options.map(
              (opt) => ListTile(
                title: Text(
                  opt.tr,
                  style: TextStyle(
                    color: ProjectThemeHelper.getTitleColor(isDark),
                    height: 1.4,
                  ),
                ),
                onTap: () {
                  setState(() => selectedAssociatedWith = opt);
                  Navigator.pop(context);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _selectBox({required String text, required bool selected}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      decoration: BoxDecoration(
        color: ProjectThemeHelper.getCardBg(isDark),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: selected
                    ? ProjectThemeHelper.getBodyText(isDark)
                    : ProjectThemeHelper.getHintColor(isDark),
                height: 1.4,
              ),
            ),
          ),
          Icon(
            Icons.keyboard_arrow_down_rounded,
            color: selected
                ? ProjectThemeHelper.getBodyText(isDark)
                : ProjectThemeHelper.getHintColor(isDark),
          ),
        ],
      ),
    );
  }
}
