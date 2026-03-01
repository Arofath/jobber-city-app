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

  static const Color _required = Color(0xFFE53935);
  static const Color _muted = Color(0xFF8C8C8C);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: _muted,
            letterSpacing: 0.2,
          ),
        ),
        if (required) ...[
          const SizedBox(width: 3),
          const Text(
            '*',
            style: TextStyle(
              fontSize: 12,
              color: _required,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ],
    );
  }
}
