import 'package:flutter/material.dart';
import 'package:get/get.dart'; // REQUIRED

class ApplicationIssuesScreen extends StatefulWidget {
  const ApplicationIssuesScreen({super.key});

  @override
  State<ApplicationIssuesScreen> createState() =>
      _ApplicationIssuesScreenState();
}

class _ApplicationIssuesScreenState extends State<ApplicationIssuesScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  String? _selectedCategory;
  String? _selectedPriority;

  // Use keys for dynamic items so they translate correctly
  final List<String> _categories = const [
    'cat_login',
    'cat_profile',
    'cat_job',
    'cat_payment',
    'cat_notif',
    'cat_other',
  ];

  final List<String> _priorities = const ['prio_low', 'prio_med', 'prio_high'];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final inputFill = isDark ? const Color(0xFF1A1D29) : Colors.grey[100];

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        scrolledUnderElevation: 0,
        backgroundColor: theme.scaffoldBackgroundColor,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: theme.iconTheme.color, size: 28),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'app_issues_title'.tr,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: theme.textTheme.titleLarge?.color,
            height: 1.3,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        const SizedBox(height: 10),
                        _buildDropdownField(
                          label: 'category'.tr,
                          value: _selectedCategory,
                          items: _categories,
                          fillColor: inputFill,
                          onChanged: (v) =>
                              setState(() => _selectedCategory = v),
                          validator: (v) => (v == null || v.isEmpty)
                              ? 'err_select_category'.tr
                              : null,
                        ),
                        const SizedBox(height: 16),
                        _buildDropdownField(
                          label: 'priority'.tr,
                          value: _selectedPriority,
                          items: _priorities,
                          fillColor: inputFill,
                          onChanged: (v) =>
                              setState(() => _selectedPriority = v),
                          validator: (v) => (v == null || v.isEmpty)
                              ? 'err_select_priority'.tr
                              : null,
                        ),
                        const SizedBox(height: 16),
                        _buildTextField(
                          controller: _titleController,
                          hintText: 'issue_title_hint'.tr,
                          fillColor: inputFill,
                          validator: (v) => (v == null || v.trim().isEmpty)
                              ? 'err_enter_title'.tr
                              : null,
                        ),
                        const SizedBox(height: 16),
                        _buildTextField(
                          controller: _descriptionController,
                          hintText: 'issue_desc_hint'.tr,
                          fillColor: inputFill,
                          maxLines: 6,
                          validator: (v) => (v == null || v.trim().length < 10)
                              ? 'err_desc_length'.tr
                              : null,
                        ),
                        const SizedBox(height: 16),
                        _buildAttachmentCard(theme, isDark),
                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: _submit,
                  child: Text(
                    'submit'.tr,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAttachmentCard(ThemeData theme, bool isDark) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A1D29) : Colors.grey[100],
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.attach_file, color: theme.iconTheme.color),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'attachment'.tr,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: theme.textTheme.bodyLarge?.color,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'attachment_desc'.tr,
                  style: TextStyle(
                    fontSize: 13,
                    color: theme.textTheme.bodyMedium?.color?.withOpacity(0.7),
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.add_photo_alternate_outlined,
                    size: 18,
                  ),
                  label: Text('add_screenshot'.tr),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.blue,
                    side: const BorderSide(color: Colors.blue, width: 1.5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    required Color? fillColor,
    String? Function(String?)? validator,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      style: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: Theme.of(context).textTheme.bodyLarge?.color,
      ),
      validator: validator,
      decoration: InputDecoration(
        hintText: hintText,
        filled: true,
        fillColor: fillColor,
        hintStyle: const TextStyle(
          fontSize: 15,
          color: Colors.grey,
          height: 1.5,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 16,
        ),
      ),
    );
  }

  Widget _buildDropdownField({
    required String label,
    required String? value,
    required List<String> items,
    required Color? fillColor,
    required void Function(String?) onChanged,
    String? Function(String?)? validator,
  }) {
    return DropdownButtonFormField<String>(
      value: value,
      validator: validator,
      icon: Icon(
        Icons.keyboard_arrow_down,
        color: Theme.of(context).iconTheme.color,
      ),
      decoration: InputDecoration(
        hintText: label,
        filled: true,
        fillColor: fillColor,
        hintStyle: const TextStyle(
          fontSize: 15,
          color: Colors.grey,
          height: 1.5,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 12,
        ),
      ),
      items: items
          .map(
            (e) => DropdownMenuItem<String>(
              value: e,
              child: Text(
                e.tr, // Translate the key
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).textTheme.bodyLarge?.color,
                  height: 1.4,
                ),
              ),
            ),
          )
          .toList(),
      onChanged: onChanged,
    );
  }

  void _submit() {
    final isValid = _formKey.currentState?.validate() ?? false;
    if (!isValid) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('success_submit'.tr, style: const TextStyle(height: 1.5)),
      ),
    );

    Navigator.pop(context);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }
}
