import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class PersonalInformationScreen extends StatefulWidget {
  const PersonalInformationScreen({super.key});

  @override
  State<PersonalInformationScreen> createState() =>
      _PersonalInformationScreenState();
}

class _PersonalInformationScreenState extends State<PersonalInformationScreen> {
  DateTime? selectedDate;
  String? selectedCity;
  String? selectedGender;
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  final List<String> cities = [
    'city_phnom_penh',
    'city_banteay_meanchey',
    'city_battambang',
    'city_kampong_cham',
    'city_kampong_chhnang',
    'city_kampong_speu',
    'city_kampong_thom',
    'city_kampot',
    'city_kandal',
    'city_kep',
    'city_koh_kong',
    'city_kratie',
    'city_mondulkiri',
    'city_oddar_meanchey',
    'city_pailin',
    'city_preah_sihanouk',
    'city_preah_vihear',
    'city_prey_veng',
    'city_pursat',
    'city_ratanakiri',
    'city_siem_reap',
    'city_stung_treng',
    'city_svay_rieng',
    'city_takeo',
    'city_tboung_khmum',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        scrolledUnderElevation: 0,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: Theme.of(context).iconTheme.color,
            size: 28,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'personal_info_title'.tr,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 22,
            color: Theme.of(context).textTheme.titleLarge?.color,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 25),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    _buildTextField('full_name'.tr),
                    const SizedBox(height: 16),
                    _buildTextField('nick_name'.tr),
                    const SizedBox(height: 16),
                    _buildDateField(),
                    const SizedBox(height: 16),
                    _buildGenderField(),
                    const SizedBox(height: 16),
                    _buildEmailField(),
                    const SizedBox(height: 16),
                    _buildPhoneNumberField(),
                    const SizedBox(height: 16),
                    _buildCityField(),
                    const SizedBox(height: 16),
                    _buildTextField('job_title'.tr),
                    const SizedBox(height: 20),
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

  Widget _buildTextField(String hint) {
    return TextField(
      style: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Theme.of(context).textTheme.bodyLarge?.color,
      ),
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: Theme.of(context).brightness == Brightness.dark
            ? const Color(0xFF1A1D29)
            : Colors.grey[100],
        hintStyle: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w200,
          color: Colors.grey,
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
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 17,
        ),
      ),
    );
  }

  Widget _buildEmailField() {
    return TextField(
      controller: _emailController,
      style: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Theme.of(context).textTheme.bodyLarge?.color,
      ),
      onChanged: (value) => setState(() {}),
      decoration: InputDecoration(
        hintText: 'email'.tr,
        filled: true,
        fillColor: Theme.of(context).brightness == Brightness.dark
            ? const Color(0xFF1A1D29)
            : Colors.grey[100],
        hintStyle: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w200,
          color: Colors.grey,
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
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 17,
        ),
        suffixIcon: Padding(
          padding: const EdgeInsets.only(right: 10),
          child: Icon(
            Icons.email_outlined,
            color: _emailController.text.isNotEmpty
                ? Theme.of(context).iconTheme.color
                : Colors.grey,
          ),
        ),
      ),
    );
  }

  Widget _buildPhoneNumberField() {
    return TextField(
      controller: _phoneController,
      style: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Theme.of(context).textTheme.bodyLarge?.color,
      ),
      keyboardType: TextInputType.phone,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      onChanged: (value) => setState(() {}),
      decoration: InputDecoration(
        hintText: 'phone_number'.tr,
        filled: true,
        fillColor: Theme.of(context).brightness == Brightness.dark
            ? const Color(0xFF1A1D29)
            : Colors.grey[100],
        hintStyle: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w200,
          color: Colors.grey,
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
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 17,
        ),
        suffixIcon: Padding(
          padding: const EdgeInsets.only(right: 10),
          child: Icon(
            Icons.phone,
            color: _phoneController.text.isNotEmpty
                ? Theme.of(context).iconTheme.color
                : Colors.grey,
          ),
        ),
      ),
    );
  }

  Widget _buildDateField() {
    return GestureDetector(
      onTap: () => _selectDate(context),
      child: _selectBox(
        text: selectedDate == null
            ? 'dob'.tr
            : '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}',
        selected: selectedDate != null,
        icon: Icons.calendar_today,
      ),
    );
  }

  Future<void> _selectDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      initialDate: selectedDate ?? DateTime.now(),
    );
    if (picked != null) {
      setState(() => selectedDate = picked);
    }
  }

  Widget _buildGenderField() {
    return GestureDetector(
      onTap: () => _showGenderPicker(context),
      child: _selectBox(
        text: selectedGender == null ? 'gender'.tr : selectedGender!.tr,
        selected: selectedGender != null,
      ),
    );
  }

  void _showGenderPicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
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
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'select_gender'.tr,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              ListTile(
                title: Text('male'.tr),
                onTap: () {
                  setState(() => selectedGender = 'male');
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title: Text('female'.tr),
                onTap: () {
                  setState(() => selectedGender = 'female');
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildCityField() {
    return GestureDetector(
      onTap: () => _showCityPicker(context),
      child: _selectBox(
        text: selectedCity == null ? 'select_city'.tr : selectedCity!.tr,
        selected: selectedCity != null,
      ),
    );
  }

  void _showCityPicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        return Column(
          children: [
            const SizedBox(height: 12),
            Text(
              'select_city'.tr,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: cities.length,
                itemBuilder: (_, index) {
                  return ListTile(
                    title: Text(cities[index].tr),
                    onTap: () {
                      setState(() {
                        selectedCity = cities[index];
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
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A1D29) : Colors.grey[100],
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            text,
            style: TextStyle(
              fontSize: 18,
              fontWeight: selected ? FontWeight.bold : FontWeight.w300,
              color: selected ? theme.textTheme.bodyLarge?.color : Colors.grey,
            ),
          ),
          Icon(
            icon ?? Icons.keyboard_arrow_down,
            color: selected ? theme.iconTheme.color : Colors.grey,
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
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          shadowColor: Colors.blue.withValues(alpha: 0.3),
          elevation: 8,
        ),
        onPressed: () {},
        child: Text(
          "save".tr,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _emailController.dispose();
    super.dispose();
  }
}
