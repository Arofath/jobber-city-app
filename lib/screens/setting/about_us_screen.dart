// lib/screens/about_us_screen.dart

import 'package:flutter/material.dart';

// ── Data model ────────────────────────────────────────────────
class _Developer {
  final String name;
  final String role;
  final String imagePath;
  final String bio;
  final List<_Skill> skills;
  final String? github;
  final String? linkedin;

  const _Developer({
    required this.name,
    required this.role,
    required this.imagePath,
    required this.bio,
    required this.skills,
    this.github,
    this.linkedin,
  });
}

class _Skill {
  final String label;
  final Color color;
  const _Skill(this.label, this.color);
}

// ── Sample data (replace imagePath with your actual assets) ───
const _developers = [
  _Developer(
    name: 'Seat Satya',
    role: 'Team Leader Flutter Developer',
    imagePath: 'assets/images/dev1.png',
    bio:
        'Passionate about crafting smooth, pixel-perfect mobile experiences. 4+ years building cross-platform apps.',
    skills: [
      _Skill('Flutter', Color(0xFF54C5F8)),
      _Skill('Slides', Color(0xFF00B4AB)),
      _Skill('Cut Video', Color(0xFFFFA000)),
      _Skill('Design', Color(0xFFFFA000)),
    ],
    github: 'github.com/sopheak',
    linkedin: 'linkedin.com/in/sopheak',
  ),
  _Developer(
    name: 'Sles Rofath',
    role: 'Member Team, Flutter Developer',
    imagePath: 'assets/images/dev2.png',
    bio:
        'Turning complex problems into elegant, user-centric interfaces. Believer in design that feels invisible.',
    skills: [
      _Skill('Figma', Color(0xFFF24E1E)),
      _Skill('Prototyping', Color(0xFF9B59B6)),
      _Skill('Research', Color(0xFF2ECC71)),
    ],
    github: 'github.com/darapich',
    linkedin: 'linkedin.com/in/darapich',
  ),
  _Developer(
    name: 'Lim Devith',
    role: 'Member Team, Flutter Developer',
    imagePath: 'assets/images/dev3.png',
    bio:
        'Building the invisible foundations that power great apps. API architect and performance enthusiast.',
    skills: [
      _Skill('Node.js', Color(0xFF68A063)),
      _Skill('PostgreSQL', Color(0xFF336791)),
      _Skill('REST API', Color(0xFFE74C3C)),
    ],
    github: 'github.com/monysok',
    linkedin: 'linkedin.com/in/monysok',
  ),
  _Developer(
    name: 'Lov KimSea',
    role: 'Member Team, Flutter Developer',
    imagePath: 'assets/images/dev3.png',
    bio:
        'Building the invisible foundations that power great apps. API architect and performance enthusiast.',
    skills: [
      _Skill('Node.js', Color(0xFF68A063)),
      _Skill('PostgreSQL', Color(0xFF336791)),
      _Skill('REST API', Color(0xFFE74C3C)),
    ],
    github: 'github.com/monysok',
    linkedin: 'linkedin.com/in/monysok',
  ),
];

// ═════════════════════════════════════════════════════════════
class AboutUsScreen extends StatefulWidget {
  const AboutUsScreen({super.key});

  @override
  State<AboutUsScreen> createState() => _AboutUsScreenState();
}

class _AboutUsScreenState extends State<AboutUsScreen>
    with TickerProviderStateMixin {
  late AnimationController _heroCtrl;
  late Animation<double> _heroFade;
  late Animation<Offset> _heroSlide;

  final List<AnimationController> _cardCtrls = [];
  final List<Animation<double>> _cardFades = [];
  final List<Animation<Offset>> _cardSlides = [];

  // ── Design tokens ─────────────────────────────────────────
  static const Color _bg = Colors.white;
  static const Color _ink = Color(0xFF0F0F0F);
  static const Color _cardBg = Color(0xFFFAFAFA);

  @override
  void initState() {
    super.initState();

    // Hero animation
    _heroCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    )..forward();
    _heroFade = CurvedAnimation(parent: _heroCtrl, curve: Curves.easeOut);
    _heroSlide = Tween<Offset>(
      begin: const Offset(0, 0.04),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _heroCtrl, curve: Curves.easeOut));

    // Card animations with staggered delays
    for (int i = 0; i < _developers.length; i++) {
      final ctrl = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 500),
      );
      _cardCtrls.add(ctrl);
      _cardFades.add(CurvedAnimation(parent: ctrl, curve: Curves.easeOut));
      _cardSlides.add(
        Tween<Offset>(
          begin: const Offset(0, 0.06),
          end: Offset.zero,
        ).animate(CurvedAnimation(parent: ctrl, curve: Curves.easeOut)),
      );

      Future.delayed(Duration(milliseconds: 350 + i * 130), () {
        if (mounted) ctrl.forward();
      });
    }
  }

  @override
  void dispose() {
    _heroCtrl.dispose();
    for (final c in _cardCtrls) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      appBar: _buildAppBar(context),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ── Hero Section ─────────────────────────────
            FadeTransition(
              opacity: _heroFade,
              child: SlideTransition(
                position: _heroSlide,
                child: _HeroSection(),
              ),
            ),

            const SizedBox(height: 32),

            // ── Team Label ───────────────────────────────
            FadeTransition(
              opacity: _heroFade,
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: _TeamLabel(),
              ),
            ),

            const SizedBox(height: 16),

            // ── Developer Cards ──────────────────────────
            ...List.generate(_developers.length, (i) {
              return Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 8,
                ),
                child: FadeTransition(
                  opacity: _cardFades[i],
                  child: SlideTransition(
                    position: _cardSlides[i],
                    child: _DeveloperCard(dev: _developers[i]),
                  ),
                ),
              );
            }),

            const SizedBox(height: 32),

            // ── App Info Footer ──────────────────────────
            FadeTransition(opacity: _heroFade, child: _AppInfoFooter()),

            const SizedBox(height: 48),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: _bg,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      leading: GestureDetector(
        onTap: () => Navigator.of(context).pop(),
        child: Container(
          margin: const EdgeInsets.only(left: 16),
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: _cardBg,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.06),
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: const Icon(
            Icons.arrow_back_ios_new_rounded,
            size: 16,
            color: _ink,
          ),
        ),
      ),
      title: const Text(
        'About Us',
        style: TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.w600,
          color: _ink,
          letterSpacing: -0.2,
        ),
      ),
      centerTitle: true,
    );
  }
}

// ── Hero Section ──────────────────────────────────────────────
class _HeroSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 8, 20, 0),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1A3A8F), Color(0xFF2E5BFF), Color(0xFF5B7FFF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF2E5BFF).withOpacity(0.35),
            blurRadius: 28,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Decorative circles
          Positioned(
            top: -30,
            right: -20,
            child: Container(
              width: 130,
              height: 130,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.06),
              ),
            ),
          ),
          Positioned(
            bottom: -20,
            left: 40,
            child: Container(
              width: 90,
              height: 90,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.05),
              ),
            ),
          ),
          // Content
          Padding(
            padding: const EdgeInsets.fromLTRB(28, 32, 28, 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    '👋  Meet the team',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.3,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Built with\nPassion & Code',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                    height: 1.15,
                    letterSpacing: -0.8,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Jobber City is crafted by a small, dedicated team from Cambodia — on a mission to connect talent with opportunity.',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white.withOpacity(0.80),
                    height: 1.55,
                  ),
                ),
                const SizedBox(height: 22),
                // Stats row
                Row(
                  children: [
                    _StatPill(
                      value: '${_developers.length}',
                      label: 'Developers',
                    ),
                    const SizedBox(width: 10),
                    const _StatPill(value: '1', label: 'App'),
                    const SizedBox(width: 10),
                    const _StatPill(value: '∞', label: 'Coffee ☕'),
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

class _StatPill extends StatelessWidget {
  final String value;
  final String label;
  const _StatPill({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(0.2), width: 1),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              color: Colors.white.withOpacity(0.75),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Team Label ────────────────────────────────────────────────
class _TeamLabel extends StatelessWidget {
  const _TeamLabel();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 18,
          decoration: BoxDecoration(
            color: const Color(0xFF2E5BFF),
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 10),
        const Text(
          'Our Developers',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: Color(0xFF0F0F0F),
            letterSpacing: -0.3,
          ),
        ),
      ],
    );
  }
}

// ── Developer Card ────────────────────────────────────────────
class _DeveloperCard extends StatefulWidget {
  final _Developer dev;
  const _DeveloperCard({required this.dev});

  @override
  State<_DeveloperCard> createState() => _DeveloperCardState();
}

class _DeveloperCardState extends State<_DeveloperCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final dev = widget.dev;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 320),
      curve: Curves.easeInOut,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.07),
            blurRadius: 20,
            offset: const Offset(0, 6),
          ),
        ],
        border: Border.all(
          color: _expanded
              ? const Color(0xFF2E5BFF).withOpacity(0.25)
              : Colors.transparent,
          width: 1.5,
        ),
      ),
      child: Column(
        children: [
          // ── Main row ──────────────────────────────────
          GestureDetector(
            onTap: () => setState(() => _expanded = !_expanded),
            behavior: HitTestBehavior.opaque,
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Row(
                children: [
                  // Avatar
                  _DevAvatar(imagePath: dev.imagePath, name: dev.name),
                  const SizedBox(width: 16),
                  // Name & role
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          dev.name,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF0F0F0F),
                            letterSpacing: -0.2,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFEEF2FF),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            dev.role,
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF2E5BFF),
                              letterSpacing: 0.1,
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        // Skill chips
                        Wrap(
                          spacing: 6,
                          runSpacing: 4,
                          children: dev.skills
                              .map((s) => _SkillChip(skill: s))
                              .toList(),
                        ),
                      ],
                    ),
                  ),
                  // Expand icon
                  AnimatedRotation(
                    turns: _expanded ? 0.5 : 0,
                    duration: const Duration(milliseconds: 300),
                    child: Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        color: _expanded
                            ? const Color(0xFF2E5BFF)
                            : const Color(0xFFF2F2F2),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.keyboard_arrow_down_rounded,
                        size: 18,
                        color: _expanded
                            ? Colors.white
                            : const Color(0xFF8A8A8A),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── Expanded details ──────────────────────────
          AnimatedCrossFade(
            firstChild: const SizedBox(width: double.infinity),
            secondChild: _ExpandedDetail(dev: dev),
            crossFadeState: _expanded
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 300),
          ),
        ],
      ),
    );
  }
}

// ── Developer Avatar ──────────────────────────────────────────
class _DevAvatar extends StatelessWidget {
  final String imagePath;
  final String name;
  const _DevAvatar({required this.imagePath, required this.name});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 70,
      height: 70,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [Color(0xFF2E5BFF), Color(0xFF5B7FFF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF2E5BFF).withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Image.asset(
          imagePath,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => Center(
            child: Text(
              name.isNotEmpty ? name[0].toUpperCase() : '?',
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w800,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ── Skill Chip ────────────────────────────────────────────────
class _SkillChip extends StatelessWidget {
  final _Skill skill;
  const _SkillChip({required this.skill});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: skill.color.withOpacity(0.10),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: skill.color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 4),
          Text(
            skill.label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: skill.color,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Expanded Detail ───────────────────────────────────────────
class _ExpandedDetail extends StatelessWidget {
  final _Developer dev;
  const _ExpandedDetail({required this.dev});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 1,
          margin: const EdgeInsets.symmetric(horizontal: 18),
          color: const Color(0xFFEEEEEE),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(18, 16, 18, 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Bio
              Text(
                dev.bio,
                style: const TextStyle(
                  fontSize: 13.5,
                  color: Color(0xFF555555),
                  height: 1.6,
                ),
              ),
              const SizedBox(height: 16),
              // Social links
              if (dev.github != null || dev.linkedin != null)
                Row(
                  children: [
                    if (dev.github != null)
                      _SocialButton(
                        icon: Icons.code_rounded,
                        label: 'GitHub',
                        color: const Color(0xFF24292E),
                        url: dev.github!,
                      ),
                    if (dev.github != null && dev.linkedin != null)
                      const SizedBox(width: 10),
                    if (dev.linkedin != null)
                      _SocialButton(
                        icon: Icons.work_outline_rounded,
                        label: 'LinkedIn',
                        color: const Color(0xFF0A66C2),
                        url: dev.linkedin!,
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

// ── Social Button ─────────────────────────────────────────────
class _SocialButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final String url;
  const _SocialButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.url,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Add url_launcher here: launchUrl(Uri.parse('https://$url'));
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
        decoration: BoxDecoration(
          color: color.withOpacity(0.08),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: color.withOpacity(0.15), width: 1),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 15, color: color),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── App Info Footer ───────────────────────────────────────────
class _AppInfoFooter extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFFF9F9F9),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFEEEEEE), width: 1),
      ),
      child: Column(
        children: [
          // App icon placeholder
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF2E5BFF), Color(0xFF5B7FFF)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF2E5BFF).withOpacity(0.3),
                  blurRadius: 14,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: const Icon(
              Icons.work_rounded,
              color: Colors.white,
              size: 30,
            ),
          ),
          const SizedBox(height: 14),
          const Text(
            'Jobber City',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: Color(0xFF0F0F0F),
              letterSpacing: -0.4,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Your Career Starts Here',
            style: TextStyle(
              fontSize: 13,
              color: Color(0xFF8A8A8A),
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 20),
          Container(height: 1, color: const Color(0xFFEEEEEE)),
          const SizedBox(height: 20),
          // Info rows
          _InfoRow(
            icon: Icons.info_outline_rounded,
            label: 'Version',
            value: '1.0.0',
          ),
          const SizedBox(height: 12),
          _InfoRow(
            icon: Icons.location_on_outlined,
            label: 'Made in',
            value: 'Cambodia 🇰🇭',
          ),
          const SizedBox(height: 12),
          _InfoRow(
            icon: Icons.email_outlined,
            label: 'Contact',
            value: 'hello@jobbercity.app',
          ),
          const SizedBox(height: 12),
          _InfoRow(
            icon: Icons.language_rounded,
            label: 'Website',
            value: 'www.jobbercity.app',
          ),
          const SizedBox(height: 20),
          Container(height: 1, color: const Color(0xFFEEEEEE)),
          const SizedBox(height: 16),
          Text(
            '© ${DateTime.now().year} Jobber City. All rights reserved.',
            style: const TextStyle(
              fontSize: 11,
              color: Color(0xFFAAAAAA),
              letterSpacing: 0.2,
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 16, color: const Color(0xFF8A8A8A)),
        const SizedBox(width: 8),
        Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            color: Color(0xFF8A8A8A),
            fontWeight: FontWeight.w500,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: const TextStyle(
            fontSize: 13,
            color: Color(0xFF0F0F0F),
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
