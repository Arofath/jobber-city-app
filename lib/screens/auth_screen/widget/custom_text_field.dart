// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:jobber_city_app/utils/theme/app_colors.dart';

// ── Adaptive Tokens (Pure Dark Mode) ──────────────────────────
class _Tok {
  static Color fillNormal(bool d) =>
      d ? const Color(0xFF1E1E1E) : Colors.grey.shade100;
  // ពណ៌ Background ពេលចុច (Focus)
  static Color fillFocus(bool d) => d
      ? const Color(0xFF2E5BFF).withOpacity(0.1)
      : AppColors.textfieldselected;
  static Color borderNormal(bool d) =>
      d ? const Color(0xFF383838) : Colors.grey.shade100;
  static Color text(bool d) => d ? Colors.white : Colors.black87;
  static Color hint(bool d) => d ? const Color(0xFF757575) : Colors.grey;
  static Color iconNormal(bool d) =>
      d ? const Color(0xFF8C8C8C) : AppColors.textSecondary;
  static Color primary(bool d) =>
      d ? const Color(0xFF6B94FF) : AppColors.primaryColor;
}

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
    // 🌟 ឆែក Theme បច្ចុប្បន្ន
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return TextFormField(
      controller: widget.controller,
      focusNode: _focusNode,
      obscureText: widget.isPassword ? _obscureText : false,
      validator: widget.validator,

      // 🌟 ត្រូវប្រាកដថាអក្សរដែលវាយចូលប្រែពណ៌ទៅជាពណ៌សពេល Dark Mode
      style: TextStyle(color: _Tok.text(isDark), fontSize: 15),
      cursorColor: _Tok.primary(isDark),

      decoration: InputDecoration(
        hintText: widget.hintText,
        hintStyle: TextStyle(color: _Tok.hint(isDark)),

        // ប្តូរពណ៌ Icon តាមស្ថានភាព Focus
        prefixIcon: widget.prefixIcon != null
            ? Padding(
                padding: const EdgeInsets.all(12.0),
                child: Image.asset(
                  widget.prefixIcon!,
                  height: 20,
                  width: 20,
                  color: _focusNode.hasFocus
                      ? _Tok.primary(isDark)
                      : _Tok.iconNormal(isDark),
                ),
              )
            : null,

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
                      ? _Tok.primary(isDark)
                      : _Tok.iconNormal(
                          isDark,
                        ), // ប្រើ iconNormal ជំនួស Colors.black
                ),
              )
            : null,

        filled: true,
        // 🌟 ប្តូរពណ៌ផ្ទៃខាងក្រោយ ទាំងពេល Focus និងធម្មតា
        fillColor: _focusNode.hasFocus
            ? _Tok.fillFocus(isDark)
            : _Tok.fillNormal(isDark),

        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 15,
        ),

        // 🌟 ពណ៌ Border
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: _Tok.borderNormal(isDark)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: _Tok.primary(isDark), width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.redAccent, width: 1.5),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.redAccent, width: 1.5),
        ),
      ),
    );
  }
}
