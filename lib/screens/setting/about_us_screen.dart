// lib/screens/about_us_screen.dart
//
// ╔══════════════════════════════════════════════════════════╗
// ║  ABOUT US — Editorial Magazine Aesthetic                 ║
// ║  • Bold oversized typography                             ║
// ║  • Asymmetric card layout with accent numbering          ║
// ║  • Full dark / light adaptive design tokens              ║
// ║  • Staggered entrance animations                         ║
// ║  • Expandable developer bios                             ║
// ╚══════════════════════════════════════════════════════════╝

import 'package:flutter/material.dart';

// ─── Developer Data ───────────────────────────────────────────
class _Dev {
  final String name;
  final String role;
  final String initials;
  final String bio;
  final String index; // "01", "02" …
  final Color accent;
  final List<String> skills;
  final String? github;
  final String? linkedin;

  const _Dev({
    required this.name,
    required this.role,
    required this.initials,
    required this.bio,
    required this.index,
    required this.accent,
    required this.skills,
    this.github,
    this.linkedin,
  });
}

const List<_Dev> _team = [
  _Dev(
    index: '01',
    name: 'Seat Satya',
    role: 'Team Lead · Flutter',
    initials: 'SS',
    accent: Color(0xFF4F7CFF),
    bio:
        'Passionate about pixel-perfect mobile experiences. 4+ years architecting cross-platform apps that delight users.',
    skills: ['Flutter', 'Dart', 'Design', 'Video'],
    github: 'github.com/sopheak',
    linkedin: 'linkedin.com/in/sopheak',
  ),
  _Dev(
    index: '02',
    name: 'Sles Rofath',
    role: 'UI/UX · Flutter',
    initials: 'SR',
    accent: Color(0xFFBF5AF2),
    bio:
        'Turning complex problems into invisible, elegant interfaces. Design should feel effortless — never forced.',
    skills: ['Figma', 'Prototyping', 'Research', 'Flutter'],
    github: 'github.com/darapich',
    linkedin: 'linkedin.com/in/darapich',
  ),
  _Dev(
    index: '03',
    name: 'Lim Devith',
    role: 'Backend · Flutter',
    initials: 'LD',
    accent: Color(0xFF32D74B),
    bio:
        'Building the invisible foundations that power great apps. API architect obsessed with clean code and performance.',
    skills: ['Node.js', 'PostgreSQL', 'REST API', 'Firebase'],
    github: 'github.com/monysok',
    linkedin: 'linkedin.com/in/monysok',
  ),
  _Dev(
    index: '04',
    name: 'Lov KimSea',
    role: 'Security · Flutter',
    initials: 'LK',
    accent: Color(0xFFFF6B6B),
    bio:
        'Security-first engineer who believes robust apps are built from the ground up, not bolted on at the end.',
    skills: ['Security', 'Dart', 'Firebase', 'Testing'],
    github: 'github.com/kimsea',
    linkedin: 'linkedin.com/in/kimsea',
  ),
];

// ─── Design Tokens ────────────────────────────────────────────
class _C {
  // Scaffold
  static const lBg = Color(0xFFF7F8FC);
  static const dBg = Color(0xFF060709);

  // Surface
  static const lSurface = Colors.white;
  static const dSurface = Color(0xFF0F1014);

  // Surface elevated
  static const lSurfaceEl = Color(0xFFF0F1F7);
  static const dSurfaceEl = Color(0xFF16181E);

  // Text
  static const lInk = Color(0xFF080A14);
  static const dInk = Color(0xFFF0F2FF);
  static const lSub = Color(0xFF6B7280);
  static const dSub = Color(0xFF7A839E);
  static const lGhost = Color(0xFFB0B8CC);
  static const dGhost = Color(0xFF3A3F52);

  // Border
  static const lLine = Color(0xFFE4E8F0);
  static const dLine = Color(0xFF1C1F2A);

  // Number accent (editorial)
  static const lNum = Color(0xFFDDE2F0);
  static const dNum = Color(0xFF1A1D28);
}

// ─── Screen ───────────────────────────────────────────────────
class AboutUsScreen extends StatefulWidget {
  const AboutUsScreen({super.key});

  @override
  State<AboutUsScreen> createState() => _AboutUsScreenState();
}

class _AboutUsScreenState extends State<AboutUsScreen>
    with TickerProviderStateMixin {
  late final AnimationController _masterCtrl;
  final List<AnimationController> _itemCtrls = [];

  @override
  void initState() {
    super.initState();

    _masterCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..forward();

    for (int i = 0; i < _team.length + 3; i++) {
      final c = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 550),
      );
      _itemCtrls.add(c);
      Future.delayed(Duration(milliseconds: 300 + i * 90), () {
        if (mounted) c.forward();
      });
    }
  }

  @override
  void dispose() {
    _masterCtrl.dispose();
    for (final c in _itemCtrls) {
      c.dispose();
    }
    super.dispose();
  }

  Widget _reveal(int idx, Widget child) {
    if (idx >= _itemCtrls.length) return child;
    final ctrl = _itemCtrls[idx];
    return FadeTransition(
      opacity: CurvedAnimation(parent: ctrl, curve: Curves.easeOut),
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 0.055),
          end: Offset.zero,
        ).animate(CurvedAnimation(parent: ctrl, curve: Curves.easeOutCubic)),
        child: child,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? _C.dBg : _C.lBg;
    final ink = isDark ? _C.dInk : _C.lInk;

    return Scaffold(
      backgroundColor: bg,
      extendBodyBehindAppBar: true,
      appBar: _buildAppBar(context, isDark, ink),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── 1. Hero ─────────────────────────────────────
            _reveal(0, _HeroSection(isDark: isDark, ctrl: _masterCtrl)),

            // ── 2. "Our Team" label ──────────────────────────
            _reveal(1, _TeamLabel(isDark: isDark)),

            const SizedBox(height: 8),

            // ── 3. Developer cards ───────────────────────────
            ...List.generate(
              _team.length,
              (i) => _reveal(
                i + 2,
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 2),
                  child: _DevCard(dev: _team[i], isDark: isDark),
                ),
              ),
            ),

            const SizedBox(height: 24),

            // ── 4. Footer ────────────────────────────────────
            _reveal(_team.length + 2, _FooterSection(isDark: isDark)),

            const SizedBox(height: 64),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(
    BuildContext context,
    bool isDark,
    Color ink,
  ) {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      leading: Padding(
        padding: const EdgeInsets.only(left: 16),
        child: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Container(
            margin: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              color: isDark
                  ? Colors.white.withOpacity(0.06)
                  : Colors.black.withOpacity(0.045),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: isDark ? _C.dLine : _C.lLine,
                width: 0.75,
              ),
            ),
            child: Icon(Icons.arrow_back_ios_new_rounded, size: 14, color: ink),
          ),
        ),
      ),
      title: Text(
        'About Us',
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: ink,
          letterSpacing: -0.3,
        ),
      ),
      centerTitle: true,
    );
  }
}

// ─── Hero Section ─────────────────────────────────────────────
class _HeroSection extends StatelessWidget {
  final bool isDark;
  final AnimationController ctrl;
  const _HeroSection({required this.isDark, required this.ctrl});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 380,
      child: Stack(
        children: [
          // ── Full bleed dark panel ──
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                color: isDark
                    ? const Color(0xFF0B0D14)
                    : const Color(0xFF080F38),
              ),
              child: CustomPaint(painter: _GridPainter()),
            ),
          ),

          // ── Colour blobs ──
          Positioned(
            top: -80,
            right: -60,
            child: _Blob(
              color: const Color(0xFF4F7CFF),
              size: 280,
              opacity: 0.18,
            ),
          ),
          Positioned(
            bottom: -50,
            left: -30,
            child: _Blob(
              color: const Color(0xFFBF5AF2),
              size: 200,
              opacity: 0.14,
            ),
          ),
          Positioned(
            top: 120,
            left: 80,
            child: _Blob(
              color: const Color(0xFF32D74B),
              size: 90,
              opacity: 0.09,
            ),
          ),

          // ── Content ──
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Eyebrow
                Row(
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(
                        color: Color(0xFF4F7CFF),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'JOBBER CITY · TEAM',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF4F7CFF),
                        letterSpacing: 2.0,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 14),

                // Big headline
                const Text(
                  'We build\nthings that\nmatter.',
                  style: TextStyle(
                    fontSize: 46,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                    height: 1.0,
                    letterSpacing: -2.0,
                  ),
                ),

                const SizedBox(height: 20),

                // Sub
                Text(
                  'A small, dedicated team from Cambodia\nconnecting talent with opportunity.',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white.withOpacity(0.55),
                    height: 1.6,
                    letterSpacing: 0.1,
                  ),
                ),

                const SizedBox(height: 28),

                // Stats row
                Row(
                  children: [
                    _HeroStat(value: '${_team.length}', label: 'developers'),
                    _HeroDivider(),
                    const _HeroStat(value: '1', label: 'product'),
                    _HeroDivider(),
                    const _HeroStat(value: 'KH', label: 'cambodia'),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Blob extends StatelessWidget {
  final Color color;
  final double size;
  final double opacity;
  const _Blob({required this.color, required this.size, required this.opacity});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color.withOpacity(opacity),
      ),
    );
  }
}

class _HeroStat extends StatelessWidget {
  final String value;
  final String label;
  const _HeroStat({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w900,
            color: Colors.white,
            letterSpacing: -0.8,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w600,
            color: Colors.white.withOpacity(0.45),
            letterSpacing: 1.2,
          ),
        ),
      ],
    );
  }
}

class _HeroDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 28,
      width: 0.5,
      margin: const EdgeInsets.symmetric(horizontal: 20),
      color: Colors.white.withOpacity(0.15),
    );
  }
}

class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = Colors.white.withOpacity(0.035)
      ..strokeWidth = 0.5;
    const s = 40.0;
    for (double x = 0; x < size.width; x += s) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), p);
    }
    for (double y = 0; y < size.height; y += s) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), p);
    }
    // Diagonal accent lines
    final dp = Paint()
      ..color = Colors.white.withOpacity(0.02)
      ..strokeWidth = 0.4;
    for (double x = -size.height; x < size.width + size.height; x += s * 3) {
      canvas.drawLine(Offset(x, 0), Offset(x + size.height, size.height), dp);
    }
  }

  @override
  bool shouldRepaint(_) => false;
}

// ─── Team Label ───────────────────────────────────────────────
class _TeamLabel extends StatelessWidget {
  final bool isDark;
  const _TeamLabel({required this.isDark});

  @override
  Widget build(BuildContext context) {
    final ink = isDark ? _C.dInk : _C.lInk;
    final ghost = isDark ? _C.dGhost : _C.lGhost;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 36, 20, 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.baseline,
        textBaseline: TextBaseline.alphabetic,
        children: [
          Text(
            'Our Team',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w800,
              color: ink,
              letterSpacing: -0.8,
            ),
          ),
          const Spacer(),
          Text(
            '${_team.length} members',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: ghost,
              letterSpacing: 0.3,
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Developer Card ───────────────────────────────────────────
class _DevCard extends StatefulWidget {
  final _Dev dev;
  final bool isDark;
  const _DevCard({required this.dev, required this.isDark});

  @override
  State<_DevCard> createState() => _DevCardState();
}

class _DevCardState extends State<_DevCard>
    with SingleTickerProviderStateMixin {
  bool _open = false;
  late final AnimationController _ac;
  late final Animation<double> _expandAnim;

  @override
  void initState() {
    super.initState();
    _ac = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );
    _expandAnim = CurvedAnimation(parent: _ac, curve: Curves.easeOutCubic);
  }

  @override
  void dispose() {
    _ac.dispose();
    super.dispose();
  }

  void _toggle() {
    setState(() => _open = !_open);
    _open ? _ac.forward() : _ac.reverse();
  }

  @override
  Widget build(BuildContext context) {
    final d = widget.dev;
    final isDark = widget.isDark;

    final surface = isDark ? _C.dSurface : _C.lSurface;
    final line = isDark ? _C.dLine : _C.lLine;
    final ink = isDark ? _C.dInk : _C.lInk;
    final sub = isDark ? _C.dSub : _C.lSub;
    final numBg = isDark ? _C.dNum : _C.lNum;

    return GestureDetector(
      onTap: _toggle,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: const EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          color: surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: _open ? d.accent.withOpacity(0.4) : line,
            width: _open ? 1.0 : 0.75,
          ),
          boxShadow: _open
              ? [
                  BoxShadow(
                    color: d.accent.withOpacity(isDark ? 0.15 : 0.08),
                    blurRadius: 28,
                    offset: const Offset(0, 8),
                  ),
                ]
              : [
                  BoxShadow(
                    color: Colors.black.withOpacity(isDark ? 0.25 : 0.05),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
        ),
        child: Column(
          children: [
            // ── Header ──────────────────────────────────────
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  // Index number (editorial)
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: numBg,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Text(
                        d.index,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          color: isDark ? _C.dSub : _C.lSub,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 14),

                  // Avatar
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: d.accent.withOpacity(isDark ? 0.18 : 0.12),
                      border: Border.all(
                        color: d.accent.withOpacity(0.3),
                        width: 1,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        d.initials,
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                          color: d.accent,
                          letterSpacing: -0.3,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 14),

                  // Name + role
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          d.name,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: ink,
                            letterSpacing: -0.3,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          d.role,
                          style: TextStyle(
                            fontSize: 12,
                            color: sub,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Skills mini dots (collapsed state)
                  if (!_open)
                    Row(
                      children: d.skills
                          .take(3)
                          .map(
                            (s) => Container(
                              width: 6,
                              height: 6,
                              margin: const EdgeInsets.only(left: 4),
                              decoration: BoxDecoration(
                                color: d.accent.withOpacity(isDark ? 0.6 : 0.5),
                                shape: BoxShape.circle,
                              ),
                            ),
                          )
                          .toList(),
                    ),

                  const SizedBox(width: 10),

                  // Arrow
                  AnimatedRotation(
                    turns: _open ? 0.5 : 0,
                    duration: const Duration(milliseconds: 320),
                    curve: Curves.easeOutCubic,
                    child: Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        color: _open
                            ? d.accent
                            : (isDark
                                  ? Colors.white.withOpacity(0.07)
                                  : Colors.black.withOpacity(0.04)),
                        shape: BoxShape.circle,
                        border: _open
                            ? null
                            : Border.all(color: line, width: 0.75),
                      ),
                      child: Icon(
                        Icons.expand_more_rounded,
                        size: 16,
                        color: _open
                            ? Colors.white
                            : (isDark ? _C.dSub : _C.lSub),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // ── Expanded detail ──────────────────────────────
            SizeTransition(
              sizeFactor: _expandAnim,
              child: FadeTransition(
                opacity: _expandAnim,
                child: _DevDetail(dev: d, isDark: isDark),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Developer Detail (expanded) ──────────────────────────────
class _DevDetail extends StatelessWidget {
  final _Dev dev;
  final bool isDark;
  const _DevDetail({required this.dev, required this.isDark});

  @override
  Widget build(BuildContext context) {
    final line = isDark ? _C.dLine : _C.lLine;
    final sub = isDark ? _C.dSub : _C.lSub;
    final surfEl = isDark ? _C.dSurfaceEl : _C.lSurfaceEl;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Divider with accent glow
        Container(
          height: 0.75,
          margin: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.transparent,
                dev.accent.withOpacity(0.4),
                Colors.transparent,
              ],
            ),
          ),
        ),

        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Bio
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Vertical accent bar
                  Container(
                    width: 3,
                    height: 70,
                    decoration: BoxDecoration(
                      color: dev.accent,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text(
                      dev.bio,
                      style: TextStyle(fontSize: 13.5, color: sub, height: 1.7),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 18),

              // Skills grid
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: dev.skills
                    .map(
                      (s) => Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 11,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: dev.accent.withOpacity(isDark ? 0.12 : 0.08),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: dev.accent.withOpacity(isDark ? 0.3 : 0.2),
                            width: 0.75,
                          ),
                        ),
                        child: Text(
                          s,
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                            color: dev.accent,
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),

              const SizedBox(height: 18),

              // Social row
              if (dev.github != null || dev.linkedin != null)
                Row(
                  children: [
                    if (dev.github != null)
                      Expanded(
                        child: _SocialTile(
                          icon: Icons.code_rounded,
                          label: 'GitHub',
                          accent: isDark
                              ? const Color(0xFFE0E6FF)
                              : const Color(0xFF1A1F2E),
                          bg: surfEl,
                          border: line,
                        ),
                      ),
                    if (dev.github != null && dev.linkedin != null)
                      const SizedBox(width: 10),
                    if (dev.linkedin != null)
                      Expanded(
                        child: _SocialTile(
                          icon: Icons.work_outline_rounded,
                          label: 'LinkedIn',
                          accent: const Color(0xFF0A66C2),
                          bg: const Color(
                            0xFF0A66C2,
                          ).withOpacity(isDark ? 0.12 : 0.07),
                          border: const Color(0xFF0A66C2).withOpacity(0.22),
                        ),
                      ),
                  ],
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SocialTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color accent;
  final Color bg;
  final Color border;
  const _SocialTile({
    required this.icon,
    required this.label,
    required this.accent,
    required this.bg,
    required this.border,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 11),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: border, width: 0.75),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 14, color: accent),
          const SizedBox(width: 7),
          Text(
            label,
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              color: accent,
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Footer ───────────────────────────────────────────────────
class _FooterSection extends StatelessWidget {
  final bool isDark;
  const _FooterSection({required this.isDark});

  @override
  Widget build(BuildContext context) {
    final surface = isDark ? _C.dSurface : _C.lSurface;
    final surfEl = isDark ? _C.dSurfaceEl : _C.lSurfaceEl;
    final line = isDark ? _C.dLine : _C.lLine;
    final ink = isDark ? _C.dInk : _C.lInk;
    final sub = isDark ? _C.dSub : _C.lSub;
    final ghost = isDark ? _C.dGhost : _C.lGhost;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: line, width: 0.75),
      ),
      child: Column(
        children: [
          // ── Top strip: 4-colour ──
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            child: SizedBox(
              height: 4,
              child: Row(
                children: [
                  Expanded(child: Container(color: const Color(0xFF4F7CFF))),
                  Expanded(child: Container(color: const Color(0xFFBF5AF2))),
                  Expanded(child: Container(color: const Color(0xFF32D74B))),
                  Expanded(child: Container(color: const Color(0xFFFF6B6B))),
                ],
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.fromLTRB(24, 30, 24, 30),
            child: Column(
              children: [
                // App icon + name
                Row(
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        gradient: const LinearGradient(
                          colors: [Color(0xFF4F7CFF), Color(0xFFBF5AF2)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      child: const Icon(
                        Icons.work_rounded,
                        color: Colors.white,
                        size: 26,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Jobber City',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            color: ink,
                            letterSpacing: -0.6,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Your Career Starts Here',
                          style: TextStyle(
                            fontSize: 12,
                            color: sub,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    // Version badge
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: surfEl,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: line, width: 0.75),
                      ),
                      child: Text(
                        'v1.0.0',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: ghost,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // Info rows
                _InfoBlock(isDark: isDark),

                const SizedBox(height: 20),

                // Made in Cambodia
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 13,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(
                      0xFF4F7CFF,
                    ).withOpacity(isDark ? 0.1 : 0.06),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: const Color(0xFF4F7CFF).withOpacity(0.18),
                      width: 0.75,
                    ),
                  ),
                  child: Row(
                    children: [
                      const Text('🇰🇭', style: TextStyle(fontSize: 18)),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Made in Cambodia',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: isDark
                                  ? const Color(0xFF8AABFF)
                                  : const Color(0xFF4F7CFF),
                            ),
                          ),
                          const SizedBox(height: 1),
                          Text(
                            'Phnom Penh · 2024',
                            style: TextStyle(
                              fontSize: 11,
                              color: sub,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      Icon(
                        Icons.favorite_rounded,
                        size: 16,
                        color: const Color(0xFFFF6B6B).withOpacity(0.8),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 22),

                // Divider
                Container(height: 0.75, color: line),
                const SizedBox(height: 16),

                Text(
                  '© ${DateTime.now().year} Jobber City. All rights reserved.',
                  style: TextStyle(
                    fontSize: 11,
                    color: ghost,
                    letterSpacing: 0.2,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Info Block ───────────────────────────────────────────────
class _InfoBlock extends StatelessWidget {
  final bool isDark;
  const _InfoBlock({required this.isDark});

  @override
  Widget build(BuildContext context) {
    final surfEl = isDark ? _C.dSurfaceEl : _C.lSurfaceEl;
    final line = isDark ? _C.dLine : _C.lLine;

    final items = [
      (
        icon: Icons.tag_rounded,
        label: 'Version',
        value: '1.0.0',
        accent: const Color(0xFF4F7CFF),
      ),
      (
        icon: Icons.location_on_outlined,
        label: 'Made in',
        value: 'Cambodia 🇰🇭',
        accent: const Color(0xFF32D74B),
      ),
      (
        icon: Icons.alternate_email_rounded,
        label: 'Contact',
        value: 'hello@jobbercity.app',
        accent: const Color(0xFFBF5AF2),
      ),
      (
        icon: Icons.language_rounded,
        label: 'Website',
        value: 'jobbercity.app',
        accent: const Color(0xFF32D74B),
      ),
    ];

    return Container(
      decoration: BoxDecoration(
        color: surfEl,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: line, width: 0.75),
      ),
      child: Column(
        children: List.generate(items.length, (i) {
          final item = items[i];
          final isLast = i == items.length - 1;
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
                child: Row(
                  children: [
                    Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        color: item.accent.withOpacity(isDark ? 0.15 : 0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(item.icon, size: 14, color: item.accent),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      item.label,
                      style: TextStyle(
                        fontSize: 13,
                        color: isDark ? _C.dSub : _C.lSub,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      item.value,
                      style: TextStyle(
                        fontSize: 13,
                        color: isDark ? _C.dInk : _C.lInk,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              if (!isLast)
                Container(
                  height: 0.75,
                  margin: const EdgeInsets.symmetric(horizontal: 14),
                  color: line,
                ),
            ],
          );
        }),
      ),
    );
  }
}
