import 'package:flutter/material.dart';

// ── Adaptive Tokens (Pure Dark Mode) ──────────────────────────
class _Tok {
  static Color accent(bool d) =>
      d ? const Color(0xFF6B94FF) : const Color(0xFF2E5BFF);
  static Color accentLt(bool d) =>
      d ? const Color(0xFF8AABFF) : const Color(0xFF5B7FFF);
}

class WaitingButton extends StatelessWidget {
  const WaitingButton({super.key});

  @override
  Widget build(BuildContext context) {
    // 🌟 ឆែក Theme បច្ចុប្បន្ន
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      height: 56,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            _Tok.accent(isDark),
            _Tok.accentLt(isDark),
          ], // 🌟 ពណ៌ Gradient
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            // 🌟 បន្ថយស្រមោលពេល Dark Mode ដើម្បីកុំឱ្យមើលទៅឆ្អៅពេកលើផ្ទៃខ្មៅ
            color: _Tok.accent(isDark).withOpacity(isDark ? 0.15 : 0.35),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: const Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: Colors.white, // រក្សាពណ៌សដដែល ព្រោះផ្ទៃខាងក្រោយជាពណ៌ខៀវ
              ),
            ),
            SizedBox(width: 10),
            Text(
              'Awaiting Response',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.white, // រក្សាពណ៌សដដែល
                letterSpacing: 0.1,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
