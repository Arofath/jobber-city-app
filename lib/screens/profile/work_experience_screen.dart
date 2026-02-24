import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:jobber_city_app/utils/theme/asset_icon.dart';
import 'package:path/path.dart' as path;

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
  // ignore: unused_field
  final TextEditingController _currencyController = TextEditingController();
  // ignore: unused_field
  final TextEditingController _frequencyController = TextEditingController();

  final List<String> cities = [
    'Phnom Penh',
    'Siem Reap',
    'Battambang',
    'Sihanoukville',
    'Kampong Cham',
    'Kampot',
    'Kep',
    'Poipet',
    'Bavet',
    'Pursat',
    'Takeo',
    'Svay Rieng',
    'Prey Veng',
    'Kratie',
    'Stung Treng',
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
      // Clear all text controllers
      _jobTitleController.clear();
      _companyController.clear();
      _fromDateController.clear();
      _toDateController.clear();
      _descriptionController.clear();
      _salaryController.clear();

      // Reset all state variables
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
    return Scaffold(
      backgroundColor: Colors.white,

      // ===================== AppBar =====================
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Work Experience',
          style: TextStyle(
            color: Colors.black,
            fontSize: 24,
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

      // ===================== Body =====================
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
                    _buildTextFieldNew('Job Title', _jobTitleController),
                    const SizedBox(height: 20),
                    _buildTextFieldNew('Company', _companyController),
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
                      'Salary',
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

  Widget _buildFileUpload() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Add Media (Optional)',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 10),

        // Show uploaded file if exists, otherwise show upload area
        if (uploadedFile != null) ...[
          _buildUploadedFilePreview(),
        ] else ...[
          GestureDetector(
            onTap: _pickFile,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 40),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.upload_file, size: 40, color: Colors.blue),
                  SizedBox(height: 10),
                  Text(
                    'Browse File',
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildUploadedFilePreview() {
    if (uploadedFile == null) return const SizedBox.shrink();

    String fileExtension = path.extension(uploadedFile!.name).toLowerCase();
    bool isImage = [
      '.jpg',
      '.jpeg',
      '.png',
      '.gif',
      '.bmp',
      '.webp',
    ].contains(fileExtension);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // File icon or preview
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: isImage
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.memory(
                          uploadedFile!.bytes!,
                          width: 50,
                          height: 50,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return const Icon(Icons.image, color: Colors.blue);
                          },
                        ),
                      )
                    : const Icon(Icons.insert_drive_file, color: Colors.blue),
              ),
              const SizedBox(width: 15),

              // File info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      uploadedFile!.name,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      _formatFileSize(uploadedFile!.size),
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),

              // Remove button
              GestureDetector(
                onTap: () {
                  setState(() {
                    uploadedFile = null;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.red.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.close, color: Colors.red, size: 20),
                ),
              ),
            ],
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

    if (result != null && result.files.single.bytes != null) {
      setState(() {
        uploadedFile = result.files.single;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("File uploaded: ${uploadedFile!.name}"),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  String _formatFileSize(int bytes) {
    if (bytes < 1024) {
      return '$bytes B';
    } else if (bytes < 1024 * 1024) {
      return '${(bytes / 1024).toStringAsFixed(1)} KB';
    } else {
      return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    }
  }

  Widget _buildCurrencyAndFrequency() {
    return Row(
      children: [
        Expanded(child: _buildCurrencyField()),
        const SizedBox(width: 10),
        Expanded(child: _buildFrequencyField()),
      ],
    );
  }

  Widget _buildCurrencyField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Currency',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 10),
        GestureDetector(
          onTap: () => _showCurrencyPicker(context),
          child: _selectBox(
            text: selectedCurrency ?? 'Currency',
            selected: selectedCurrency != null,
          ),
        ),
      ],
    );
  }

  Widget _buildFrequencyField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Frequency',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 10),
        GestureDetector(
          onTap: () => _showFrequencyPicker(context),
          child: _selectBox(
            text: selectedFrequency ?? 'Frequency',
            selected: selectedFrequency != null,
          ),
        ),
      ],
    );
  }

  void _showCurrencyPicker(BuildContext context) {
    final currencies = ['USD', 'KHR', 'EUR', 'GBP'];
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Select Currency',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ...currencies.map(
              (c) => ListTile(
                title: Text(c),
                onTap: () {
                  setState(() => selectedCurrency = c);
                  Navigator.pop(context);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showFrequencyPicker(BuildContext context) {
    final frequencies = ['Hourly', 'Monthly', 'Yearly'];
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Select Frequency',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ...frequencies.map(
              (f) => ListTile(
                title: Text(f),
                onTap: () {
                  setState(() => selectedFrequency = f);
                  Navigator.pop(context);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIndustryField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Industry',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 10),
        GestureDetector(
          onTap: () => _showIndustryPicker(context),
          child: _selectBox(
            text: selectedIndustry ?? 'Industry',
            selected: selectedIndustry != null,
          ),
        ),
      ],
    );
  }

  void _showIndustryPicker(BuildContext context) {
    final industries = [
      'Technology',
      'Healthcare',
      'Finance',
      'Education',
      'Manufacturing',
      'Retail',
      'Hospitality',
      'Construction',
      'Transportation',
      'Media & Entertainment',
      'Consulting',
      'Government',
      'Non-profit',
      'Real Estate',
      'Energy',
      'Agriculture',
    ];
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Select Industry',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: industries.length,
                itemBuilder: (_, index) => ListTile(
                  title: Text(industries[index]),
                  onTap: () {
                    setState(() => selectedIndustry = industries[index]);
                    Navigator.pop(context);
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSkillsField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Skills',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 10),
        GestureDetector(
          onTap: () => _showSkillsPicker(context),
          child: _selectBox(
            text: selectedSkills ?? 'Skills',
            selected: selectedSkills != null,
          ),
        ),
      ],
    );
  }

  void _showSkillsPicker(BuildContext context) {
    final skills = [
      'Communication',
      'Leadership',
      'Problem Solving',
      'Teamwork',
      'Time Management',
      'Critical Thinking',
      'Creativity',
      'Adaptability',
      'Project Management',
      'Data Analysis',
      'Programming',
      'Design',
      'Marketing',
      'Sales',
      'Customer Service',
      'Public Speaking',
      'Writing',
      'Research',
      'Negotiation',
      'Planning',
    ];
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Select Skills',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: skills.length,
                itemBuilder: (_, index) => ListTile(
                  title: Text(skills[index]),
                  onTap: () {
                    setState(() => selectedSkills = skills[index]);
                    Navigator.pop(context);
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ===================== Text Field =====================
  Widget _buildTextFieldNew(
    String label,
    TextEditingController controller, {
    bool isNumber = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 16,
            color: Colors.black54,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: controller,
          keyboardType: isNumber ? TextInputType.number : TextInputType.text,
          inputFormatters: isNumber
              ? [FilteringTextInputFormatter.digitsOnly]
              : null,
          decoration: _inputDecoration(label),
          style: TextStyle(
            fontSize: 16,
            fontWeight: controller.text.isNotEmpty
                ? FontWeight.w600
                : FontWeight.w400,
            color: controller.text.isNotEmpty ? Colors.black : Colors.grey,
          ),
          onChanged: (_) => setState(() {}),
        ),
      ],
    );
  }

  // ===================== Input Decoration =====================
  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      hintText: "Enter ${label.toLowerCase()}",
      hintStyle: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: Colors.grey,
      ),
      filled: true,
      fillColor: Colors.grey[100],
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: BorderSide.none,
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
    );
  }

  // ===================== Currently Switch =====================
  Widget _buildCurrentlySwitch() {
    return Row(
      children: [
        const Text(
          'I currently work here',
          style: TextStyle(
            fontSize: 16,
            color: Colors.black54,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(width: 20),
        Transform.scale(
          scaleX: 0.8,
          scaleY: 0.8,
          child: CupertinoSwitch(
            value: _currentlyWorkHere,
            activeTrackColor: Colors.blue,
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

  // ===================== Description =====================
  Widget _buildDescription() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Description',
          style: TextStyle(
            fontSize: 16,
            color: Colors.black54,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: _descriptionController,
          maxLines: 10,
          decoration: _inputDecoration(
            'Description',
          ).copyWith(hintText: 'Description...'),
          style: TextStyle(
            fontSize: 16,
            fontWeight: _descriptionController.text.isNotEmpty
                ? FontWeight.w600
                : FontWeight.w400,
            color: _descriptionController.text.isNotEmpty
                ? Colors.black
                : Colors.grey,
          ),
          onChanged: (_) => setState(() {}),
        ),
      ],
    );
  }

  // ===================== From Date & To Date =====================
  Widget _buildFromDateAndTo() {
    return Row(
      children: [
        Expanded(
          child: _buildDateInputField(
            'From Date',
            _fromDateController,
            enabled: true,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _buildDateInputField(
            'To Date',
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.split(' ')[0],
          style: const TextStyle(
            fontSize: 16,
            color: Colors.black54,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 10),
        GestureDetector(
          onTap: enabled ? () => _selectDate(context, controller) : null,
          child: AbsorbPointer(
            child: TextField(
              controller: controller,
              enabled: enabled,
              decoration: _inputDecoration(
                label,
              ).copyWith(suffixIcon: const Icon(Icons.keyboard_arrow_down)),
              style: TextStyle(
                fontSize: 16,
                color: enabled ? Colors.black : Colors.grey,
                fontWeight: controller.text.isNotEmpty
                    ? FontWeight.w600
                    : FontWeight.w400,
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
      firstDate: DateTime(1900),
      lastDate: DateTime(2101),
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

  // ===================== City Field =====================
  Widget _buildCityField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Location',
          style: TextStyle(
            fontSize: 16,
            color: Colors.black54,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: () => _showCityPicker(context),
          child: _selectBox(
            text: selectedCity ?? 'Select Address',
            selected: selectedCity != null,
            icon: Icons.location_on_outlined,
          ),
        ),
      ],
    );
  }

  void _showCityPicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => Column(
        children: [
          const SizedBox(height: 12),
          const Text(
            'Select your address',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: cities.length,
              itemBuilder: (_, index) => ListTile(
                title: Text(cities[index]),
                onTap: () {
                  setState(() => selectedCity = cities[index]);
                  Navigator.pop(context);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ===================== Job Function Field =====================
  Widget _buildJobFunctionField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Job Function',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 10),
        GestureDetector(
          onTap: () => _showJobFunctionPicker(context),
          child: _selectBox(
            text: selectedJobFunction ?? 'Select Job Function',
            selected: selectedJobFunction != null,
          ),
        ),
      ],
    );
  }

  void _showJobFunctionPicker(BuildContext context) {
    final functions = [
      'Engineering',
      'Design',
      'Marketing',
      'Sales',
      'Management',
    ];
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Select Job Function',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ...functions.map(
              (f) => ListTile(
                title: Text(f),
                onTap: () {
                  setState(() => selectedJobFunction = f);
                  Navigator.pop(context);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ===================== Employment Type Field =====================
  Widget _buildEmploymentTypeField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Employment Type',
          style: TextStyle(
            fontSize: 16,
            color: Colors.black54,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 10),
        GestureDetector(
          onTap: () => _showEmploymentTypePicker(context),
          child: _selectBox(
            text: selectedEmploymentType ?? 'Select Employment Type',
            selected: selectedEmploymentType != null,
          ),
        ),
      ],
    );
  }

  void _showEmploymentTypePicker(BuildContext context) {
    final types = ['Full-time', 'Part-time', 'Contract', 'Internship'];
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Select Employment Type',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ...types.map(
              (t) => ListTile(
                title: Text(t),
                onTap: () {
                  setState(() => selectedEmploymentType = t);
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
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 23, vertical: 13), // Note
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              if (icon != null) ...[
                Icon(icon, color: selected ? Colors.black : Colors.grey),
                const SizedBox(width: 8),
              ],
              Text(
                text,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                  color: selected ? Colors.black : Colors.grey,
                ),
              ),
            ],
          ),
          Icon(
            Icons.keyboard_arrow_down,
            color: selected ? Colors.black : Colors.grey,
          ),
        ],
      ),
    );
  }

  // ===================== Save Button =====================
  Widget _buildButton() {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          elevation: 8,
          shadowColor: Colors.blue.withOpacity(0.3),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),
        ),
        onPressed: () {
          // Save logic here
        },
        child: const Text(
          "Save",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }
}
