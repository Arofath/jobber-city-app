import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:jobber_city_app/utils/theme/asset_icon.dart';

class ReferencesScreen extends StatefulWidget {
  const ReferencesScreen({super.key});

  @override
  State<ReferencesScreen> createState() => _ReferencesScreenState();
}

class _ReferencesScreenState extends State<ReferencesScreen> {
  DateTime? selectedDate;
  String? selectedCity;
  String? selectedGender;

  // Text controllers for form fields
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _companyController = TextEditingController();
  final TextEditingController _occupationController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _companyController.dispose();
    _occupationController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'References',
          style: TextStyle(
            color: Colors.black87,
            fontSize: 20,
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
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 25),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Name',
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.black54,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    _buildTextField('Enter Fullname', _nameController),
                    const SizedBox(height: 18),
                    Text(
                      'Company',
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.black54,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    _buildTextField('Enter Company', _companyController),
                    const SizedBox(height: 18),
                    Text(
                      'Occupation',
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.black54,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    _buildTextField('Enter Occupation', _occupationController),
                    const SizedBox(height: 18),
                    Text(
                      'Email',
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.black54,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    _buildEmailField(),
                    const SizedBox(height: 18),
                    Text(
                      'Phone Number',
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.black54,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    _buildPhoneNumberField(),
                  ],
                ),
              ),
            ),
            _buildButton(),
          ],
        ),
      ),
    );
  }

  // ================= TEXT FIELDS =================

  Widget _buildTextField(String hint, TextEditingController controller) {
    return TextField(
      controller: controller,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold, // ✅ NOT bold
      ),
      decoration: _inputDecoration(hint),
    );
  }

  Widget _buildEmailField() {
    return TextField(
      controller: _emailController,
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      decoration: _inputDecoration('Enter Email').copyWith(
        suffixIcon: Padding(
          padding: const EdgeInsets.only(right: 19),
          child: const Icon(Icons.email_outlined, color: Colors.grey),
        ),
      ),
    );
  }

  Widget _buildPhoneNumberField() {
    return TextField(
      controller: _phoneController,
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      keyboardType: TextInputType.phone,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      decoration: _inputDecoration('Enter Phone Number').copyWith(
        suffixIcon: Padding(
          padding: const EdgeInsets.only(right: 19),
          child: const Icon(Icons.phone, color: Colors.grey),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w200,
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

  // ================= BUTTON =================
  Widget _buildButton() {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          shadowColor: Colors.blue.withValues(alpha: 0.3),
          elevation: 8,
        ),
        onPressed: () {},
        child: const Text(
          "Save",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  // ================= CLEAR DATA FUNCTION =================
  void _clearAllData() {
    _nameController.clear();
    _companyController.clear();
    _occupationController.clear();
    _emailController.clear();
    _phoneController.clear();
  }
}
