import 'package:flutter/material.dart';
import 'package:get/get.dart'; // REQUIRED for .tr
import 'package:jobber_city_app/data/application_data/applicationsList.dart';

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
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final args = ModalRoute.of(context)?.settings.arguments as Applicationslist;

    final scaffoldBg = isDark
        ? const Color(0xFF14161F)
        : const Color(0xFFF5F4F0);
    final titleColor = isDark
        ? const Color(0xFFFFFFFF)
        : const Color(0xFF1A1A1A);

    return Scaffold(
      backgroundColor: scaffoldBg,
      appBar: _buildAppBar(context, isDark, titleColor, scaffoldBg),
      body: FadeTransition(
        opacity: _fadeAnim,
        child: SlideTransition(
          position: _slideAnim,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _JobCard(args: args),
                const SizedBox(height: 28),
                _SectionLabel(label: 'app_status_header'.tr), // Localized
                const SizedBox(height: 12),
                _StatusBanner(args: args),
                const SizedBox(height: 28),
                _SectionLabel(label: 'stage_progress_header'.tr), // Localized
                const SizedBox(height: 16),
                _StageTimeline(currentStatus: args.status),
                const SizedBox(height: 36),
                _CtaButton(status: args.status),
              ],
            ),
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(
    BuildContext context,
    bool isDark,
    Color titleColor,
    Color bg,
  ) {
    return AppBar(
      backgroundColor: bg,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      leading: GestureDetector(
        onTap: () => Navigator.of(context).pop(),
        child: Icon(
          Icons.arrow_back_ios_new_rounded,
          size: 16,
          color: titleColor,
        ),
      ),
      title: Text(
        'app_details_title'.tr, // Localized
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: titleColor,
          letterSpacing: -0.2,
          height: 1.3, // Added height for Khmer legibility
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
    final cardBg = isDark ? const Color(0xFF1E2130) : Colors.white;
    final titleColor = isDark
        ? const Color(0xFFFFFFFF)
        : const Color(0xFF1A1A1A);
    final accentColor = isDark
        ? const Color(0xFF4D8EFF)
        : const Color(0xFF2E5BFF);
    final mutedColor = isDark
        ? const Color(0xFF8A94A6)
        : const Color(0xFF8C8C8C);
    final dividerColor = isDark
        ? const Color(0xFF2C2F3E)
        : const Color(0xFFEEECE8);

    return Container(
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isDark ? const Color(0xFF2C2F3E) : Colors.transparent,
          width: 0.5,
        ),
        boxShadow: isDark
            ? []
            : [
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
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: isDark
                    ? const Color(0xFF262A3A)
                    : const Color(0xFFF5F4F0),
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
            Text(
              args.title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: titleColor,
                height: 1.3,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              args.company,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: accentColor,
              ),
            ),
            const SizedBox(height: 16),
            Container(height: 1, color: dividerColor),
            const SizedBox(height: 16),
            _MetaChip(
              icon: Icons.location_on_outlined,
              label: args.location.tr,
              color: mutedColor,
            ), // Localized
            const SizedBox(height: 8),
            _MetaChip(
              label: args.salary,
              color: accentColor,
              bold: true,
              fontSize: 16,
            ),
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _Tag(label: args.jobType.tr), // Localized Key
                const SizedBox(width: 8),
                _Tag(label: args.workStyle.tr), // Localized Key
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ── Shared Widgets (MetaChip, Tag, SectionLabel) ──────────────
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
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (icon != null) ...[
          Icon(icon, size: 15, color: color),
          const SizedBox(width: 4),
        ],
        Text(
          label,
          style: TextStyle(
            fontSize: fontSize,
            color: color,
            fontWeight: bold ? FontWeight.w600 : FontWeight.w400,
            height: 1.4,
          ),
        ),
      ],
    );
  }
}

class _Tag extends StatelessWidget {
  final String label;
  const _Tag({required this.label});
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF262A3A) : const Color(0xFFF0EEE9),
        borderRadius: BorderRadius.circular(10),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w500,
          color: isDark ? const Color(0xFF8A94A6) : const Color(0xFF555555),
          height: 1.4,
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String label;
  const _SectionLabel({required this.label});
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Text(
      label,
      style: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: isDark ? const Color(0xFF5A6478) : const Color(0xFF8C8C8C),
        letterSpacing: 0.8,
        height: 1.4,
      ),
    );
  }
}

// ── Status Banner ─────────────────────────────────────────────
class _StatusBanner extends StatelessWidget {
  final Applicationslist args;
  const _StatusBanner({required this.args});

  // Mapper to turn logic strings into Translation Keys
  String _statusKey(String status) {
    final s = status.toLowerCase();
    if (s.contains('accept')) return 'app_accepted';
    if (s.contains('reject')) return 'app_rejected';
    if (s.contains('pending')) return 'app_pending';
    return 'app_sent';
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E2130) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? const Color(0xFF2C2F3E) : Colors.transparent,
          width: 0.5,
        ),
        boxShadow: isDark
            ? []
            : [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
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
            _statusKey(args.status).tr,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: args.statusColor,
              height: 1.4,
            ),
          ), // Localized
          const Spacer(),
          Container(
            decoration: BoxDecoration(
              color: args.statusColor.withOpacity(0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: Text(
              'active_status'.tr,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: args.statusColor,
                height: 1.4,
              ),
            ),
          ), // Localized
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
    _Stage('stage_applied', Icons.send_rounded), // Keys
    _Stage('stage_screening', Icons.phone_outlined),
    _Stage('stage_interview', Icons.people_outline_rounded),
    _Stage('stage_offer', Icons.workspace_premium_outlined),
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
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final active = _activeIndex;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E2130) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark ? const Color(0xFF2C2F3E) : Colors.transparent,
          width: 0.5,
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 22),
      child: Row(
        children: List.generate(_stages.length * 2 - 1, (i) {
          if (i.isOdd) {
            final filled = (i ~/ 2) < active;
            return Expanded(
              child: Container(
                height: 2,
                decoration: BoxDecoration(
                  color: filled
                      ? const Color(0xFF246BFD)
                      : (isDark
                            ? const Color(0xFF2C2F3E)
                            : const Color(0xFFE8E6E0)),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            );
          }
          final index = i ~/ 2;
          return _StageNode(
            stage: _stages[index],
            done: index < active,
            current: index == active,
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
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final Color bg = (done || current)
        ? const Color(0xFF246BFD)
        : (isDark ? const Color(0xFF262A3A) : const Color(0xFFF0EEE9));
    final Color fg = (done || current)
        ? Colors.white
        : (isDark ? const Color(0xFF3A3F52) : const Color(0xFFBBBBBB));
    final Color labelColor = current
        ? const Color(0xFF246BFD)
        : (done
              ? (isDark ? Colors.white : const Color(0xFF1A1A1A))
              : (isDark ? const Color(0xFF5A6478) : const Color(0xFFAAAAAA)));

    return Column(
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
                      color: const Color(0xFF246BFD).withOpacity(0.35),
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
          stage.label.tr,
          style: TextStyle(
            fontSize: 11,
            fontWeight: current ? FontWeight.w700 : FontWeight.w400,
            color: labelColor,
            height: 1.4,
          ),
        ), // Localized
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
    if (s.contains('accept') || s.contains('hired') || s.contains('offer'))
      return _AppStatus.accepted;
    if (s.contains('reject') || s.contains('declined'))
      return _AppStatus.rejected;
    return _AppStatus.waiting;
  }

  @override
  Widget build(BuildContext context) {
    switch (_resolved) {
      case _AppStatus.accepted:
        return _CtaContainer(
          gradientColors: const [Color(0xFF16A34A), Color(0xFF22C55E)],
          shadowColor: const Color(0xFF16A34A),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.check_circle_rounded,
                color: Colors.white,
                size: 20,
              ),
              const SizedBox(width: 10),
              Text(
                'congrats_accepted'.tr,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                  height: 1.4,
                ),
              ),
            ],
          ),
        );
      case _AppStatus.rejected:
        return _CtaContainer(
          gradientColors: const [Color(0xFFDC2626), Color(0xFFEF4444)],
          shadowColor: const Color(0xFFDC2626),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.cancel_rounded, color: Colors.white, size: 20),
              const SizedBox(width: 10),
              Text(
                'app_not_selected'.tr,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                  height: 1.4,
                ),
              ),
            ],
          ),
        );
      case _AppStatus.waiting:
        return _CtaContainer(
          gradientColors: const [Color(0xFF246BFD), Color(0xFF5B7FFF)],
          shadowColor: const Color(0xFF246BFD),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(
                width: 16,
                height: 16,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                'awaiting_response'.tr,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                  height: 1.4,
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
  const _CtaContainer({
    required this.gradientColors,
    required this.shadowColor,
    required this.child,
  });
  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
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
            color: shadowColor.withOpacity(0.25),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Center(child: child),
    );
  }
}
