import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

// ─────────────────────────────────────────────────────────────
//  THEME TOKENS
// ─────────────────────────────────────────────────────────────
class _T {
  // Dark
  static const darkScaffold = Color(0xFF0A0C14);
  static const darkCard = Color(0xFF181C2A);
  static const darkCardBorder = Color(0xFF252A3E);
  static const darkTitle = Color(0xFFEDEFF8);
  static const darkBody = Color(0xFFCDD1E6);
  static const darkSub = Color(0xFF5B6285);
  static const darkHint = Color(0xFF3A4060);
  static const darkStrip = Color(0x07FFFFFF);

  // Light
  static const lightScaffold = Color(0xFFEEF1FA);
  static const lightCard = Color(0xFFFFFFFF);
  static const lightCardBorder = Color(0xFFDDE1F0);
  static const lightTitle = Color(0xFF0D1026);
  static const lightBody = Color(0xFF1E2340);
  static const lightSub = Color(0xFF7880A4);
  static const lightHint = Color(0xFFB8BDD6);
  static const lightStrip = Color(0x05000000);

  // Accent
  static const accent = Color(0xFF4F7BFF);
  static const accent2 = Color(0xFF2E5CE6);
  static const warn = Color(0xFFFFA443);
  static const danger = Color(0xFFFF5F6D);
}

// ─────────────────────────────────────────────────────────────
//  SCREEN
// ─────────────────────────────────────────────────────────────
class SummaryScreen extends StatefulWidget {
  const SummaryScreen({super.key});

  @override
  State<SummaryScreen> createState() => _SummaryScreenState();
}

class _SummaryScreenState extends State<SummaryScreen>
    with SingleTickerProviderStateMixin {
  final _ctrl = TextEditingController(
    text:
        "Hello, I'm Andrew. I am a designer with more "
        "than 5 years experience. My main fields are "
        "UI/UX Design, Illustration and Graphic "
        "Design. You can check my portfolio on my profile.",
  );

  static const _max = 500;

  late AnimationController _anim;
  late Animation<double> _fade;
  late Animation<Offset> _slide;

  int _chars = 0;
  bool _saving = false;
  bool _focused = false;

  @override
  void initState() {
    super.initState();
    _chars = _ctrl.text.length;
    _ctrl.addListener(() => setState(() => _chars = _ctrl.text.length));

    _anim = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 560),
    );
    _fade = CurvedAnimation(parent: _anim, curve: Curves.easeOut);
    _slide = Tween<Offset>(
      begin: const Offset(0, .05),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _anim, curve: Curves.easeOutCubic));
    _anim.forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    _anim.dispose();
    super.dispose();
  }

  double get _pct => _chars / _max;
  bool get _warn => _chars > (_max * .80);
  bool get _over => _chars >= _max;

  Color get _accentColor {
    if (_over) return _T.danger;
    if (_warn) return _T.warn;
    return _T.accent;
  }

  Future<void> _save() async {
    HapticFeedback.mediumImpact();
    setState(() => _saving = true);
    await Future.delayed(const Duration(milliseconds: 700));
    if (mounted) {
      setState(() => _saving = false);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final accent = _accentColor;

    final scaffold = dark ? _T.darkScaffold : _T.lightScaffold;
    final card = dark ? _T.darkCard : _T.lightCard;
    final cardBorder = dark ? _T.darkCardBorder : _T.lightCardBorder;
    final titleColor = dark ? _T.darkTitle : _T.lightTitle;
    final bodyColor = dark ? _T.darkBody : _T.lightBody;
    final subColor = dark ? _T.darkSub : _T.lightSub;
    final hintColor = dark ? _T.darkHint : _T.lightHint;
    final stripColor = dark ? _T.darkStrip : _T.lightStrip;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: dark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: scaffold,

        // ── AppBar ──────────────────────────────────────────
        appBar: AppBar(
          elevation: 0,
          backgroundColor: scaffold,
          titleSpacing: 0,
          leading: _BackBtn(
            dark: dark,
            card: card,
            border: cardBorder,
            icon: bodyColor,
          ),
          title: FadeTransition(
            opacity: _fade,
            child: Text(
              'summary_title'.tr,
              style: TextStyle(
                color: titleColor,
                fontSize: 20,
                fontWeight: FontWeight.w700,
                letterSpacing: -.4,
              ),
            ),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: _CountPill(chars: _chars, max: _max, color: accent),
            ),
          ],
        ),

        // ── Body ─────────────────────────────────────────────
        body: FadeTransition(
          opacity: _fade,
          child: SlideTransition(
            position: _slide,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Label row
                  Row(
                    children: [
                      _Dot(color: accent),
                      const SizedBox(width: 8),
                      Text(
                        'summary_label'.tr,
                        style: TextStyle(
                          fontSize: 13,
                          color: subColor,
                          fontWeight: FontWeight.w500,
                          letterSpacing: .3,
                        ),
                      ),
                      const Spacer(),
                      // word count
                      Text(
                        '${_wordCount(_ctrl.text)} words',
                        style: TextStyle(fontSize: 11.5, color: hintColor),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // ── Main card ──────────────────────────────
                  Expanded(
                    child: Focus(
                      onFocusChange: (f) => setState(() => _focused = f),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        decoration: BoxDecoration(
                          color: card,
                          borderRadius: BorderRadius.circular(22),
                          border: Border.all(
                            color: _focused
                                ? accent.withOpacity(.55)
                                : (_over
                                      ? _T.danger.withOpacity(.4)
                                      : cardBorder),
                            width: _focused ? 1.8 : 1.2,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: dark
                                  ? Colors.black.withOpacity(.38)
                                  : Colors.black.withOpacity(.08),
                              blurRadius: 28,
                              offset: const Offset(0, 6),
                            ),
                            if (_focused)
                              BoxShadow(
                                color: accent.withOpacity(.13),
                                blurRadius: 30,
                                spreadRadius: 2,
                              ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(22),
                          child: Column(
                            children: [
                              // ── Top toolbar strip ──────────
                              _Toolbar(
                                dark: dark,
                                accent: accent,
                                sub: subColor,
                                border: cardBorder,
                                strip: stripColor,
                              ),

                              // ── TextField ──────────────────
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.fromLTRB(
                                    18,
                                    6,
                                    18,
                                    4,
                                  ),
                                  child: TextField(
                                    controller: _ctrl,
                                    maxLength: _max,
                                    maxLines: null,
                                    expands: true,
                                    textAlignVertical: TextAlignVertical.top,
                                    cursorColor: accent,
                                    cursorWidth: 2,
                                    cursorRadius: const Radius.circular(2),
                                    style: TextStyle(
                                      fontSize: 15.5,
                                      height: 1.78,
                                      color: bodyColor,
                                      fontWeight: FontWeight.w400,
                                      letterSpacing: .1,
                                    ),
                                    decoration: InputDecoration(
                                      border: InputBorder.none,
                                      isDense: true,
                                      counterText: '',
                                      contentPadding: EdgeInsets.zero,
                                      hintText: 'summary_hint'.tr,
                                      hintStyle: TextStyle(
                                        color: hintColor,
                                        height: 1.78,
                                        fontSize: 15,
                                      ),
                                    ),
                                  ),
                                ),
                              ),

                              // ── Progress footer ────────────
                              _ProgressFooter(
                                pct: _pct,
                                accent: accent,
                                dark: dark,
                                border: cardBorder,
                                strip: stripColor,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ),

        // ── Save button ──────────────────────────────────────
        bottomNavigationBar: FadeTransition(
          opacity: _fade,
          child: Padding(
            padding: EdgeInsets.fromLTRB(
              20,
              8,
              20,
              MediaQuery.of(context).padding.bottom + 22,
            ),
            child: _SaveBtn(saving: _saving, onTap: _save),
          ),
        ),
      ),
    );
  }

  int _wordCount(String text) =>
      text.trim().split(RegExp(r'\s+')).where((w) => w.isNotEmpty).length;
}

// ─────────────────────────────────────────────────────────────
//  WIDGETS
// ─────────────────────────────────────────────────────────────

class _BackBtn extends StatelessWidget {
  final bool dark;
  final Color card, border, icon;
  const _BackBtn({
    required this.dark,
    required this.card,
    required this.border,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(left: 8),
    child: IconButton(
      icon: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: card,
          shape: BoxShape.circle,
          border: Border.all(color: border, width: 1.2),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(dark ? .28 : .06),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Icon(Icons.arrow_back_ios_new_rounded, size: 15, color: icon),
      ),
      onPressed: () => Navigator.pop(context),
    ),
  );
}

class _Dot extends StatelessWidget {
  final Color color;
  const _Dot({required this.color});
  @override
  Widget build(BuildContext context) => Container(
    width: 6,
    height: 6,
    decoration: BoxDecoration(color: color, shape: BoxShape.circle),
  );
}

class _CountPill extends StatelessWidget {
  final int chars, max;
  final Color color;
  const _CountPill({
    required this.chars,
    required this.max,
    required this.color,
  });

  @override
  Widget build(BuildContext context) => AnimatedContainer(
    duration: const Duration(milliseconds: 200),
    padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
    decoration: BoxDecoration(
      color: color.withOpacity(.12),
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: color.withOpacity(.28), width: 1),
    ),
    child: Text(
      '$chars / $max',
      style: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: color,
        letterSpacing: .4,
      ),
    ),
  );
}

class _Toolbar extends StatelessWidget {
  final bool dark;
  final Color accent, sub, border, strip;
  const _Toolbar({
    required this.dark,
    required this.accent,
    required this.sub,
    required this.border,
    required this.strip,
  });

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.fromLTRB(16, 10, 12, 10),
    decoration: BoxDecoration(
      color: strip,
      border: Border(bottom: BorderSide(color: border, width: 1)),
    ),
    child: Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          decoration: BoxDecoration(
            color: accent.withOpacity(.12),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.person_outline_rounded, size: 12, color: accent),
              const SizedBox(width: 4),
              Text(
                'Profile Summary',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: accent,
                  letterSpacing: .3,
                ),
              ),
            ],
          ),
        ),
        const Spacer(),
        Icon(Icons.edit_outlined, size: 16, color: sub),
      ],
    ),
  );
}

class _ProgressFooter extends StatelessWidget {
  final double pct;
  final Color accent, border, strip;
  final bool dark;
  const _ProgressFooter({
    required this.pct,
    required this.accent,
    required this.border,
    required this.strip,
    required this.dark,
  });

  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(
      color: strip,
      border: Border(top: BorderSide(color: border, width: 1)),
    ),
    padding: const EdgeInsets.fromLTRB(16, 8, 16, 10),
    child: Row(
      children: [
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: pct.clamp(0.0, 1.0)),
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOut,
              builder: (_, v, __) => LinearProgressIndicator(
                value: v,
                minHeight: 3,
                backgroundColor: dark
                    ? Colors.white.withOpacity(.07)
                    : Colors.black.withOpacity(.07),
                valueColor: AlwaysStoppedAnimation<Color>(accent),
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Text(
          '${(pct * 100).toStringAsFixed(0)}%',
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w500,
            color: accent,
            letterSpacing: .2,
          ),
        ),
      ],
    ),
  );
}

class _SaveBtn extends StatelessWidget {
  final bool saving;
  final VoidCallback onTap;
  const _SaveBtn({required this.saving, required this.onTap});

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 56,
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: LinearGradient(
          colors: saving
              ? [_T.accent.withOpacity(.6), _T.accent2.withOpacity(.6)]
              : [_T.accent, _T.accent2],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: _T.accent.withOpacity(saving ? .14 : .38),
            blurRadius: 22,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(28),
          onTap: saving ? null : onTap,
          child: Center(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: saving
                  ? const SizedBox(
                      key: ValueKey('spin'),
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.4,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    )
                  : Row(
                      key: const ValueKey('label'),
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'save'.tr,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                            letterSpacing: .4,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          width: 22,
                          height: 22,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(.22),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.check_rounded,
                            size: 13,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
            ),
          ),
        ),
      ),
    ),
  );
}
