import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:jobber_city_app/utils/theme/asset_icon.dart';
import 'package:jobber_city_app/utils/theme/color_screen/seminars_trainings_theme_helper.dart';

class SeminarsTrainingsScreen extends StatefulWidget {
  const SeminarsTrainingsScreen({super.key});

  @override
  State<SeminarsTrainingsScreen> createState() =>
      _SeminarsTrainingsScreenState();
}

class _SeminarsTrainingsScreenState extends State<SeminarsTrainingsScreen> {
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

  bool _isGraduated = false;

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
      backgroundColor: SeminarsTrainingsThemeHelper.getScaffoldBg(isDark),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: SeminarsTrainingsThemeHelper.getScaffoldBg(isDark),
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: SeminarsTrainingsThemeHelper.getTitleColor(isDark),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Seminars & Trainings',
          style: TextStyle(
            color: SeminarsTrainingsThemeHelper.getTitleColor(isDark),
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
                  _buildTextField('Topic', _courseController),
                  const SizedBox(height: 24),
                  _buildTextField('Organizer', _schoolController),
                  const SizedBox(height: 24),
                  _buildFromDateAndTo(),
                  const SizedBox(height: 24),
                  _buildGraduatedSwitch(),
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

  Widget _buildButton() {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: SeminarsTrainingsThemeHelper.getAccentColor(),
          foregroundColor: Colors.white,
          elevation: 8,
          shadowColor: SeminarsTrainingsThemeHelper.getAccentColor()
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
            color: SeminarsTrainingsThemeHelper.getSubtitleColor(isDark),
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _descriptionController,
          maxLines: 8,
          decoration: InputDecoration(
            filled: true,
            fillColor: SeminarsTrainingsThemeHelper.getCardBg(isDark),
            hintText: 'Description...',
            hintStyle: TextStyle(
              color: SeminarsTrainingsThemeHelper.getHintColor(isDark),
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
                color: SeminarsTrainingsThemeHelper.getAccentColor(),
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
            color: SeminarsTrainingsThemeHelper.getBodyText(isDark),
          ),
          onChanged: (_) => setState(() {}),
        ),
      ],
    );
  }

  // ── Graduated Switch ────────────────────────────────────────────────────────
  Widget _buildGraduatedSwitch() {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Row(
      children: [
        Text(
          'Current',
          style: TextStyle(
            fontSize: 16,
            color: SeminarsTrainingsThemeHelper.getBodyText(isDark),
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(width: 16),
        Transform.scale(
          scale: 0.9,
          child: CupertinoSwitch(
            value: _isGraduated,
            activeTrackColor: SeminarsTrainingsThemeHelper.getSwitchColor(
              isDark,
            ),
            onChanged: (value) {
              setState(() {
                _isGraduated = value;
                if (!value) {
                  _toDateController.clear();
                }
              });
            },
          ),
        ),
      ],
    );
  }

  // ── From Date & To Date ─────────────────────────────────────────────────────
  Widget _buildFromDateAndTo() {
    return Row(
      children: [
        Expanded(
          child: _buildDateInputField(
            label: 'From',
            controller: _fromDateController,
            enabled: true,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildDateInputField(
            label: 'To',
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
            color: SeminarsTrainingsThemeHelper.getSubtitleColor(isDark),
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
                fillColor: SeminarsTrainingsThemeHelper.getCardBg(isDark),
                hintText: enabled ? 'MM YYYY' : 'To',
                hintStyle: TextStyle(
                  color: SeminarsTrainingsThemeHelper.getHintColor(isDark),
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
                    color: SeminarsTrainingsThemeHelper.getAccentColor(),
                    width: 1.5,
                  ),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                suffixIcon: const Icon(Icons.keyboard_arrow_down_rounded),
              ),
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: enabled
                    ? SeminarsTrainingsThemeHelper.getBodyText(isDark)
                    : SeminarsTrainingsThemeHelper.getHintColor(isDark),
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
            color: SeminarsTrainingsThemeHelper.getSubtitleColor(isDark),
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          cursorColor: SeminarsTrainingsThemeHelper.getAccentColor(),
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: SeminarsTrainingsThemeHelper.getBodyText(isDark),
          ),
          decoration: InputDecoration(
            filled: true,
            fillColor: SeminarsTrainingsThemeHelper.getCardBg(isDark),
            hintText: 'Enter $label',
            hintStyle: TextStyle(
              color: SeminarsTrainingsThemeHelper.getHintColor(isDark),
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
                color: SeminarsTrainingsThemeHelper.getAccentColor(),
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
    _isGraduated = false;
    setState(() {});
  }
}
