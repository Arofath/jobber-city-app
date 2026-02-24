import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:jobber_city_app/utils/theme/asset_icon.dart';
import 'package:path/path.dart' as path;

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
  final TextEditingController _scaleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  String? selectedScale;
  PlatformFile? uploadedFile;

  bool _isGraduated = false;

  void _clearAllData() {
    setState(() {
      // Clear all text controllers
      _courseController.clear();
      _schoolController.clear();
      _fromDateController.clear();
      _toDateController.clear();
      _gpaController.clear();
      _scaleController.clear();
      _descriptionController.clear();

      // Reset all state variables
      selectedEducationalAttainment = null;
      selectedScale = null;
      _isGraduated = false;
    });
  }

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
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Education',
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
                  _buildTextField('Course / Degree', _courseController),
                  const SizedBox(height: 24),
                  _buildTextField('School / University', _schoolController),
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
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Widget _buildDescription() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Description',
          style: TextStyle(
            fontSize: 15,
            color: Colors.black54,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _descriptionController,
          maxLines: 8,
          decoration: _inputDecoration(
            'Description',
          ).copyWith(hintText: 'Description...'),
          style: TextStyle(
            fontSize: 16,
            color: Colors.black87,
            fontWeight: _descriptionController.text.isNotEmpty
                ? FontWeight.w600
                : FontWeight.normal,
          ),
          onChanged: (_) => setState(() {}),
        ),
      ],
    );
  }

  Widget _buildGpaAndScale() {
    return Row(
      children: [
        Expanded(child: _buildTextField('GPA (Optional)', _gpaController)),
        const SizedBox(width: 12),
        Expanded(child: _buildScaleField()),
      ],
    );
  }

  // ── Scale Field ─────────────────────────────────────────────────────────────
  Widget _buildScaleField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Scale',
          style: TextStyle(
            fontSize: 15,
            color: Colors.black54,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: () => _showScalePicker(context),
          child: _selectBox(
            text: selectedScale ?? 'Select scale',
            selected: selectedScale != null,
          ),
        ),
      ],
    );
  }

  void _showScalePicker(BuildContext context) {
    final scales = ['4.0', '5.0', '10.0', '100'];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.55,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 5,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Select GPA Scale',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: scales.length,
                itemBuilder: (context, index) {
                  final scale = scales[index];
                  return ListTile(
                    title: Text(scale),
                    onTap: () {
                      setState(() => selectedScale = scale);
                      Navigator.pop(context);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Graduated Switch ────────────────────────────────────────────────────────
  Widget _buildGraduatedSwitch() {
    return Row(
      children: [
        const Text(
          'Graduated',
          style: TextStyle(
            fontSize: 16,
            color: Colors.black87,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(width: 16),
        Transform.scale(
          scale: 0.9,
          child: CupertinoSwitch(
            value: _isGraduated,
            activeTrackColor: Colors.blue,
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 15,
            color: Colors.black54,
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
              decoration: _inputDecoration('MM YYYY').copyWith(
                suffixIcon: const Icon(Icons.keyboard_arrow_down_rounded),
                hintText: enabled ? 'MM YYYY' : 'Present',
              ),
              style: TextStyle(
                fontSize: 16,
                color: enabled ? Colors.black87 : Colors.grey[600],
                fontWeight: controller.text.isNotEmpty
                    ? FontWeight.w600
                    : FontWeight.normal,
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 15,
            color: Colors.black54,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          decoration: _inputDecoration(label),
          style: TextStyle(
            fontSize: 16,
            color: Colors.black87,
            fontWeight: controller.text.isNotEmpty
                ? FontWeight.w600
                : FontWeight.normal,
          ),
          onChanged: (_) => setState(() {}),
        ),
      ],
    );
  }

  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      hintText: "Enter ${label.toLowerCase()}",
      hintStyle: const TextStyle(
        fontSize: 16,
        color: Colors.grey,
        fontWeight: FontWeight.w400,
      ),
      filled: true,
      fillColor: Colors.grey.shade100,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
    );
  }

  // ── Educational Attainment Picker ───────────────────────────────────────────
  Widget _buildEducationalAttainmentField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Educational Attainment',
          style: TextStyle(
            fontSize: 15,
            color: Colors.black54,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: () => _showEducationalAttainmentPicker(context),
          child: _selectBox(
            text: selectedEducationalAttainment ?? 'Select level',
            selected: selectedEducationalAttainment != null,
          ),
        ),
      ],
    );
  }

  void _showEducationalAttainmentPicker(BuildContext context) {
    final levels = [
      'High School',
      'Associate Degree',
      'Bachelor’s Degree',
      'Master’s Degree',
      'Doctorate (PhD)',
      'Professional Degree',
      'Vocational Training',
      'Some College (no degree)',
      'Certificate',
      'Diploma',
    ];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.55,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 5,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Select Education Level',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: levels.length,
                itemBuilder: (context, index) {
                  final level = levels[index];
                  return ListTile(
                    title: Text(level),
                    onTap: () {
                      setState(() => selectedEducationalAttainment = level);
                      Navigator.pop(context);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _selectBox({required String text, required bool selected}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            text,
            style: TextStyle(
              fontSize: 16,
              fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
              color: selected ? Colors.black87 : Colors.grey[600],
            ),
          ),
          Icon(
            Icons.keyboard_arrow_down_rounded,
            color: selected ? Colors.black87 : Colors.grey,
          ),
        ],
      ),
    );
  }

  // Optional: implement later when you want to save the data
  // void _saveEducation() {
  //   // Validate & save logic here
  //   // e.g. call Provider, Repository, or Navigator.pop with result
  // }
}
