import 'package:flutter/material.dart';
import 'package:jobber_city_app/utils/theme/asset_icon.dart';

class VolunteeringExperScreen extends StatefulWidget {
  const VolunteeringExperScreen({super.key});

  @override
  State<VolunteeringExperScreen> createState() =>
      _VolunteeringExperScreenState();
}

class _VolunteeringExperScreenState extends State<VolunteeringExperScreen> {
  String? selectedEducationalAttainment;
  final TextEditingController _courseController = TextEditingController();
  final TextEditingController _roleController = TextEditingController();
  final TextEditingController _schoolController = TextEditingController();
  final TextEditingController _fromDateController = TextEditingController();
  final TextEditingController _toDateController = TextEditingController();
  final TextEditingController _gpaController = TextEditingController();
  final TextEditingController _scaleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _websiteLinkController = TextEditingController();
  String? selectedScale;
  String? selectedAssociatedWith;

  // ignore: unused_field
  final bool _isGraduated = false;

  @override
  void dispose() {
    _courseController.dispose();
    _roleController.dispose();
    _schoolController.dispose();
    _fromDateController.dispose();
    _toDateController.dispose();
    _gpaController.dispose();
    _scaleController.dispose();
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
      _gpaController.clear();
      _scaleController.clear();
      _descriptionController.clear();
      _websiteLinkController.clear();
      selectedScale = null;
      selectedAssociatedWith = null;
    });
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
          'Volunteering Experience',
          style: TextStyle(
            color: Colors.black,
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
                  Text(
                    'Title',
                    style: const TextStyle(
                      fontSize: 15,
                      color: Colors.black54,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 10),
                  _buildTextField('Title', _courseController),
                  const SizedBox(height: 24),
                  Text(
                    'Organization',
                    style: const TextStyle(
                      fontSize: 15,
                      color: Colors.black54,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 10),
                  _buildTextField('Organization', _schoolController),
                  const SizedBox(height: 24),
                  Text(
                    'Role (Optional)',
                    style: const TextStyle(
                      fontSize: 15,
                      color: Colors.black54,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 10),
                  _buildTextField('Role (Optional)', _roleController),
                  const SizedBox(height: 24),
                  _buildFromDateAndTo(),
                  const SizedBox(height: 24),
                  _buildDescription(),
                  const SizedBox(height: 24),
                  Text(
                    'Link to Organization Website (Optional)',
                    style: const TextStyle(
                      fontSize: 15,
                      color: Colors.black54,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 10),
                  _buildTextField('URL Link', _websiteLinkController),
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
          'Description (Optional)',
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
    // Remove "(Optional)" from hint text
    String cleanLabel = label
        .replaceAll('(Optional)', '')
        .replaceAll(' (Optional)', '');
    return InputDecoration(
      hintText: "Enter ${cleanLabel.toLowerCase()}",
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
}
