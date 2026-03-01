import 'package:flutter/material.dart';
import 'package:jobber_city_app/data/application_data/applicationsList.dart';

class JobCard extends StatelessWidget {
  final Applicationslist args;
  const JobCard({super.key, required this.args});

  static const Color _accent = Color(0xFF2E5BFF);
  static const Color _muted = Color(0xFF8C8C8C);
  static const Color _ink = Color(0xFF1A1A1A);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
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
                color: const Color(0xFFF5F4F0),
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
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: _ink,
                letterSpacing: -0.4,
              ),
            ),
            const SizedBox(height: 4),

            // Company
            Text(
              args.company,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: _accent,
              ),
            ),

            const SizedBox(height: 16),

            // Thin divider
            Container(height: 1, color: const Color(0xFFEEECE8)),

            const SizedBox(height: 16),

            // Location & Salary row
            _MetaChip(
              icon: Icons.location_on_outlined,
              label: args.location,
              color: _muted,
            ),
            const SizedBox(height: 8),
            _MetaChip(
              //icon: Icons.attach_money_rounded,
              label: args.salary,
              color: _accent,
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
        Icon(icon, size: 15, color: color),
        const SizedBox(width: 4),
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
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF0EEE9),
        borderRadius: BorderRadius.circular(10),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w500,
          color: Color(0xFF555555),
        ),
      ),
    );
  }
}
