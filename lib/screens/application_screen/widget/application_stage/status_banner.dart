import 'package:flutter/material.dart';
import 'package:jobber_city_app/data/application_data/applicationsList.dart';

// ── Adaptive Tokens (Pure Dark Mode) ──────────────────────────
class _Tok {
  static Color surface(bool d) => d ? const Color(0xFF1E1E1E) : Colors.white;
  static Color border(bool d) =>
      d ? const Color(0xFF383838) : Colors.transparent;
}

class StatusBanner extends StatelessWidget {
  final Applicationslist args;
  const StatusBanner({super.key, required this.args});

  @override
  Widget build(BuildContext context) {
    // 🌟 ឆែក Theme បច្ចុប្បន្ន
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: _Tok.surface(isDark), // 🌟 ពណ៌ Background
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: _Tok.border(isDark), // 🌟 បន្ថែមបន្ទាត់គែមពេល Dark
          width: 0.75,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(
              isDark ? 0.25 : 0.04,
            ), // 🌟 ដំឡើងស្រមោល
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        children: [
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(
              color: args.statusColor,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 12),
          Text(
            args.status,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: args.statusColor,
            ),
          ),
          const Spacer(),
          Container(
            decoration: BoxDecoration(
              // 🌟 ដំឡើង Opacity បន្តិចពេល Dark Mode ដើម្បីឱ្យឃើញពណ៌ច្បាស់
              color: args.bgColor.withOpacity(isDark ? 0.25 : 0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: Text(
              'Active',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: args.statusColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
