import 'package:flutter/material.dart';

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
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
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
                      ? const Color(0xFF2E5BFF)
                      : const Color(0xFFE8E6E0),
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

  const _StageNode({
    required this.stage,
    required this.done,
    required this.current,
  });

  @override
  Widget build(BuildContext context) {
    final Color bg = done || current
        ? const Color(0xFF2E5BFF)
        : const Color(0xFFF0EEE9);
    final Color fg = done || current ? Colors.white : const Color(0xFFBBBBBB);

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
                      color: const Color(0xFF2E5BFF).withOpacity(0.35),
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
                ? const Color(0xFF2E5BFF)
                : done
                ? const Color(0xFF1A1A1A)
                : const Color(0xFFAAAAAA),
          ),
        ),
      ],
    );
  }
}
