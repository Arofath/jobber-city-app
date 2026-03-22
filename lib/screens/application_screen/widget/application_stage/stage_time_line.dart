import 'package:flutter/material.dart';

// ── Adaptive Tokens (Pure Dark Mode) ──────────────────────────
class _Tok {
  static Color surface(bool d) => d ? const Color(0xFF1E1E1E) : Colors.white;
  static Color border(bool d) =>
      d ? const Color(0xFF383838) : const Color(0xFFE8E6E0);
  static Color inactiveBg(bool d) =>
      d ? const Color(0xFF2C2C2C) : const Color(0xFFF0EEE9);
  static Color inactiveFg(bool d) =>
      d ? const Color(0xFF757575) : const Color(0xFFBBBBBB);
  static Color ink(bool d) => d ? Colors.white : const Color(0xFF1A1A1A);
  static Color muted(bool d) =>
      d ? const Color(0xFFAAAAAA) : const Color(0xFFAAAAAA);
  static Color accent(bool d) =>
      d ? const Color(0xFF6B94FF) : const Color(0xFF2E5BFF);
}

class StageTimeline extends StatelessWidget {
  final String currentStatus;

  const StageTimeline({super.key, required this.currentStatus});

  static const _stages = [
    _Stage('Applied', Icons.send_rounded),
    _Stage('Screening', Icons.phone_outlined),
    _Stage('Interview', Icons.people_outline_rounded),
    _Stage('Offer', Icons.workspace_premium_outlined),
  ];

  int get _activeIndex {
    final s = currentStatus.toLowerCase();
    if (s.contains('offer')) return 3;
    if (s.contains('interview')) return 2;
    if (s.contains('screen') || s.contains('review')) return 1;
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    final active = _activeIndex;
    // 🌟 ឆែក Theme បច្ចុប្បន្ន
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: _Tok.surface(isDark), // 🌟 ពណ៌ Background
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark
              ? _Tok.border(isDark)
              : Colors.transparent, // 🌟 បន្ថែមបន្ទាត់គែមពេល Dark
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
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 22),
      child: Row(
        children: List.generate(_stages.length * 2 - 1, (i) {
          if (i.isOdd) {
            // Connector line
            final filled = (i ~/ 2) < active;
            return Expanded(
              child: Container(
                height: 2,
                decoration: BoxDecoration(
                  color: filled
                      ? _Tok.accent(isDark) // 🌟 ពណ៌ខៀវពេល Active
                      : _Tok.border(isDark), // 🌟 ពណ៌ប្រផេះពេល Inactive
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            );
          }
          final index = i ~/ 2;
          final done = index < active;
          final current = index == active;
          return _StageNode(
            stage: _stages[index],
            done: done,
            current: current,
            isDark: isDark, // 🌟 បញ្ជូន isDark ទៅ Node
          );
        }),
      ),
    );
  }
}

class _Stage {
  final String label;
  final IconData icon;
  const _Stage(this.label, this.icon);
}

class _StageNode extends StatelessWidget {
  final _Stage stage;
  final bool done;
  final bool current;
  final bool isDark; // 🌟 ទទួលយក Theme State

  const _StageNode({
    required this.stage,
    required this.done,
    required this.current,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    // 🌟 កំណត់ពណ៌តាម Theme និងស្ថានភាព (Done/Current)
    final Color bg = done || current
        ? _Tok.accent(isDark)
        : _Tok.inactiveBg(isDark);
    final Color fg = done || current ? Colors.white : _Tok.inactiveFg(isDark);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: current ? 44 : 38,
          height: current ? 44 : 38,
          decoration: BoxDecoration(
            color: bg,
            shape: BoxShape.circle,
            boxShadow: current
                ? [
                    BoxShadow(
                      color: _Tok.accent(
                        isDark,
                      ).withOpacity(isDark ? 0.45 : 0.35), // 🌟 ពណ៌ស្រមោលខៀវ
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : [],
          ),
          child: Icon(
            done ? Icons.check_rounded : stage.icon,
            size: current ? 20 : 17,
            color: fg,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          stage.label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: current ? FontWeight.w700 : FontWeight.w400,
            color: current
                ? _Tok.accent(isDark) // 🌟 ពណ៌ខៀវពេលកំពុងស្ថិតក្នុង Stage នេះ
                : done
                ? _Tok.ink(isDark) // 🌟 ពណ៌អក្សរធម្មតាពេលឆ្លងកាត់រួច
                : _Tok.muted(isDark), // 🌟 ពណ៌ប្រផេះពេលមិនទាន់ទៅដល់
          ),
        ),
      ],
    );
  }
}
