// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:jobber_city_app/utils/theme/app_colors.dart';

class CustomTextField extends StatefulWidget {
  const CustomTextField({
    super.key,
    required this.hintText,
    this.prefixIcon,
    this.isPassword = false,
    this.controller,
    this.validator,
  });

  final String hintText;
  final String? prefixIcon;
  final bool isPassword;
  final TextEditingController? controller;
  final String? Function(String? value)? validator;

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool _obscureText = true;
  // បង្កើត FocusNode
  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.isPassword;
    _focusNode = FocusNode();

    // បន្ថែម Listener ដើម្បីឱ្យ UI rebuild ពេល Focus ប្តូរ
    _focusNode.addListener(_onFocusChange);
  }

  // បង្កើត function ឡែកដើម្បីងាយស្រួលគ្រប់គ្រង
  void _onFocusChange() {
    setState(() {
      // វានឹង rebuild គ្រប់ពេលដែលយើងចុចចូល ឬចុចចេញពី TextField
    });
  }

  @override
  void dispose() {
    // ត្រូវតែ dispose focusNode ជានិច្ច
    _focusNode.removeListener(_onFocusChange);
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      focusNode: _focusNode, // ប្រើ focusNode ដែលយើងបានបង្កើត
      obscureText: widget.isPassword ? _obscureText : false,
      validator: widget.validator,
      decoration: InputDecoration(
        hintText: widget.hintText,
        hintStyle: const TextStyle(color: Colors.grey),

        // ប្តូរពណ៌ Icon តាមស្ថានភាព Focus (Optional ប៉ុន្តែស្អាតជាង)
        prefixIcon: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Image.asset(
            widget.prefixIcon!,
            height: 20,
            width: 20,
            color: _focusNode.hasFocus
                ? AppColors.primaryColor
                : AppColors.textSecondary,
          ),
        ),

        suffixIcon: widget.isPassword
            ? IconButton(
                onPressed: () {
                  setState(() {
                    _obscureText = !_obscureText;
                  });
                },
                icon: Icon(
                  _obscureText ? Icons.visibility_off : Icons.visibility,
                  color: _focusNode.hasFocus
                      ? AppColors.primaryColor
                      : Colors.black,
                ),
              )
            : null,

        filled: true,
        // កន្លែងនេះនឹងប្តូរពណ៌ផ្ទៃខាងក្រោយ
        fillColor: _focusNode.hasFocus
            ? AppColors
                  .textfieldselected // ពណ៌ពេល Focus (ឧទាហរណ៍៖ ពណ៌ខៀវស្រាល)
            : Colors.grey.shade100, // ពណ៌ពេលអត់ Focus (ប្រផេះស្រាល)

        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 15,
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade100),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColors.primaryColor, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.red, width: 2),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.red, width: 2),
        ),
      ),
    );
  }
}
