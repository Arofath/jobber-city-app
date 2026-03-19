import 'package:flutter/material.dart';
import 'package:jobber_city_app/utils/theme/languages_theme_helper.dart';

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
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: LanguagesThemeHelper.getScaffoldBg(isDark),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: LanguagesThemeHelper.getScaffoldBg(isDark),
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: LanguagesThemeHelper.getTitleColor(isDark),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Languages',
          style: TextStyle(
            color: LanguagesThemeHelper.getTitleColor(isDark),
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
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 16,
            color: LanguagesThemeHelper.getSubtitleColor(isDark),
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          decoration: BoxDecoration(
            color: LanguagesThemeHelper.getCardBg(isDark),
            borderRadius: BorderRadius.circular(12),
          ),
          child: DropdownButtonFormField<String>(
            initialValue: value,
            hint: Text(
              hint,
              style: TextStyle(
                color: LanguagesThemeHelper.getHintColor(isDark),
                fontSize: 15,
              ),
            ),
            isExpanded: true,
            icon: Padding(
              padding: const EdgeInsets.only(right: 10),
              child: Icon(
                Icons.keyboard_arrow_down_rounded,
                color: LanguagesThemeHelper.getDropdownIconColor(isDark),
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
                  style: TextStyle(
                    fontSize: 16,
                    color: LanguagesThemeHelper.getBodyText(isDark),
                  ),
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
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: LanguagesThemeHelper.getAccentColor(),
          foregroundColor: Colors.white,
          shadowColor: LanguagesThemeHelper.getAccentColor().withValues(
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
    setState(() {
      _selectedLanguage = null;
      _selectedProficiency = null;
    });
  }
}
