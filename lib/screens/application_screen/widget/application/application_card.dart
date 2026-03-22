import 'package:flutter/material.dart';
import 'package:jobber_city_app/data/application_data/applicationsList.dart';
import 'package:jobber_city_app/utils/dynamic_image.dart';

// ── Adaptive Tokens (Pure Dark Mode) ──────────────────────────
class _Tok {
  static Color surface(bool d) => d ? const Color(0xFF1E1E1E) : Colors.white;
  static Color surfaceEl(bool d) =>
      d ? const Color(0xFF2C2C2C) : const Color(0xFFF5F4F0);
  static Color border(bool d) =>
      d ? const Color(0xFF383838) : Colors.transparent;
  static Color ink(bool d) => d ? Colors.white : const Color(0xFF1A1A1A);
  static Color sub(bool d) =>
      d ? const Color(0xFFAAAAAA) : const Color(0xFF8C8C8C);
}

class ApplicationCard extends StatelessWidget {
  final Applicationslist application;
  final VoidCallback onTap;

  const ApplicationCard({
    super.key,
    required this.application,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // 🌟 ឆែក Theme បច្ចុប្បន្ន
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            color: _Tok.surface(isDark), // 🌟 ពណ៌ Background កាត
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: _Tok.border(isDark), // បន្ថែមបន្ទាត់គែមតិចៗពេល Dark Mode
              width: 0.75,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(
                  isDark ? 0.25 : 0.05,
                ), // ដំឡើងស្រមោលពេល Dark
                blurRadius: 16,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                // Logo
                Container(
                  width: 58,
                  height: 58,
                  decoration: BoxDecoration(
                    color: _Tok.surfaceEl(isDark), // 🌟 ពណ៌ផ្ទៃ Logo
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Center(
                    child: DynamicImage(
                      path: application.logo,
                      width: application.width,
                      height: application.height,
                    ),
                  ),
                ),

                const SizedBox(width: 14),

                // Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        application.title,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: _Tok.ink(isDark), // 🌟 ពណ៌ចំណងជើង
                          letterSpacing: -0.2,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 3),
                      Text(
                        application.company,
                        style: TextStyle(
                          fontSize: 13,
                          color: _Tok.sub(isDark), // 🌟 ពណ៌ឈ្មោះក្រុមហ៊ុន
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 10),
                      _StatusBadge(
                        label: application.status,
                        bg: application.bgColor,
                        fg: application.statusColor,
                        isDark: isDark, // 🌟 បញ្ជូន isDark
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 8),

                // Arrow
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: _Tok.surfaceEl(isDark), // 🌟 ពណ៌ផ្ទៃប៊ូតុង Arrow
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: Image.asset(
                      'assets/images/icon_forward.png',
                      width: 16,
                      height: 16,
                      color: _Tok.ink(isDark), // 🌟 ពណ៌ Icon Arrow
                      // បើសិនគ្មាន icon_forward ប្រើប្រាស់ Icon របស់ Flutter ជំនួសក៏បាន
                      errorBuilder: (_, __, ___) => Icon(
                        Icons.arrow_forward_ios_rounded,
                        size: 14,
                        color: _Tok.ink(isDark),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final String label;
  final Color bg;
  final Color fg;
  final bool isDark;

  const _StatusBadge({
    required this.label,
    required this.bg,
    required this.fg,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        // ដំឡើងកម្រិតពណ៌ Background របស់ Badge បន្តិចនៅពេល Dark Mode
        color: bg.withOpacity(isDark ? 0.25 : 0.15),
        borderRadius: BorderRadius.circular(8),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: fg, // រក្សាពណ៌អក្សរដើម
          letterSpacing: 0.1,
        ),
      ),
    );
  }
}
