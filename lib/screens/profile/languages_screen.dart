import 'package:flutter/material.dart';

import '../../utils/theme/asset_icon.dart';

class LanguagesScreen extends StatefulWidget {
  const LanguagesScreen({super.key});

  @override
  State<LanguagesScreen> createState() => _LanguagesScreenState();
}

class _LanguagesScreenState extends State<LanguagesScreen> {
  String? _selectedLanguage = 'English (US)'; // Pre-selected example
  String? _selectedProficiency = 'Native or Bilingual Proficiency';

  // Example list of languages (you can expand or use a real searchable list / API)
  final List<String> _languages = [
    'Khmer',
    'English (US)',

    'English (UK)',
    'Spanish',
    'French',
    'German',
    'Chinese (Mandarin)',
    'Arabic',
    'Hindi',
    'Portuguese',
    'Russian',
    'Japanese',
    // Add more as needed
  ];

  // Standard LinkedIn proficiency levels (ILR scale based)
  final List<String> _proficiencyLevels = [
    'Elementary Proficiency',
    'Limited Working Proficiency',
    'Professional Working Proficiency',
    'Full Professional Proficiency',
    'Native or Bilingual Proficiency',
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
          'Languages',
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
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 5),
          child: Column(
            children: [
              SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),
                    // Language Dropdown
                    _buildDropdownSection(
                      label: 'Language',

                      value: _selectedLanguage,
                      items: _languages,
                      onChanged: (String? newValue) {
                        setState(() {
                          _selectedLanguage = newValue;
                        });
                      },
                      hint: 'Select language',
                    ),
                    const SizedBox(height: 28),

                    // Proficiency Dropdown
                    _buildDropdownSection(
                      label: 'Proficiency',
                      value: _selectedProficiency,
                      items: _proficiencyLevels,
                      onChanged: (String? newValue) {
                        setState(() {
                          _selectedProficiency = newValue;
                        });
                      },
                      hint: 'Select proficiency level',
                    ),
                    const SizedBox(height: 48),
                  ],
                ),
              ),
              const Spacer(),
              _buildButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDropdownSection({
    required String label,
    required String? value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
    required String hint,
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
        const SizedBox(height: 6),
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFFF8F9FA),
            borderRadius: BorderRadius.circular(12),
          ),
          child: DropdownButtonFormField<String>(
            initialValue: value,
            hint: Text(
              hint,
              style: TextStyle(color: Colors.grey.shade500, fontSize: 15),
            ),
            isExpanded: true,
            icon: const Padding(
              padding: EdgeInsets.only(right: 10),
              child: Icon(
                Icons.keyboard_arrow_down_rounded,
                color: Colors.grey,
              ),
            ),
            decoration: const InputDecoration(
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 18,
              ),
            ),
            items: items.map((String item) {
              return DropdownMenuItem<String>(
                value: item,
                child: Text(
                  item,
                  style: const TextStyle(fontSize: 16, color: Colors.black87),
                ),
              );
            }).toList(),
            onChanged: onChanged,
          ),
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
    setState(() {
      _selectedLanguage = null;
      _selectedProficiency = null;
    });
  }
}
