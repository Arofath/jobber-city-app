import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:jobber_city_app/utils/theme/asset_icon.dart';

class ProjectScreen extends StatefulWidget {
  const ProjectScreen({super.key});

  @override
  State<ProjectScreen> createState() => _ProjectScreenState();
}

class _ProjectScreenState extends State<ProjectScreen> {
  String? selectedEducationalAttainment;
  final TextEditingController _courseController = TextEditingController();
  final TextEditingController _schoolController = TextEditingController();
  final TextEditingController _fromDateController = TextEditingController();
  final TextEditingController _toDateController = TextEditingController();
  final TextEditingController _gpaController = TextEditingController();
  final TextEditingController _scaleController = TextEditingController();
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
    _scaleController.dispose();
    _urlController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _clearAllData() {
    setState(() {
      // Clear all text controllers
      _courseController.clear();
      _schoolController.clear();
      _fromDateController.clear();
      _toDateController.clear();
      _gpaController.clear();
      _scaleController.clear();
      _urlController.clear();
      _descriptionController.clear();

      // Reset all state variables
      selectedEducationalAttainment = null;
      selectedScale = null;
      _isGraduated = false;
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
          'Project',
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
                  _buildTextField('Project Name', _courseController),
                  const SizedBox(height: 24),
                  _buildTextField('Role', _schoolController),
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
                  _buildTextField('Project URL', _urlController),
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

  // ── Associated With Field ───────────────────────────────────────────
  Widget _buildAssociatedWithField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Associated With (Optional)',
          style: TextStyle(
            fontSize: 15,
            color: Colors.black54,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: () => _showAssociatedWithPicker(context),
          child: _selectBox(
            text: selectedAssociatedWith ?? 'Select option',
            selected: selectedAssociatedWith != null,
          ),
        ),
      ],
    );
  }

  void _showAssociatedWithPicker(BuildContext context) {
    final options = [
      'Personal Project',
      'Freelance Work',
      'Open Source',
      'Academic Project',
      'Internship',
      'Volunteer Work',
      'Competition',
      'Hackathon',
      'Research Project',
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
              'Select Associated With',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: options.length,
                itemBuilder: (context, index) {
                  final option = options[index];
                  return ListTile(
                    title: Text(option),
                    onTap: () {
                      setState(() => selectedAssociatedWith = option);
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
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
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
          const Icon(Icons.keyboard_arrow_down_rounded, color: Colors.grey),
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
