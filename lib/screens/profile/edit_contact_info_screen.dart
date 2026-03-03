import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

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
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Contact Infomation',
          style: TextStyle(
            color: Colors.black,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Address',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w500,
                color: Colors.grey[800],
              ),
            ),
            const SizedBox(height: 10),
            _buildCityField(),
            const SizedBox(height: 23),

            Text(
              'Phone Number',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w500,
                color: Colors.grey[800],
              ),
            ),
            const SizedBox(height: 10),
            _buildPhoneNumberField(),
            const SizedBox(height: 23),
            Text(
              'Email',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w500,
                color: Colors.grey[800],
              ),
            ),
            const SizedBox(height: 10),
            _buildEmailField(),
            Spacer(),

            _buildButton(),
            SizedBox(height: 15),
          ],
        ),
      ),
    );
  }

  Widget _buildEmailField() {
    return TextField(
      controller: _emailController,
      style: TextStyle(
        fontSize: 16,
        fontWeight: _emailController.text.isNotEmpty
            ? FontWeight.w600
            : FontWeight.w400,
        color: _emailController.text.isNotEmpty ? Colors.black : Colors.grey,
      ),
      decoration: _inputDecoration('Email').copyWith(
        prefixIcon: Padding(
          padding: const EdgeInsets.only(left: 19, right: 12),
          child: Icon(
            Icons.email_outlined,
            color: _emailController.text.isNotEmpty
                ? Colors.black
                : Colors.grey,
          ),
        ),
      ),
      onChanged: (value) {
        setState(() {});
      },
    );
  }

  Widget _buildPhoneNumberField() {
    return TextField(
      controller: _phoneController,
      keyboardType: TextInputType.phone,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      style: TextStyle(
        fontSize: 16,
        fontWeight: _phoneController.text.isNotEmpty
            ? FontWeight.w600
            : FontWeight.w400,
        color: _phoneController.text.isNotEmpty ? Colors.black : Colors.grey,
      ),
      decoration: _inputDecoration('Phone Number').copyWith(
        prefixIcon: Padding(
          padding: const EdgeInsets.only(left: 19, right: 12),
          child: Icon(
            Icons.phone,
            color: _phoneController.text.isNotEmpty
                ? Colors.black
                : Colors.grey,
          ),
        ),
      ),
      onChanged: (value) {
        setState(() {
          _phoneController.text = value;
        });
      },
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: Colors.grey,
      ),
      filled: true,
      fillColor: Colors.grey[100],
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: BorderSide.none,
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 17),
    );
  }

  // ================= CITY =================

  Widget _buildCityField() {
    return GestureDetector(
      onTap: () => _showCityPicker(context),
      child: _selectBox(
        text: selectedCity ?? 'Select Address',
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
            const Text(
              'Select your address',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: cities.length,
                itemBuilder: (_, index) {
                  return ListTile(
                    title: Text(cities[index]),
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

  // ================= COMMON SELECT BOX =================

  Widget _selectBox({
    required String text,
    required bool selected,
    IconData? icon,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Icon(
            icon ?? Icons.location_on,
            color: selected ? Colors.black : Colors.grey,
          ),
          const SizedBox(width: 17),
          Text(
            text,
            style: TextStyle(
              fontSize: 16,
              fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
              color: selected ? Colors.black : Colors.grey,
            ),
          ),
        ],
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
}
