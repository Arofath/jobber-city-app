import 'package:flutter/material.dart';

class FieldRow extends StatelessWidget {
  final Widget left;
  final Widget right;
  const FieldRow({super.key, required this.left, required this.right});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: left),
        const SizedBox(width: 12),
        Expanded(child: right),
      ],
    );
  }
}

// ── Field Label ───────────────────────────────────────────────
class FieldLabel extends StatelessWidget {
  final String label;
  final bool required;
  const FieldLabel({super.key, required this.label, this.required = false});

  @override
  Widget build(BuildContext context) {
    // 🌟 ឆែកមើលថាតើ App កំពុងប្រើប្រាស់ Dark Mode ឬអត់
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // 🌟 កំណត់ពណ៌ឱ្យប្រែប្រួលតាម Theme
    final mutedColor = isDark
        ? const Color(0xFF757575)
        : const Color(0xFF8C8C8C);
    // ប្រើពណ៌ក្រហមឱ្យភ្លឺជាងមុនបន្តិចពេល Dark Mode ដើម្បិឱ្យងាយស្រួលមើល
    final requiredColor = isDark
        ? const Color(0xFFEF5350)
        : const Color(0xFFE53935);

    return Row(
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: mutedColor,
            letterSpacing: 0.2,
          ),
        ),
        if (required) ...[
          const SizedBox(width: 3),
          Text(
            '*',
            style: TextStyle(
              fontSize: 12,
              color: requiredColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ],
    );
  }
}
