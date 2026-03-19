import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:jobber_city_app/utils/theme/color_screen/salary_theme_helper.dart';
import 'package:jobber_city_app/utils/theme/languages_theme_helper.dart';
import 'package:get/get.dart'; // REQUIRED

class ExectedSalaryScreen extends StatefulWidget {
  const ExectedSalaryScreen({super.key});

  @override
  State<ExectedSalaryScreen> createState() => _ExectedSalaryScreenState();
}

class _ExectedSalaryScreenState extends State<ExectedSalaryScreen> {
  final TextEditingController _minController = TextEditingController();
  final TextEditingController _maxController = TextEditingController();

  // Store the Translation Key instead of raw English string
  String? selectedCurrency;
  String? selectedFrequency;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: SalaryThemeHelper.getScaffoldBg(isDark),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: SalaryThemeHelper.getScaffoldBg(isDark),
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: SalaryThemeHelper.getTitleColor(isDark),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'expected_salary_title'.tr,
          style: TextStyle(
            color: SalaryThemeHelper.getTitleColor(isDark),
            fontSize: 22,
            fontWeight: FontWeight.w600,
            height: 1.3, // Added height for Khmer script
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTextField('min_label'.tr, _minController),
            const SizedBox(height: 20),
            _buildTextField('max_label'.tr, _maxController),
            const SizedBox(height: 20),
            _buildSectionLabel('currency_label'.tr, isDark),
            const SizedBox(height: 10),
            _buildCurrencyField(),
            const SizedBox(height: 20),
            _buildSectionLabel('frequency_label'.tr, isDark),
            const SizedBox(height: 10),
            _buildFrequencyField(),
            const Spacer(),
            _buildButton(),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionLabel(String label, bool isDark) {
    return Text(
      label,
      style: TextStyle(
        fontSize: 16,
        color: SalaryThemeHelper.getSubtitleColor(isDark),
        fontWeight: FontWeight.w600,
        height: 1.4,
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 16,
            color: SalaryThemeHelper.getSubtitleColor(isDark),
            fontWeight: FontWeight.w600,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: SalaryThemeHelper.getBodyText(isDark),
            height: 1.4,
          ),
          decoration: _inputDecoration(
            'salary_hint'.trParams({'type': label.toLowerCase()}),
          ),
          onChanged: (_) => setState(() {}),
        ),
      ],
    );
  }

  InputDecoration _inputDecoration(String hint) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(
        fontSize: 15,
        color: SalaryThemeHelper.getHintColor(isDark),
        height: 1.4,
      ),
      filled: true,
      fillColor: SalaryThemeHelper.getCardBg(isDark),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: BorderSide.none,
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 19),
    );
  }

  // ================= Currency =================

  Widget _buildCurrencyField() {
    return GestureDetector(
      onTap: () => _showCurrencyPicker(context),
      child: _selectBox(
        // FIXED: Now uses .tr on the stored key
        text: selectedCurrency != null
            ? selectedCurrency!.tr
            : 'currency_label'.tr,
        selected: selectedCurrency != null,
      ),
    );
  }

  void _showCurrencyPicker(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    showModalBottomSheet(
      context: context,
      backgroundColor: SalaryThemeHelper.getCardBg(isDark),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        return Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: SalaryThemeHelper.getHandleColor(isDark),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'select_currency'.tr,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: SalaryThemeHelper.getTitleColor(isDark),
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 20),
              _buildCurrencyItem('curr_usd'), // FIXED: Passed key
              _buildCurrencyItem('curr_riel'), // FIXED: Passed key
            ],
          ),
        );
      },
    );
  }

  Widget _buildCurrencyItem(String key) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return ListTile(
      title: Text(
        key.tr,
        style: TextStyle(
          color: SalaryThemeHelper.getTitleColor(isDark),
          height: 1.4,
        ),
      ), // LOCALIZED
      onTap: () {
        setState(() => selectedCurrency = key); // Stores key
        Navigator.pop(context);
      },
    );
  }

  // ================= Frequency =================

  Widget _buildFrequencyField() {
    return GestureDetector(
      onTap: () => _showFrequencyPicker(context),
      child: _selectBox(
        text: selectedFrequency != null
            ? selectedFrequency!.tr
            : 'frequency_label'.tr,
        selected: selectedFrequency != null,
      ),
    );
  }

  void _showFrequencyPicker(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    showModalBottomSheet(
      context: context,
      backgroundColor: SalaryThemeHelper.getCardBg(isDark),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        return Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 3,
                decoration: BoxDecoration(
                  color: SalaryThemeHelper.getHandleColor(isDark),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'select_frequency'.tr,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: SalaryThemeHelper.getTitleColor(isDark),
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 20),
              _buildFreqItem('hourly'),
              _buildFreqItem('monthly'),
              _buildFreqItem('yearly'),
            ],
          ),
        );
      },
    );
  }

  Widget _buildFreqItem(String key) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return ListTile(
      title: Text(
        key.tr,
        style: TextStyle(
          color: SalaryThemeHelper.getTitleColor(isDark),
          height: 1.4,
        ),
      ),
      onTap: () {
        setState(() => selectedFrequency = key);
        Navigator.pop(context);
      },
    );
  }

  Widget _selectBox({required String text, required bool selected}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 23, vertical: 15),
      decoration: BoxDecoration(
        color: SalaryThemeHelper.getCardBg(isDark),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 16,
                fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                color: selected
                    ? SalaryThemeHelper.getBodyText(isDark)
                    : SalaryThemeHelper.getHintColor(isDark),
                height: 1.4,
              ),
            ),
          ),
          Icon(
            Icons.keyboard_arrow_down,
            color: SalaryThemeHelper.getHintColor(isDark),
            size: 20,
          ),
        ],
      ),
    );
  }

  Widget _buildButton() {
    return SizedBox(
      width: double.infinity,
      height: 54,
      child: ElevatedButton(
        onPressed: () => Navigator.pop(context),
        style: ElevatedButton.styleFrom(
          backgroundColor: SalaryThemeHelper.getAccentColor(),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        child: Text(
          "save_btn".tr,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            height: 1.4,
          ),
        ),
      ),
    );
  }
}
