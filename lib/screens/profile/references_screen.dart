import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:jobber_city_app/utils/theme/asset_icon.dart';
import 'package:jobber_city_app/utils/theme/color_screen/references_theme_helper.dart';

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
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: ReferencesThemeHelper.getScaffoldBg(isDark),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: ReferencesThemeHelper.getScaffoldBg(isDark),
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: ReferencesThemeHelper.getTitleColor(isDark),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'References',
          style: TextStyle(
            color: ReferencesThemeHelper.getTitleColor(isDark),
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
                      style: TextStyle(
                        fontSize: 16,
                        color: ReferencesThemeHelper.getSubtitleColor(isDark),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    _buildTextField('Enter Fullname', _nameController),
                    const SizedBox(height: 18),
                    Text(
                      'Company',
                      style: TextStyle(
                        fontSize: 16,
                        color: ReferencesThemeHelper.getSubtitleColor(isDark),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    _buildTextField('Enter Company', _companyController),
                    const SizedBox(height: 18),
                    Text(
                      'Occupation',
                      style: TextStyle(
                        fontSize: 16,
                        color: ReferencesThemeHelper.getSubtitleColor(isDark),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    _buildTextField('Enter Occupation', _occupationController),
                    const SizedBox(height: 18),
                    Text(
                      'Email',
                      style: TextStyle(
                        fontSize: 16,
                        color: ReferencesThemeHelper.getSubtitleColor(isDark),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    _buildEmailField(),
                    const SizedBox(height: 18),
                    Text(
                      'Phone Number',
                      style: TextStyle(
                        fontSize: 16,
                        color: ReferencesThemeHelper.getSubtitleColor(isDark),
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
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return TextField(
      controller: controller,
      style: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w500,
        color: ReferencesThemeHelper.getBodyText(isDark),
      ),
      decoration: InputDecoration(
        filled: true,
        fillColor: ReferencesThemeHelper.getCardBg(isDark),
        hintText: hint,
        hintStyle: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w200,
          color: ReferencesThemeHelper.getHintColor(isDark),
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
            color: ReferencesThemeHelper.getAccentColor(),
            width: 1.5,
          ),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 16,
        ),
      ),
    );
  }

  Widget _buildEmailField() {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return TextField(
      controller: _emailController,
      style: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w500,
        color: ReferencesThemeHelper.getBodyText(isDark),
      ),
      decoration: InputDecoration(
        filled: true,
        fillColor: ReferencesThemeHelper.getCardBg(isDark),
        hintText: 'Enter Email',
        hintStyle: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w200,
          color: ReferencesThemeHelper.getHintColor(isDark),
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
            color: ReferencesThemeHelper.getAccentColor(),
            width: 1.5,
          ),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 16,
        ),
        suffixIcon: Padding(
          padding: const EdgeInsets.only(right: 19),
          child: Icon(
            Icons.email_outlined,
            color: ReferencesThemeHelper.getIconColor(isDark),
          ),
        ),
      ),
    );
  }

  Widget _buildPhoneNumberField() {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return TextField(
      controller: _phoneController,
      style: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w500,
        color: ReferencesThemeHelper.getBodyText(isDark),
      ),
      keyboardType: TextInputType.phone,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      decoration: InputDecoration(
        filled: true,
        fillColor: ReferencesThemeHelper.getCardBg(isDark),
        hintText: 'Enter Phone Number',
        hintStyle: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w200,
          color: ReferencesThemeHelper.getHintColor(isDark),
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
            color: ReferencesThemeHelper.getAccentColor(),
            width: 1.5,
          ),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 16,
        ),
        suffixIcon: Padding(
          padding: const EdgeInsets.only(right: 19),
          child: Icon(
            Icons.phone,
            color: ReferencesThemeHelper.getIconColor(isDark),
          ),
        ),
      ),
    );
  }

  // ================= BUTTON =================
  Widget _buildButton() {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: ReferencesThemeHelper.getAccentColor(),
          foregroundColor: Colors.white,
          shadowColor: ReferencesThemeHelper.getAccentColor().withValues(
            alpha: 0.3,
          ),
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
