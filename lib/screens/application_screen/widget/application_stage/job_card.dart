import 'package:flutter/material.dart';
import 'package:jobber_city_app/data/application_data/applicationsList.dart';

// ── Adaptive Tokens (Pure Dark Mode) ──────────────────────────
class _Tok {
  static Color surface(bool d) => d ? const Color(0xFF1E1E1E) : Colors.white;
  static Color surfaceEl(bool d) =>
      d ? const Color(0xFF2C2C2C) : const Color(0xFFF5F4F0);
  static Color border(bool d) =>
      d ? const Color(0xFF383838) : Colors.transparent;
  static Color divider(bool d) =>
      d ? const Color(0xFF383838) : const Color(0xFFEEECE8);
  static Color ink(bool d) => d ? Colors.white : const Color(0xFF1A1A1A);
  static Color muted(bool d) =>
      d ? const Color(0xFFAAAAAA) : const Color(0xFF8C8C8C);
  static Color accent(bool d) =>
      d ? const Color(0xFF6B94FF) : const Color(0xFF2E5BFF);
  static Color tagBg(bool d) =>
      d ? const Color(0xFF2C2C2C) : const Color(0xFFF0EEE9);
  static Color tagText(bool d) =>
      d ? const Color(0xFFCCCCCC) : const Color(0xFF555555);
}

class JobCard extends StatelessWidget {
  final Applicationslist args;
  const JobCard({super.key, required this.args});

  @override
  Widget build(BuildContext context) {
    // 🌟 ឆែក Theme បច្ចុប្បន្ន
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: _Tok.surface(isDark), // 🌟 ពណ៌ Background កាត
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: _Tok.border(isDark), // បន្ថែមបន្ទាត់គែមតិចៗពេល Dark Mode
          width: 0.75,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(
              isDark ? 0.25 : 0.06,
            ), // ដំឡើងស្រមោលពេល Dark
            blurRadius: 20,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // Logo
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: _Tok.surfaceEl(isDark), // 🌟 ពណ៌ផ្ទៃ Logo
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: Image.asset(
                  args.logo,
                  width: args.width,
                  height: args.height,
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Title
            Text(
              args.title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: _Tok.ink(isDark), // 🌟 ពណ៌ចំណងជើង
                letterSpacing: -0.4,
              ),
            ),
            const SizedBox(height: 4),

            // Company
            Text(
              args.company,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: _Tok.accent(isDark), // 🌟 ពណ៌ឈ្មោះក្រុមហ៊ុន
              ),
            ),

            const SizedBox(height: 16),

            // Thin divider
            Container(height: 1, color: _Tok.divider(isDark)), // 🌟 ពណ៌ Divider

            const SizedBox(height: 16),

            // Location & Salary row
            _MetaChip(
              icon: Icons.location_on_outlined,
              label: args.location,
              color: _Tok.muted(isDark), // 🌟 ពណ៌ Location
            ),
            const SizedBox(height: 8),
            _MetaChip(
              // icon: Icons.attach_money_rounded,
              label: args.salary,
              color: _Tok.accent(isDark), // 🌟 ពណ៌ Salary
              bold: true,
            ),

            const SizedBox(height: 14),

            // Job type & Work style tags
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _Tag(label: args.jobType),
                const SizedBox(width: 8),
                _Tag(label: args.workStyle),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ── Meta Chip ─────────────────────────────────────────────────
class _MetaChip extends StatelessWidget {
  final IconData? icon;
  final String label;
  final Color color;
  final bool bold;

  const _MetaChip({
    this.icon,
    required this.label,
    required this.color,
    this.bold = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (icon != null) ...[
          // 🌟 ការពារកុំឱ្យ Error បើគ្មាន Icon (ដូចជា Salary)
          Icon(icon, size: 15, color: color),
          const SizedBox(width: 4),
        ],
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            color: color,
            fontWeight: bold ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ],
    );
  }
}

// ── Tag ───────────────────────────────────────────────────────
class _Tag extends StatelessWidget {
  final String label;
  const _Tag({required this.label});

  @override
  Widget build(BuildContext context) {
    // 🌟 ឆែក Theme បច្ចុប្បន្ន
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: _Tok.tagBg(isDark), // 🌟 ពណ៌ Background Tag
        borderRadius: BorderRadius.circular(10),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w500,
          color: _Tok.tagText(isDark), // 🌟 ពណ៌អក្សរ Tag
        ),
      ),
    );
  }
}
