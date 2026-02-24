import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:jobber_city_app/utils/theme/asset_icon.dart';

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
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Seminars & Trainings',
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

  // ── Graduated Switch ────────────────────────────────────────────────────────
  Widget _buildGraduatedSwitch() {
    return Row(
      children: [
        const Text(
          'Current',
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
                hintText: enabled ? 'MM YYYY' : 'To',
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
