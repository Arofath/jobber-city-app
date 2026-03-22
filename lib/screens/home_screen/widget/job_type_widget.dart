import 'package:flutter/material.dart';

class JobTypeWidget extends StatelessWidget {
  const JobTypeWidget({super.key, required this.jobType});

  final String jobType;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final borderColor = isDark
        ? const Color(0xFF555555)
        : const Color(0xFF757575);
    final textColor = isDark
        ? const Color(0xFFDDDDDD)
        : const Color(0xFF212121);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(width: 0.5, color: borderColor, strokeAlign: 0),
      ),
      child: Text(
        jobType,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: textColor,
        ),
      ),
    );
  }
}
