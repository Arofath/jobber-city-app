import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart'; // REQUIRED
import 'package:jobber_city_app/utils/theme/asset_icon.dart';
import 'package:jobber_city_app/utils/theme/color_screen/work_experience_theme_helper.dart';

class WorkExperienceScreen extends StatefulWidget {
  const WorkExperienceScreen({super.key});
  @override
  State<WorkExperienceScreen> createState() => _WorkExperienceScreenState();
}

class _WorkExperienceScreenState extends State<WorkExperienceScreen> {
  String? selectedCity;
  final TextEditingController _jobTitleController = TextEditingController();
  final TextEditingController _companyController = TextEditingController();
  final TextEditingController _fromDateController = TextEditingController();
  final TextEditingController _toDateController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _salaryController = TextEditingController();

  final List<String> cities = [
    'city_phnom_penh',
    'city_siem_reap',
    'city_battambang',
    'city_sihanoukville',
    'city_kampong_cham',
    'city_kampot',
    'city_kep',
    'city_poipet',
    'city_bavet',
    'city_pursat',
    'city_takeo',
    'city_svay_rieng',
    'city_prey_veng',
    'city_kratie',
    'city_stung_treng',
  ];

  bool _currentlyWorkHere = false;
  String? selectedEmploymentType;
  String? selectedJobFunction;
  String? selectedCurrency;
  String? selectedFrequency;
  String? selectedIndustry;
  String? selectedSkills;
  PlatformFile? uploadedFile;

  void _clearAllData() {
    setState(() {
      _jobTitleController.clear();
      _companyController.clear();
      _fromDateController.clear();
      _toDateController.clear();
      _descriptionController.clear();
      _salaryController.clear();
      selectedCity = null;
      selectedEmploymentType = null;
      selectedJobFunction = null;
      selectedCurrency = null;
      selectedFrequency = null;
      selectedIndustry = null;
      selectedSkills = null;
      _currentlyWorkHere = false;
      uploadedFile = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: WorkExperienceThemeHelper.getScaffoldBg(isDark),
      appBar: AppBar(
        scrolledUnderElevation: 0,
        backgroundColor: WorkExperienceThemeHelper.getScaffoldBg(isDark),
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: WorkExperienceThemeHelper.getTitleColor(isDark),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'work_exp_title'.tr, // LOCALIZED
          style: TextStyle(
            color: WorkExperienceThemeHelper.getTitleColor(isDark),
            fontSize: 22,
            fontWeight: FontWeight.w600,
            height: 1.3, // Legibility for Khmer scripts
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
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 25,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildTextFieldNew('job_title'.tr, _jobTitleController),
                    const SizedBox(height: 20),
                    _buildTextFieldNew('company'.tr, _companyController),
                    const SizedBox(height: 20),
                    _buildFromDateAndTo(),
                    const SizedBox(height: 20),
                    _buildCurrentlySwitch(),
                    const SizedBox(height: 20),
                    _buildDescription(),
                    const SizedBox(height: 20),
                    _buildEmploymentTypeField(),
                    const SizedBox(height: 20),
                    _buildCityField(),
                    const SizedBox(height: 20),
                    _buildJobFunctionField(),
                    const SizedBox(height: 20),
                    _buildIndustryField(),
                    const SizedBox(height: 20),
                    _buildSkillsField(),
                    const SizedBox(height: 20),
                    _buildTextFieldNew(
                      'salary'.tr,
                      _salaryController,
                      isNumber: true,
                    ),
                    const SizedBox(height: 20),
                    _buildCurrencyAndFrequency(),
                    const SizedBox(height: 20),
                    _buildFileUpload(),
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: _buildButton(),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  // ── Input Fields with Translation Support ──────────────────

  Widget _buildCurrencyAndFrequency() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'currency'.tr,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: WorkExperienceThemeHelper.getSubtitleColor(isDark),
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 8),
              GestureDetector(
                onTap: () => _showPicker(context, 'currency'.tr, [
                  'curr_usd',
                  'curr_khr',
                ], (v) => setState(() => selectedCurrency = v)),
                child: _selectBox(
                  text: selectedCurrency != null
                      ? selectedCurrency!.tr
                      : 'currency'.tr,
                  selected: selectedCurrency != null,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'frequency'.tr,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: WorkExperienceThemeHelper.getSubtitleColor(isDark),
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 8),
              GestureDetector(
                onTap: () => _showPicker(
                  context,
                  'frequency'.tr,
                  ['freq_hourly', 'freq_monthly', 'freq_yearly'],
                  (v) => setState(() => selectedFrequency = v),
                ),
                child: _selectBox(
                  text: selectedFrequency != null
                      ? selectedFrequency!.tr
                      : 'frequency'.tr,
                  selected: selectedFrequency != null,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildEmploymentTypeField() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'emp_type'.tr,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: WorkExperienceThemeHelper.getSubtitleColor(isDark),
            height: 1.4,
          ),
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: () => _showPicker(context, 'emp_type'.tr, [
            'ft',
            'pt',
            'ct',
            'it',
          ], (v) => setState(() => selectedEmploymentType = v)),
          child: _selectBox(
            text: selectedEmploymentType != null
                ? selectedEmploymentType!.tr
                : 'emp_type'.tr,
            selected: selectedEmploymentType != null,
          ),
        ),
      ],
    );
  }

  // ── Helper Widgets (UI Preserved) ───────────────────────────

  Widget _buildTextFieldNew(
    String label,
    TextEditingController controller, {
    bool isNumber = false,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 15,
            color: WorkExperienceThemeHelper.getSubtitleColor(isDark),
            fontWeight: FontWeight.w600,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          keyboardType: isNumber ? TextInputType.number : TextInputType.text,
          inputFormatters: isNumber
              ? [FilteringTextInputFormatter.digitsOnly]
              : null,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: WorkExperienceThemeHelper.getBodyText(isDark),
            height: 1.4,
          ),
          decoration: _inputDecoration(label),
          onChanged: (_) => setState(() {}),
        ),
      ],
    );
  }

  InputDecoration _inputDecoration([String? hint]) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return InputDecoration(
      filled: true,
      fillColor: WorkExperienceThemeHelper.getCardBg(isDark),
      hintText: hint,
      hintStyle: TextStyle(
        color: WorkExperienceThemeHelper.getHintColor(isDark),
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

  Widget _buildCurrentlySwitch() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Row(
      children: [
        Text(
          'current_work'.tr,
          style: TextStyle(
            fontSize: 15,
            color: WorkExperienceThemeHelper.getSubtitleColor(isDark),
            fontWeight: FontWeight.w600,
            height: 1.4,
          ),
        ),
        const SizedBox(width: 20),
        Transform.scale(
          scale: 0.8,
          child: CupertinoSwitch(
            value: _currentlyWorkHere,
            activeTrackColor: WorkExperienceThemeHelper.getAccentColor(),
            onChanged: (value) {
              setState(() {
                _currentlyWorkHere = value;
                if (value) _toDateController.clear();
              });
            },
          ),
        ),
      ],
    );
  }

  Widget _buildDescription() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'description'.tr,
          style: TextStyle(
            fontSize: 15,
            color: WorkExperienceThemeHelper.getSubtitleColor(isDark),
            fontWeight: FontWeight.w600,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _descriptionController,
          maxLines: 8,
          style: TextStyle(
            fontSize: 15,
            color: WorkExperienceThemeHelper.getBodyText(isDark),
            height: 1.5,
          ),
          decoration: _inputDecoration('desc_hint'.tr),
          onChanged: (_) => setState(() {}),
        ),
      ],
    );
  }

  Widget _buildFromDateAndTo() {
    return Row(
      children: [
        Expanded(
          child: _buildDateInputField(
            'from_date'.tr,
            _fromDateController,
            enabled: true,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _buildDateInputField(
            'to_date'.tr,
            _toDateController,
            enabled: !_currentlyWorkHere,
          ),
        ),
      ],
    );
  }

  Widget _buildDateInputField(
    String label,
    TextEditingController controller, {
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
            color: WorkExperienceThemeHelper.getSubtitleColor(isDark),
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
              style: TextStyle(
                fontSize: 15,
                color: enabled
                    ? WorkExperienceThemeHelper.getBodyText(isDark)
                    : WorkExperienceThemeHelper.getHintColor(isDark),
                height: 1.4,
              ),
              decoration: _inputDecoration(
                label,
              ).copyWith(suffixIcon: const Icon(Icons.keyboard_arrow_down)),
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
      firstDate: DateTime(1950),
      lastDate: DateTime(2100),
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

  Widget _buildCityField() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'location'.tr,
          style: TextStyle(
            fontSize: 15,
            color: WorkExperienceThemeHelper.getSubtitleColor(isDark),
            fontWeight: FontWeight.w600,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: () => _showCityPicker(context),
          child: _selectBox(
            text: selectedCity != null ? selectedCity!.tr : 'location'.tr,
            selected: selectedCity != null,
            icon: Icons.location_on_outlined,
          ),
        ),
      ],
    );
  }

  void _showCityPicker(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    showModalBottomSheet(
      context: context,
      backgroundColor: WorkExperienceThemeHelper.getCardBg(isDark),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => Column(
        children: [
          const SizedBox(height: 12),
          Text(
            'select_address_picker'.tr,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: WorkExperienceThemeHelper.getTitleColor(isDark),
              height: 1.4,
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: cities.length,
              itemBuilder: (_, i) => ListTile(
                title: Text(
                  cities[i].tr,
                  style: TextStyle(
                    color: WorkExperienceThemeHelper.getTitleColor(isDark),
                    height: 1.4,
                  ),
                ),
                onTap: () {
                  setState(() => selectedCity = cities[i]);
                  Navigator.pop(context);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildJobFunctionField() =>
      _buildPickerLayout('job_function'.tr, selectedJobFunction, () {});
  Widget _buildIndustryField() =>
      _buildPickerLayout('industry'.tr, selectedIndustry, () {});
  Widget _buildSkillsField() =>
      _buildPickerLayout('skills'.tr, selectedSkills, () {});

  Widget _buildPickerLayout(String label, String? value, VoidCallback onTap) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: onTap,
          child: _selectBox(text: value ?? label, selected: value != null),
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
          'add_media'.tr,
          style: TextStyle(
            fontSize: 15,
            color: WorkExperienceThemeHelper.getSubtitleColor(isDark),
            fontWeight: FontWeight.w600,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 10),
        GestureDetector(
          onTap: _pickFile,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 30),
            decoration: BoxDecoration(
              color: WorkExperienceThemeHelper.getCardBg(isDark),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              children: [
                Icon(
                  Icons.upload_file,
                  size: 40,
                  color: WorkExperienceThemeHelper.getAccentColor(),
                ),
                const SizedBox(height: 10),
                Text(
                  'browse_file'.tr,
                  style: TextStyle(
                    fontSize: 14,
                    color: WorkExperienceThemeHelper.getHintColor(isDark),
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

  void _showPicker(
    BuildContext context,
    String title,
    List<String> itemKeys,
    void Function(String) onSelect,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    showModalBottomSheet(
      context: context,
      backgroundColor: WorkExperienceThemeHelper.getCardBg(isDark),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: WorkExperienceThemeHelper.getTitleColor(isDark),
                height: 1.4,
              ),
            ),
            const SizedBox(height: 12),
            ...itemKeys.map(
              (key) => ListTile(
                title: Text(
                  key.tr,
                  style: TextStyle(
                    color: WorkExperienceThemeHelper.getTitleColor(isDark),
                    height: 1.4,
                  ),
                ),
                onTap: () {
                  onSelect(key);
                  Navigator.pop(context);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _selectBox({
    required String text,
    required bool selected,
    IconData? icon,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      decoration: BoxDecoration(
        color: WorkExperienceThemeHelper.getCardBg(isDark),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              if (icon != null)
                Icon(
                  icon,
                  color: WorkExperienceThemeHelper.getHintColor(isDark),
                  size: 18,
                ),
              if (icon != null) const SizedBox(width: 8),
              Text(
                text,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: selected ? FontWeight.w500 : FontWeight.w400,
                  color: selected
                      ? WorkExperienceThemeHelper.getBodyText(isDark)
                      : WorkExperienceThemeHelper.getHintColor(isDark),
                  height: 1.4,
                ),
              ),
            ],
          ),
          Icon(
            Icons.keyboard_arrow_down,
            color: WorkExperienceThemeHelper.getHintColor(isDark),
            size: 20,
          ),
        ],
      ),
    );
  }

  Future<void> _pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.any,
      allowMultiple: false,
    );
    if (result != null && result.files.single.bytes != null)
      setState(() => uploadedFile = result.files.single);
  }

  Widget _buildButton() {
    return SizedBox(
      height: 55,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: WorkExperienceThemeHelper.getAccentColor(),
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
}
