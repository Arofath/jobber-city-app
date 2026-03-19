import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jobber_city_app/utils/theme/asset_icon.dart';
import 'package:jobber_city_app/utils/theme/color_screen/education_theme_helper.dart';

class EducationScreen extends StatefulWidget {
  const EducationScreen({super.key});

  @override
  State<EducationScreen> createState() => _EducationScreenState();
}

class _EducationScreenState extends State<EducationScreen> {
  String? selectedEducationalAttainment;
  final TextEditingController _courseController = TextEditingController();
  final TextEditingController _schoolController = TextEditingController();
  final TextEditingController _fromDateController = TextEditingController();
  final TextEditingController _toDateController = TextEditingController();
  final TextEditingController _gpaController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  String? selectedScale;
  PlatformFile? uploadedFile;

  bool _isGraduated = false;

  void _clearAllData() {
    setState(() {
      _courseController.clear();
      _schoolController.clear();
      _fromDateController.clear();
      _toDateController.clear();
      _gpaController.clear();
      _descriptionController.clear();
      selectedEducationalAttainment = null;
      selectedScale = null;
      _isGraduated = false;
      uploadedFile = null;
    });
  }

  @override
  void dispose() {
    _courseController.dispose();
    _schoolController.dispose();
    _fromDateController.dispose();
    _toDateController.dispose();
    _gpaController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: EducationThemeHelper.getScaffoldBg(isDark),
      appBar: AppBar(
        scrolledUnderElevation: 0,
        backgroundColor: EducationThemeHelper.getScaffoldBg(isDark),
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: EducationThemeHelper.getTitleColor(isDark),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'edu_title'.tr,
          style: TextStyle(
            color: EducationThemeHelper.getTitleColor(isDark),
            fontSize: 22,
            fontWeight: FontWeight.w600,
            height: 1.3,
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
                  _buildEducationalAttainmentField(),
                  const SizedBox(height: 24),
                  // ✅ FIXED: Using named arguments
                  _buildTextField(
                    label: 'course_degree'.tr,
                    hint: 'enter_course'.tr,
                    controller: _courseController,
                  ),
                  const SizedBox(height: 24),
                  // ✅ FIXED: Using named arguments
                  _buildTextField(
                    label: 'school_university'.tr,
                    hint: 'enter_school'.tr,
                    controller: _schoolController,
                  ),
                  const SizedBox(height: 24),
                  _buildFromDateAndTo(),
                  const SizedBox(height: 32),
                  _buildGraduatedSwitch(),
                  const SizedBox(height: 24),
                  _buildGpaAndScale(),
                  const SizedBox(height: 24),
                  _buildDescription(),
                  const SizedBox(height: 24),
                  _buildFileUpload(),
                ],
              ),
            ),
          ),
          Container(padding: const EdgeInsets.all(20), child: _buildButton()),
        ],
      ),
    );
  }

  // ── Input Elements ──────────────────────────────────────────

  Widget _buildTextField({
    required String label,
    required String hint,
    required TextEditingController controller,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 15,
            color: EducationThemeHelper.getSubtitleColor(isDark),
            fontWeight: FontWeight.w600,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          cursorColor: EducationThemeHelper.getAccentColor(),
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: EducationThemeHelper.getBodyText(isDark),
            height: 1.4,
          ),
          decoration: _inputDecoration(hint),
        ),
      ],
    );
  }

  Widget _buildEducationalAttainmentField() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'edu_attainment'.tr,
          style: TextStyle(
            fontSize: 15,
            color: EducationThemeHelper.getSubtitleColor(isDark),
            fontWeight: FontWeight.w600,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: () => _showEducationalAttainmentPicker(context),
          child: _selectBox(
            text: selectedEducationalAttainment != null
                ? selectedEducationalAttainment!.tr
                : 'sel_level'.tr,
            selected: selectedEducationalAttainment != null,
          ),
        ),
      ],
    );
  }

  void _showEducationalAttainmentPicker(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final levels = [
      'level_high_school',
      'level_associate',
      'level_bachelor',
      'level_master',
      'level_phd',
    ];

    showModalBottomSheet(
      context: context,
      backgroundColor: EducationThemeHelper.getCardBg(isDark),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'sel_edu_level_title'.tr,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: EducationThemeHelper.getTitleColor(isDark),
                height: 1.4,
              ),
            ),
            const SizedBox(height: 16),
            ...levels.map(
              (key) => ListTile(
                title: Text(
                  key.tr,
                  style: TextStyle(
                    color: EducationThemeHelper.getTitleColor(isDark),
                    height: 1.4,
                  ),
                ),
                onTap: () {
                  setState(() => selectedEducationalAttainment = key);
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
          'graduated_label'.tr,
          style: TextStyle(
            fontSize: 16,
            color: EducationThemeHelper.getSubtitleColor(isDark),
            fontWeight: FontWeight.w600,
            height: 1.4,
          ),
        ),
        const SizedBox(width: 16),
        CupertinoSwitch(
          value: _isGraduated,
          activeTrackColor: EducationThemeHelper.getSwitchColor(isDark),
          onChanged: (value) {
            setState(() {
              _isGraduated = value;
              if (!value) _toDateController.clear();
            });
          },
        ),
      ],
    );
  }

  Widget _buildGpaAndScale() {
    return Row(
      children: [
        Expanded(
          child: _buildTextField(
            label: 'gpa_label'.tr,
            hint: 'GPA',
            controller: _gpaController,
          ),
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
          'scale_label'.tr,
          style: TextStyle(
            fontSize: 15,
            color: EducationThemeHelper.getSubtitleColor(isDark),
            fontWeight: FontWeight.w600,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: () => _showScalePicker(context),
          child: _selectBox(
            text: selectedScale ?? 'sel_scale'.tr,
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
      backgroundColor: EducationThemeHelper.getCardBg(isDark),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'sel_gpa_scale_title'.tr,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: EducationThemeHelper.getTitleColor(isDark),
                height: 1.4,
              ),
            ),
            const SizedBox(height: 16),
            ...scales.map(
              (s) => ListTile(
                title: Text(
                  s,
                  style: TextStyle(
                    color: EducationThemeHelper.getTitleColor(isDark),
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

  Widget _buildFromDateAndTo() {
    return Row(
      children: [
        Expanded(
          child: _buildDateInputField(
            label: 'from_label'.tr,
            controller: _fromDateController,
            enabled: true,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildDateInputField(
            label: 'to_label'.tr,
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
            color: EducationThemeHelper.getSubtitleColor(isDark),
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
              style: TextStyle(
                fontSize: 16,
                color: enabled
                    ? EducationThemeHelper.getBodyText(isDark)
                    : EducationThemeHelper.getHintColor(isDark),
                height: 1.4,
              ),
              decoration: _inputDecoration('MM YYYY').copyWith(
                suffixIcon: const Icon(Icons.keyboard_arrow_down_rounded),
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
      firstDate: DateTime(1960),
      lastDate: DateTime(2050),
    );
    if (picked != null)
      setState(
        () => controller.text = "${_monthName(picked.month)} ${picked.year}",
      );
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

  Widget _buildDescription() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'description_label'.tr,
          style: TextStyle(
            fontSize: 15,
            color: EducationThemeHelper.getSubtitleColor(isDark),
            fontWeight: FontWeight.w600,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _descriptionController,
          maxLines: 6,
          style: TextStyle(
            fontSize: 16,
            color: EducationThemeHelper.getBodyText(isDark),
            height: 1.5,
          ),
          decoration: _inputDecoration('desc_hint'.tr),
          onChanged: (_) => setState(() {}),
        ),
      ],
    );
  }

  Widget _buildFileUpload() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'add_media_label'.tr,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: EducationThemeHelper.getSubtitleColor(isDark),
            height: 1.4,
          ),
        ),
        const SizedBox(height: 10),
        if (uploadedFile != null)
          _buildUploadedFilePreview()
        else
          GestureDetector(
            onTap: _pickFile,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 30),
              decoration: BoxDecoration(
                color: EducationThemeHelper.getCardBg(isDark),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                children: [
                  Icon(
                    Icons.upload_file,
                    size: 40,
                    color: EducationThemeHelper.getAccentColor(),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'browse_file'.tr,
                    style: TextStyle(
                      fontSize: 14,
                      color: EducationThemeHelper.getHintColor(isDark),
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  // ── Helpers ──────────────────────────────────────────────────

  InputDecoration _inputDecoration([String? hint]) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return InputDecoration(
      filled: true,
      fillColor: EducationThemeHelper.getCardBg(isDark),
      hintText: hint,
      hintStyle: TextStyle(
        color: EducationThemeHelper.getHintColor(isDark),
        fontWeight: FontWeight.w400,
        fontSize: 15,
        height: 1.4,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: BorderSide.none,
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
    );
  }

  Widget _selectBox({required String text, required bool selected}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: BoxDecoration(
        color: EducationThemeHelper.getCardBg(isDark),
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
                fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                color: selected
                    ? EducationThemeHelper.getBodyText(isDark)
                    : EducationThemeHelper.getHintColor(isDark),
                height: 1.4,
              ),
            ),
          ),
          const Icon(Icons.keyboard_arrow_down_rounded, color: Colors.grey),
        ],
      ),
    );
  }

  Widget _buildButton() {
    return SizedBox(
      height: 55,
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: EducationThemeHelper.getAccentColor(),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),
        ),
        onPressed: () {},
        child: Text(
          'save'.tr,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.white,
            height: 1.4,
          ),
        ),
      ),
    );
  }

  Future<void> _pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.any,
      allowMultiple: false,
    );
    if (result != null) setState(() => uploadedFile = result.files.single);
  }

  Widget _buildUploadedFilePreview() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: EducationThemeHelper.getCardBg(isDark),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(
            Icons.file_present,
            color: EducationThemeHelper.getAccentColor(),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              uploadedFile!.name,
              style: TextStyle(
                color: EducationThemeHelper.getBodyText(isDark),
                height: 1.4,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          IconButton(
            icon: const Icon(Icons.close, color: Colors.red),
            onPressed: () => setState(() => uploadedFile = null),
          ),
        ],
      ),
    );
  }
}
