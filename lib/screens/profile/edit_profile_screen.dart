import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  XFile? _pickedFile;
  final ImagePicker _picker = ImagePicker();

  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _middleNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();

  String? selectedPosition;
  final List<String> positions = [
    'Software Engineer',
    'UI/UX Designer',
    'Product Manager',
    'Data Analyst',
    'Marketing Manager',
    'Sales Representative',
    'Customer Support',
    'HR Manager',
    'Financial Analyst',
    'Project Manager',
    'Business Analyst',
    'Operations Manager',
    'Quality Assurance',
    'DevOps Engineer',
    'Full Stack Developer',
  ];

  /// IMAGE PICKING LOGIC
  Future<void> _pickImage() async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 50, // Compress for storage
    );
    if (image != null) {
      setState(() {
        _pickedFile = image;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    // Get arguments passed from ProfileScreen
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final args =
          ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
      if (args != null) {
        setState(() {
          _firstNameController.text = args['firstName'] ?? '';
          _middleNameController.text = args['middleName'] ?? '';
          _lastNameController.text = args['lastName'] ?? '';
          selectedPosition = args['position'];
          if (args['avatarPath'] != null) {
            _pickedFile = XFile(args['avatarPath']);
          }
        });
      }
    });
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _middleNameController.dispose();
    _lastNameController.dispose();
    super.dispose();
  }

  void _saveAndReturn() {
    Navigator.pop(context, {
      'firstName': _firstNameController.text,
      'middleName': _middleNameController.text,
      'lastName': _lastNameController.text,
      'position': selectedPosition,
      'avatarPath': _pickedFile?.path,
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Profile',
          style: TextStyle(
            color: Colors.black,
            fontSize: 24,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Column(
            children: [
              _buildProfileAvatar(),
              SizedBox(height: 20),
              _buildLine(),
              const SizedBox(height: 20),
              _buildTextField('First Name', _firstNameController),
              const SizedBox(height: 20),

              _buildTextField('Middle Name', _middleNameController),
              const SizedBox(height: 20),
              _buildTextField('Last Name', _lastNameController),
              const SizedBox(height: 20),

              _buildPositionField(),
              const Spacer(),
              _buildButton(),
              SizedBox(height: 25),
            ],
          ),
        ),
      ),
    );
  }
  // ================= POSITION =================

  Widget _buildPositionField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Current Position',
          style: const TextStyle(
            fontSize: 16,
            color: Colors.black54,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 10),
        GestureDetector(
          onTap: () => _showPositionPicker(context),
          child: _selectBox(
            text: selectedPosition ?? 'Select Position',
            selected: selectedPosition != null,
          ),
        ),
      ],
    );
  }

  void _showPositionPicker(BuildContext context) {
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
              'Select Position',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: positions.length,
                itemBuilder: (_, index) {
                  return ListTile(
                    title: Text(positions[index]),
                    onTap: () {
                      setState(() {
                        selectedPosition = positions[index];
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
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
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
              fontWeight: selected ? FontWeight.bold : FontWeight.w300,
              color: selected ? Colors.black : Colors.grey,
            ),
          ),
          Icon(
            icon ?? Icons.keyboard_arrow_down,
            color: selected ? Colors.black : Colors.grey,
          ),
        ],
      ),
    );
  }

  Widget _buildLine() => Divider(thickness: 1.5, color: Colors.grey[200]);

  Widget _buildProfileAvatar() {
    return Center(
      child: Stack(
        children: [
          CircleAvatar(
            radius: 70,
            backgroundColor: const Color(0XFFF5F5F8),
            backgroundImage: _pickedFile != null
                ? (kIsWeb
                      ? NetworkImage(_pickedFile!.path)
                      : FileImage(File(_pickedFile!.path)) as ImageProvider)
                : null,
            child: _pickedFile == null
                ? Icon(Icons.person, size: 80, color: Colors.grey[300])
                : null,
          ),
          Positioned(
            bottom: 0,
            right: 0,
            child: GestureDetector(
              onTap: _pickImage,
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0XFF3476FE),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.white, width: 2),
                ),
                child: const Icon(Icons.edit, color: Colors.white, size: 20),
              ),
            ),
          ),
        ],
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
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
          decoration: _inputDecoration(hint),
        ),
      ],
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w300,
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
        onPressed: _saveAndReturn,
        child: const Text(
          "Save",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
        ),
      ),
    );
  }
}
