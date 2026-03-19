import 'package:flutter/material.dart';
import 'package:jobber_city_app/utils/theme/asset_icon.dart';
import 'package:jobber_city_app/utils/theme/color_screen/awards_achievements_theme_helper.dart';

class AwardsAchievementsScreen extends StatefulWidget {
  const AwardsAchievementsScreen({super.key});

  @override
  State<AwardsAchievementsScreen> createState() =>
      _AwardsAchievementsScreenState();
}

class _AwardsAchievementsScreenState extends State<AwardsAchievementsScreen> {
  String? selectedEducationalAttainment;
  final TextEditingController _courseController = TextEditingController();
  final TextEditingController _schoolController = TextEditingController();
  final TextEditingController _fromDateController = TextEditingController();
  final TextEditingController _toDateController = TextEditingController();
  final TextEditingController _gpaController = TextEditingController();
  final TextEditingController _scaleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  String? selectedScale;
  String? selectedAssociatedWith;

  // ignore: unused_field
  final bool _isGraduated = false;

  @override
  void dispose() {
    _courseController.dispose();
    _schoolController.dispose();
    _fromDateController.dispose();
    _toDateController.dispose();
    _gpaController.dispose();
    _scaleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: AwardsAchievementsThemeHelper.getScaffoldBg(isDark),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AwardsAchievementsThemeHelper.getScaffoldBg(isDark),
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: AwardsAchievementsThemeHelper.getTitleColor(isDark),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Awards & Achievements',
          style: TextStyle(
            color: AwardsAchievementsThemeHelper.getTitleColor(isDark),
            fontSize: 22,
            fontWeight: FontWeight.w600,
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
                  _buildTextField('Title', _courseController),
                  const SizedBox(height: 24),
                  _buildTextField('Issuer', _schoolController),
                  const SizedBox(height: 24),
                  _buildFromDateAndTo(),
                  const SizedBox(height: 32),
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

  Widget _buildButton() {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AwardsAchievementsThemeHelper.getAccentColor(),
          foregroundColor: Colors.white,
          elevation: 8,
          shadowColor: AwardsAchievementsThemeHelper.getAccentColor()
              .withOpacity(0.3),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),
        ),
        onPressed: () {
          // Save logic here
        },
        child: const Text(
          "Save",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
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
          'Description (Optional)',
          style: TextStyle(
            fontSize: 15,
            color: AwardsAchievementsThemeHelper.getSubtitleColor(isDark),
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _descriptionController,
          maxLines: 8,
          decoration: InputDecoration(
            filled: true,
            fillColor: AwardsAchievementsThemeHelper.getCardBg(isDark),
            hintText: 'Description...',
            hintStyle: TextStyle(
              color: AwardsAchievementsThemeHelper.getHintColor(isDark),
              fontWeight: FontWeight.w400,
              fontSize: 15,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: BorderSide(
                color: AwardsAchievementsThemeHelper.getAccentColor(),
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
            color: AwardsAchievementsThemeHelper.getBodyText(isDark),
          ),
          onChanged: (_) => setState(() {}),
        ),
      ],
    );
  }

  // ── From Date & To Date ─────────────────────────────────────────────────────
  Widget _buildFromDateAndTo() {
    return _buildDateInputField(
      label: 'Date Awarded',
      controller: _fromDateController,
      enabled: true,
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
            color: AwardsAchievementsThemeHelper.getSubtitleColor(isDark),
            fontWeight: FontWeight.w600,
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
                fillColor: AwardsAchievementsThemeHelper.getCardBg(isDark),
                hintText: enabled ? 'MM YYYY' : 'Present',
                hintStyle: TextStyle(
                  color: AwardsAchievementsThemeHelper.getHintColor(isDark),
                  fontWeight: FontWeight.w400,
                  fontSize: 15,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: BorderSide(
                    color: AwardsAchievementsThemeHelper.getAccentColor(),
                    width: 1.5,
                  ),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                suffixIcon: Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: controller.text.isEmpty
                      ? AwardsAchievementsThemeHelper.getHintColor(isDark)
                      : AwardsAchievementsThemeHelper.getBodyText(isDark),
                ),
              ),
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: enabled
                    ? AwardsAchievementsThemeHelper.getBodyText(isDark)
                    : AwardsAchievementsThemeHelper.getHintColor(isDark),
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

    if (picked != null && mounted) {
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

  // ── Generic Text Field ──────────────────────────────────────────────────────
  Widget _buildTextField(String label, TextEditingController controller) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 15,
            color: AwardsAchievementsThemeHelper.getSubtitleColor(isDark),
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          cursorColor: AwardsAchievementsThemeHelper.getAccentColor(),
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: AwardsAchievementsThemeHelper.getBodyText(isDark),
          ),
          decoration: InputDecoration(
            filled: true,
            fillColor: AwardsAchievementsThemeHelper.getCardBg(isDark),
            hintText: 'Enter $label',
            hintStyle: TextStyle(
              color: AwardsAchievementsThemeHelper.getHintColor(isDark),
              fontWeight: FontWeight.w400,
              fontSize: 15,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: BorderSide(
                color: AwardsAchievementsThemeHelper.getAccentColor(),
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

  // ================= CLEAR DATA FUNCTION =================
  void _clearAllData() {
    _courseController.clear();
    _schoolController.clear();
    _fromDateController.clear();
    _toDateController.clear();
    _gpaController.clear();
    _scaleController.clear();
    _descriptionController.clear();
    selectedEducationalAttainment = null;
    selectedScale = null;
    selectedAssociatedWith = null;
    setState(() {});
  }
}
