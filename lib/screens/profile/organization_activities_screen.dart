import 'package:flutter/material.dart';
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
  final TextEditingController _credentialIdController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _credentialUrlController =
      TextEditingController();
  final TextEditingController _expiryDateController = TextEditingController();
  // ignore: unused_field
  final bool _isGraduated = false;
  bool _doesNotExpire = false;

  @override
  void dispose() {
    _titleController.dispose();
    _organizationController.dispose();
    _fromDateController.dispose();
    _toDateController.dispose();
    _credentialIdController.dispose();
    _credentialUrlController.dispose();
    _expiryDateController.dispose();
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
          'Organization Activities',
          style: TextStyle(
            color: OrganizationActivitiesThemeHelper.getTitleColor(isDark),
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
                  _buildTextField('Organization', _titleController),
                  const SizedBox(height: 20),
                  _buildTextField('Role', _organizationController),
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
          'Description (Optional)',
          style: TextStyle(
            fontSize: 15,
            color: OrganizationActivitiesThemeHelper.getSubtitleColor(isDark),
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _descriptionController,
          maxLines: 8,
          decoration: InputDecoration(
            filled: true,
            fillColor: OrganizationActivitiesThemeHelper.getCardBg(isDark),
            hintText: 'Description...',
            hintStyle: TextStyle(
              color: OrganizationActivitiesThemeHelper.getHintColor(isDark),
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
          ),
          onChanged: (_) => setState(() {}),
        ),
      ],
    );
  }

  Widget _buildButton() {
    final isDark = Theme.of(context).brightness == Brightness.dark;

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

  // ── Graduated Switch ────────────────────────────────────────────────────────
  // Use this instead of the switch version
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
              if (!_doesNotExpire) {
                _expiryDateController.clear();
              } else {
                _expiryDateController.text = '';
              }
            });
          },
        ),
        const SizedBox(width: 2),
        Expanded(
          child: Text(
            'Still a member',
            style: TextStyle(
              fontSize: 16,
              color: OrganizationActivitiesThemeHelper.getBodyText(isDark),
              fontWeight: FontWeight.w500,
            ),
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
            label: 'Date of Issue',
            controller: _fromDateController,
            enabled: true,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildDateInputField(
            label: 'Expiration Date',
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
                hintText: enabled ? 'MM YYYY' : 'To',
                hintStyle: TextStyle(
                  color: OrganizationActivitiesThemeHelper.getHintColor(isDark),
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
                    color: OrganizationActivitiesThemeHelper.getAccentColor(),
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
                    ? OrganizationActivitiesThemeHelper.getBodyText(isDark)
                    : OrganizationActivitiesThemeHelper.getHintColor(isDark),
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
            color: OrganizationActivitiesThemeHelper.getSubtitleColor(isDark),
            fontWeight: FontWeight.w600,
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
          ),
          decoration: InputDecoration(
            filled: true,
            fillColor: OrganizationActivitiesThemeHelper.getCardBg(isDark),
            hintText: 'Enter $label',
            hintStyle: TextStyle(
              color: OrganizationActivitiesThemeHelper.getHintColor(isDark),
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

  // ================= CLEAR DATA FUNCTION =================
  void _clearAllData() {
    _titleController.clear();
    _organizationController.clear();
    _fromDateController.clear();
    _toDateController.clear();
    _credentialIdController.clear();
    _credentialUrlController.clear();
    _expiryDateController.clear();
    _descriptionController.clear();
    _doesNotExpire = false;
    setState(() {});
  }

  // Optional: implement later when you want to save the data
  // void _saveEducation() {
  //   // Validate & save logic here
  //   // e.g. call Provider, Repository, or Navigator.pop with result
  // }
}
