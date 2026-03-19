import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart'; // ✅ Required for .tr

class EditContactInfoScreen extends StatefulWidget {
  const EditContactInfoScreen({super.key});

  @override
  State<EditContactInfoScreen> createState() => _EditContactInfoScreenState();
}

class _EditContactInfoScreenState extends State<EditContactInfoScreen> {
  String? selectedCity;
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  final List<String> cities = [
    'city_phnom_penh',
    'city_siem_reap',
    'city_battambang',

    'city_kampong_cham',
    'city_kampot',
    'city_kep',
    'city_bavet',
    'city_pursat',
    'city_takeo',
    'city_svay_rieng',
    'city_prey_veng',
    'city_kratie',
    'city_stung_treng',
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = Theme.of(context).scaffoldBackgroundColor;
    final titleColor = isDark ? Colors.white : Colors.black;
    final subtitleColor = isDark
        ? const Color(0xFF9FB0C0)
        : Colors.grey.shade800;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: bgColor,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: titleColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'contact_info_title'.tr,
          style: TextStyle(
            color: titleColor,
            fontSize: 22,
            fontWeight: FontWeight.bold,
            height: 1.3, // Prevents Khmer clipping
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'address_label'.tr,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w500,
                color: subtitleColor,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 10),
            _buildCityField(),
            const SizedBox(height: 23),

            Text(
              'phone_label'.tr,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w500,
                color: subtitleColor,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 10),
            _buildPhoneNumberField(),
            const SizedBox(height: 23),
            Text(
              'email_label'.tr,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w500,
                color: subtitleColor,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 10),
            _buildEmailField(),
            const Spacer(),

            _buildButton(),
            const SizedBox(height: 15),
          ],
        ),
      ),
    );
  }

  Widget _buildEmailField() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : Colors.black;
    final mutedColor = isDark ? const Color(0xFF6B7A8A) : Colors.grey;

    return TextField(
      controller: _emailController,
      style: TextStyle(
        fontSize: 16,
        fontWeight: _emailController.text.isNotEmpty
            ? FontWeight.w600
            : FontWeight.w400,
        color: _emailController.text.isNotEmpty ? textColor : mutedColor,
        height: 1.4,
      ),
      decoration: _inputDecoration('email_label'.tr).copyWith(
        prefixIcon: Padding(
          padding: const EdgeInsets.only(left: 19, right: 12),
          child: Icon(
            Icons.email_outlined,
            color: _emailController.text.isNotEmpty ? textColor : mutedColor,
          ),
        ),
      ),
      onChanged: (value) => setState(() {}),
    );
  }

  Widget _buildPhoneNumberField() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : Colors.black;
    final mutedColor = isDark ? const Color(0xFF6B7A8A) : Colors.grey;

    return TextField(
      controller: _phoneController,
      keyboardType: TextInputType.phone,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      style: TextStyle(
        fontSize: 16,
        fontWeight: _phoneController.text.isNotEmpty
            ? FontWeight.w600
            : FontWeight.w400,
        color: _phoneController.text.isNotEmpty ? textColor : mutedColor,
        height: 1.4,
      ),
      decoration: _inputDecoration('phone_label'.tr).copyWith(
        prefixIcon: Padding(
          padding: const EdgeInsets.only(left: 19, right: 12),
          child: Icon(
            Icons.phone,
            color: _phoneController.text.isNotEmpty ? textColor : mutedColor,
          ),
        ),
      ),
      onChanged: (value) => setState(() {}),
    );
  }

  InputDecoration _inputDecoration(String hint) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final inputBg = isDark ? const Color(0xFF2A2D36) : Colors.grey.shade100;
    final mutedColor = isDark ? const Color(0xFF6B7A8A) : Colors.grey;

    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: mutedColor,
        height: 1.4,
      ),
      filled: true,
      fillColor: inputBg,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: BorderSide.none,
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 17),
    );
  }

  Widget _buildCityField() {
    return GestureDetector(
      onTap: () => _showCityPicker(context),
      child: _selectBox(
        // Check if selectedCity is null, if not display the translated name
        text: selectedCity != null ? selectedCity!.tr : 'select_address'.tr,
        selected: selectedCity != null,
      ),
    );
  }

  void _showCityPicker(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final sheetBg = isDark ? const Color(0xFF1F222A) : Colors.white;
    final textColor = isDark ? Colors.white : Colors.black;

    showModalBottomSheet(
      context: context,
      backgroundColor: sheetBg,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        return Column(
          children: [
            const SizedBox(height: 12),
            Text(
              'select_address_picker'.tr,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: textColor,
                height: 1.4,
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: cities.length,
                itemBuilder: (_, index) {
                  return ListTile(
                    title: Text(
                      cities[index].tr, // ✅ FIXED: Added .tr to display Khmer
                      style: TextStyle(color: textColor, height: 1.4),
                    ),
                    onTap: () {
                      setState(() {
                        selectedCity = cities[index]; // Store the KEY
                      });
                      Navigator.pop(context);
                    },
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _selectBox({
    required String text,
    required bool selected,
    IconData? icon,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final inputBg = isDark ? const Color(0xFF2A2D36) : Colors.grey.shade100;
    final textColor = isDark ? Colors.white : Colors.black;
    final mutedColor = isDark ? const Color(0xFF6B7A8A) : Colors.grey;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
      decoration: BoxDecoration(
        color: inputBg,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Icon(
            icon ?? Icons.location_on,
            color: selected ? textColor : mutedColor,
          ),
          const SizedBox(width: 17),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 16,
                fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                color: selected ? textColor : mutedColor,
                height: 1.4,
              ),
            ),
          ),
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
          backgroundColor: const Color(0xFF2E5BFF),
          foregroundColor: Colors.white,
          shadowColor: const Color(0xFF2E5BFF).withOpacity(0.3),
          elevation: 8,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
        onPressed: () {},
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
}
