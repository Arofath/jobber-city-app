import 'package:flutter/material.dart';
import 'package:get/get.dart'; // REQUIRED
import 'package:jobber_city_app/utils/theme/languages_theme_helper.dart';
import '../../utils/theme/asset_icon.dart';

class LanguagesScreen extends StatefulWidget {
  const LanguagesScreen({super.key});

  @override
  State<LanguagesScreen> createState() => _LanguagesScreenState();
}

class _LanguagesScreenState extends State<LanguagesScreen> {
  // We store the Translation KEY, not the hardcoded string
  String? _selectedLanguage;
  String? _selectedProficiency;

  // Keys that map to AppTranslations
  final List<String> _languages = [
    'lang_khmer',
    'lang_english_us',
    'lang_english_uk',
    'lang_spanish',
    'lang_french',
    'lang_german',
    'lang_chinese',
    'lang_arabic',
    'lang_hindi',
    'lang_portuguese',
    'lang_russian',
    'lang_japanese',
  ];

  final List<String> _proficiencyLevels = [
    'prof_elementary',
    'prof_limited',
    'prof_professional',
    'prof_full',
    'prof_native',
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
          'lang_screen_title'.tr,
          style: TextStyle(
            color: LanguagesThemeHelper.getTitleColor(isDark),
            fontSize: 20,
            fontWeight: FontWeight.w600,
            height: 1.3, // Prevents Khmer clipping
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
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 20),

                      // Language Selection
                      _buildDropdownSection(
                        label: 'label_language'.tr,
                        value: _selectedLanguage,
                        items: _languages,
                        onChanged: (val) =>
                            setState(() => _selectedLanguage = val),
                        hint: 'hint_select_lang'.tr,
                      ),

                      const SizedBox(height: 28),

                      // Proficiency Selection
                      _buildDropdownSection(
                        label: 'label_proficiency'.tr,
                        value: _selectedProficiency,
                        items: _proficiencyLevels,
                        onChanged: (val) =>
                            setState(() => _selectedProficiency = val),
                        hint: 'hint_select_prof'.tr,
                      ),

                      const SizedBox(height: 48),
                    ],
                  ),
                ),
              ),
              _buildButton(),
              const SizedBox(height: 20),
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
            height: 1.4,
          ),
        ),
        const SizedBox(height: 10),
        Container(
          decoration: BoxDecoration(
            color: LanguagesThemeHelper.getCardBg(isDark),
            borderRadius: BorderRadius.circular(12),
          ),
          child: DropdownButtonFormField<String>(
            value: value,
            hint: Text(
              hint,
              style: TextStyle(
                color: LanguagesThemeHelper.getHintColor(isDark),
                fontSize: 15,
                height: 1.4,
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
            // Map keys to translated widgets
            items: items.map((String key) {
              return DropdownMenuItem<String>(
                value: key,
                child: Text(
                  key.tr, // ✅ This will show localized text
                  style: TextStyle(
                    fontSize: 16,
                    color: LanguagesThemeHelper.getBodyText(isDark),
                    height: 1.4,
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
          shadowColor: LanguagesThemeHelper.getAccentColor().withOpacity(0.3),
          elevation: 8,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),
        ),
        onPressed: () {
          // Save logic
        },
        child: Text(
          "save_btn".tr,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            height: 1.4,
          ),
        ),
      ),
    );
  }

  void _clearAllData() {
    setState(() {
      _selectedLanguage = null;
      _selectedProficiency = null;
    });
  }
}
