import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ExectedSalaryScreen extends StatefulWidget {
  const ExectedSalaryScreen({super.key});

  @override
  State<ExectedSalaryScreen> createState() => _ExectedSalaryScreenState();
}

class _ExectedSalaryScreenState extends State<ExectedSalaryScreen> {
  final TextEditingController _minController = TextEditingController();
  final TextEditingController _maxController = TextEditingController();
  String? selectedCurrency;
  String? selectedFrequency;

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
          'Expected Salary',
          style: TextStyle(
            color: Colors.black,
            fontSize: 24,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTextField('Minimum', _minController),
            const SizedBox(height: 20),
            _buildTextField('Maximum', _maxController),
            const SizedBox(height: 20),
            Text(
              'Currency',
              style: TextStyle(
                fontSize: 16,
                color: Colors.black54,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 10),
            _buildCurrencyField(),
            const SizedBox(height: 20),
            Text(
              'Frequency',
              style: TextStyle(
                fontSize: 16,
                color: Colors.black54,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 10),
            _buildFrequencyField(),
            Spacer(),
            _buildButton(),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(String hint, TextEditingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          hint,
          style: const TextStyle(
            fontSize: 16,
            color: Colors.black54,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          style: TextStyle(
            fontSize: 16,
            fontWeight: controller.text.isNotEmpty
                ? FontWeight.w600
                : FontWeight.w400,
            color: controller.text.isNotEmpty ? Colors.black : Colors.grey,
          ),
          decoration: _inputDecoration(hint),
          onChanged: (value) {
            setState(() {});
          },
        ),
      ],
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: "Enter ${hint.toLowerCase()} salary",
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
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 19),
    );
  }

  // ================= Currency =================

  Widget _buildCurrencyField() {
    return GestureDetector(
      onTap: () => _showCurrencyPicker(context),
      child: _selectBox(
        text: selectedCurrency ?? 'Currency',
        selected: selectedCurrency != null,
      ),
    );
  }

  void _showCurrencyPicker(BuildContext context) {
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
              const Text(
                'Select Currency',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              ListTile(
                title: const Text('USD'),
                onTap: () {
                  setState(() => selectedCurrency = 'USD');
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title: const Text('Riel'),
                onTap: () {
                  setState(() => selectedCurrency = 'Riel');
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  // ================= Frequency =================

  Widget _buildFrequencyField() {
    return GestureDetector(
      onTap: () => _showFrequencyPicker(context),
      child: _selectBox(
        text: selectedFrequency ?? 'Frequency',
        selected: selectedFrequency != null,
      ),
    );
  }

  void _showFrequencyPicker(BuildContext context) {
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
                height: 3,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Select Frequency',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              ListTile(
                title: const Text('Hourly'),
                onTap: () {
                  setState(() => selectedFrequency = 'Hourly');
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title: const Text('Monthly'),
                onTap: () {
                  setState(() => selectedFrequency = 'Monthly');
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title: const Text('Yearly'),
                onTap: () {
                  setState(() => selectedFrequency = 'Yearly');
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  // ================= COMMON SELECT BOX =================

  Widget _selectBox({required String text, required bool selected}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 23, vertical: 15),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            text,
            style: TextStyle(
              fontSize: 16,
              fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
              color: selected ? Colors.black : Colors.grey,
            ),
          ),
          Icon(
            Icons.keyboard_arrow_down,
            color: selected ? Colors.black : Colors.grey,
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
        child: const Text(
          "Save",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
