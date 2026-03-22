import 'package:flutter/material.dart';
import 'package:jobber_city_app/data/application_data/applicationsList.dart';
import 'package:jobber_city_app/utils/dynamic_image.dart';

// ── Adaptive Tokens (Pure Dark Mode) ──────────────────────────
class _Tok {
  static Color scaffoldBg(bool d) =>
      d ? const Color(0xFF121212) : const Color(0xFFF5F4F0);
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
  static Color inactiveBg(bool d) =>
      d ? const Color(0xFF2C2C2C) : const Color(0xFFF0EEE9);
  static Color inactiveFg(bool d) =>
      d ? const Color(0xFF757575) : const Color(0xFFBBBBBB);
}

class ApplicationStage extends StatefulWidget {
  const ApplicationStage({super.key});

  @override
  State<ApplicationStage> createState() => _ApplicationStageState();
}

class _ApplicationStageState extends State<ApplicationStage>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 520),
    )..forward();
    _fadeAnim = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);
    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.05),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments as Applicationslist;
    // 🌟 ឆែក Theme
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: _Tok.scaffoldBg(isDark), // 🌟 ពណ៌ Background អេក្រង់
      appBar: _buildAppBar(context, isDark),
      body: FadeTransition(
        opacity: _fadeAnim,
        child: SlideTransition(
          position: _slideAnim,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // ── Job Card ────────────────────────────────
                _JobCard(args: args),

                const SizedBox(height: 28),

                // ── Status Section ──────────────────────────
                const _SectionLabel(label: 'Application Status'),
                const SizedBox(height: 12),
                _StatusBanner(args: args),

                const SizedBox(height: 28),

                // ── Stage Timeline ──────────────────────────
                const _SectionLabel(label: 'Stage Progress'),
                const SizedBox(height: 16),
                _StageTimeline(currentStatus: args.status),

                const SizedBox(height: 36),

                // ── CTA ─────────────────────────────────────
                _CtaButton(status: args.status),
              ],
            ),
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context, bool isDark) {
    return AppBar(
      backgroundColor: _Tok.scaffoldBg(isDark),
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      leading: GestureDetector(
        onTap: () => Navigator.of(context).pop(),
        child: Icon(
          Icons.arrow_back_ios_new_rounded,
          size: 16,
          color: _Tok.ink(isDark), // 🌟 ពណ៌ Icon
        ),
      ),
      title: Text(
        'Application Details',
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: _Tok.ink(isDark), // 🌟 ពណ៌ចំណងជើង
          letterSpacing: -0.2,
        ),
      ),
      centerTitle: true,
    );
  }
}

// ── Job Card ──────────────────────────────────────────────────
class _JobCard extends StatelessWidget {
  final Applicationslist args;
  const _JobCard({required this.args});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: _Tok.surface(isDark),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: _Tok.border(isDark), width: 0.75),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.25 : 0.06),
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
                color: _Tok.surfaceEl(isDark),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: DynamicImage(
                  path: args.logo,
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
                color: _Tok.ink(isDark),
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
                color: _Tok.accent(isDark),
              ),
            ),

            const SizedBox(height: 16),

            // Thin divider
            Container(height: 1, color: _Tok.divider(isDark)),

            const SizedBox(height: 16),

            // Location & Salary row
            _MetaChip(
              icon: Icons.location_on_outlined,
              label: args.location,
              color: _Tok.muted(isDark),
            ),
            const SizedBox(height: 8),
            _MetaChip(
              label: args.salary,
              color: _Tok.accent(isDark),
              bold: true,
              fontSize: 16,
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
  final double fontSize;

  const _MetaChip({
    this.icon,
    required this.label,
    required this.color,
    this.bold = false,
    this.fontSize = 14,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (icon != null) ...[
          // ការពារ Error ពេលគ្មាន Icon
          Icon(icon, size: 15, color: color),
          const SizedBox(width: 4),
        ],
        Text(
          label,
          style: TextStyle(
            fontSize: fontSize,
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
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: _Tok.tagBg(isDark),
        borderRadius: BorderRadius.circular(10),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w500,
          color: _Tok.tagText(isDark),
        ),
      ),
    );
  }
}

// ── Section Label ─────────────────────────────────────────────
class _SectionLabel extends StatelessWidget {
  final String label;
  const _SectionLabel({required this.label});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Text(
      label,
      style: TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: _Tok.muted(isDark),
        letterSpacing: 0.6,
      ),
    );
  }
}

// ── Status Banner ─────────────────────────────────────────────
class _StatusBanner extends StatelessWidget {
  final Applicationslist args;
  const _StatusBanner({required this.args});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: _Tok.surface(isDark),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _Tok.border(isDark), width: 0.75),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.25 : 0.04),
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

// ── Stage Timeline ────────────────────────────────────────────
class _StageTimeline extends StatelessWidget {
  final String currentStatus;

  const _StageTimeline({required this.currentStatus});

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
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: _Tok.surface(isDark),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark ? _Tok.border(isDark) : Colors.transparent,
          width: 0.75,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.25 : 0.04),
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
                  color: filled ? _Tok.accent(isDark) : _Tok.border(isDark),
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
            isDark: isDark,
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
  final bool isDark;

  const _StageNode({
    required this.stage,
    required this.done,
    required this.current,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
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
                      ).withOpacity(isDark ? 0.45 : 0.35),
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
                ? _Tok.accent(isDark)
                : done
                ? _Tok.ink(isDark)
                : _Tok.muted(isDark),
          ),
        ),
      ],
    );
  }
}

// ── CTA Button ────────────────────────────────────────────────
enum _AppStatus { accepted, rejected, waiting }

class _CtaButton extends StatelessWidget {
  final String status;
  const _CtaButton({required this.status});

  _AppStatus get _resolved {
    final s = status.toLowerCase();
    if (s.contains('accept') || s.contains('hired') || s.contains('offer')) {
      return _AppStatus.accepted;
    }
    if (s.contains('reject') ||
        s.contains('declined') ||
        s.contains('denied')) {
      return _AppStatus.rejected;
    }
    return _AppStatus.waiting;
  }

  @override
  Widget build(BuildContext context) {
    final resolved = _resolved;
    // 🌟 ឆែក Theme បច្ចុប្បន្នសម្រាប់កំណត់ស្រមោលប៊ូតុង
    final isDark = Theme.of(context).brightness == Brightness.dark;

    switch (resolved) {
      case _AppStatus.accepted:
        return _CtaContainer(
          gradientColors: const [Color(0xFF16A34A), Color(0xFF22C55E)],
          shadowColor: const Color(0xFF16A34A),
          isDark: isDark,
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.check_circle_rounded, color: Colors.white, size: 20),
              SizedBox(width: 10),
              Text(
                'Congratulations — Accepted! 🎉',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                  letterSpacing: 0.1,
                ),
              ),
            ],
          ),
        );

      case _AppStatus.rejected:
        return _CtaContainer(
          gradientColors: const [Color(0xFFDC2626), Color(0xFFEF4444)],
          shadowColor: const Color(0xFFDC2626),
          isDark: isDark,
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.cancel_rounded, color: Colors.white, size: 20),
              SizedBox(width: 10),
              Text(
                'Application Not Selected',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                  letterSpacing: 0.1,
                ),
              ),
            ],
          ),
        );

      case _AppStatus.waiting:
        return _CtaContainer(
          gradientColors: [
            _Tok.accent(isDark),
            _Tok.accent(isDark).withOpacity(0.8),
          ],
          shadowColor: _Tok.accent(isDark),
          isDark: isDark,
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: 16,
                height: 16,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              ),
              SizedBox(width: 10),
              Text(
                'Awaiting Response',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                  letterSpacing: 0.1,
                ),
              ),
            ],
          ),
        );
    }
  }
}

class _CtaContainer extends StatelessWidget {
  final List<Color> gradientColors;
  final Color shadowColor;
  final Widget child;
  final bool isDark;

  const _CtaContainer({
    required this.gradientColors,
    required this.shadowColor,
    required this.child,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeOut,
      height: 56,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: gradientColors,
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            // 🌟 បន្ថយស្រមោលបន្តិចពេល Dark Mode ដើម្បីកុំឱ្យចាំងពេក
            color: shadowColor.withOpacity(isDark ? 0.15 : 0.35),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Center(child: child),
    );
  }
}
