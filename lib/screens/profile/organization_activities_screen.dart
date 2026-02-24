import 'package:flutter/material.dart';
import 'package:jobber_city_app/utils/theme/asset_icon.dart';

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
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Organization Activities',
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

  // ── Graduated Switch ────────────────────────────────────────────────────────
  // Use this instead of the switch version
  Widget _buildDoesNotExpireCheckbox() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Checkbox(
          value: _doesNotExpire, // or _isGraduated — use your boolean name
          activeColor: Colors.blue,

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              4,
            ), // slight roundness like modern checkboxes
          ),
          onChanged: (bool? value) {
            setState(() {
              _doesNotExpire = value ?? false;
              if (!_doesNotExpire) {
                // When unchecked → credential expires → clear or reset expiry
                _expiryDateController.clear(); // or _toDateController.clear()
              } else {
                // Optional: auto-set "Present" or clear expiry field
                _expiryDateController.text = '';
              }
            });
          },
        ),
        const SizedBox(width: 2),
        const Expanded(
          child: Text(
            'Still a member',
            style: TextStyle(
              fontSize: 16,
              color: Colors.black87,
              fontWeight: FontWeight.w500, // or w600 if you want bolder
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
                suffixIcon: Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: enabled ? Colors.grey[600] : Colors.black45,
                ),
                hintText: enabled ? 'MM YYYY' : 'To',
              ),
              style: TextStyle(
                fontSize: 16,
                color: enabled ? Colors.black87 : Colors.grey[600],
                fontWeight: enabled ? FontWeight.w600 : FontWeight.normal,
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
    // Remove "(optional)" from hint text
    String cleanLabel = label
        .replaceAll('(optional)', '')
        .replaceAll(' (Optional)', '');
    return InputDecoration(
      hintText: "Enter $cleanLabel",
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
