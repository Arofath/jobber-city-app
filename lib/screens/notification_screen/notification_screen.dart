// lib/screens/notification_screen.dart

import 'package:flutter/material.dart';
import 'package:jobber_city_app/utils/theme/app_colors.dart';
import 'package:jobber_city_app/utils/theme/asset_icon.dart';

// ── Data Model ────────────────────────────────────────────────
class _NotifItem {
  final String title;
  final String message;
  final String date;
  final IconData icon;
  final Color iconBg;
  final Color iconBgDark;
  final Color iconColor;
  final bool isNew;

  const _NotifItem({
    required this.title,
    required this.message,
    required this.date,
    required this.icon,
    required this.iconBg,
    required this.iconBgDark,
    required this.iconColor,
    this.isNew = false,
  });
}

const _generalNotifications = [
  _NotifItem(
    title: 'Security Updates!',
    message:
        'Now Jobee has a Two-Factor Authentication. Try it now to make your account more secure.',
    date: '20 Feb, 2026  |  20:49 PM',
    icon: Icons.verified_user_rounded,
    iconBg: Color(0xFFEEF2FF),
    iconBgDark: Color(0xFF1A2040),
    iconColor: Color(0xFF2E5BFF),
    isNew: true,
  ),
  _NotifItem(
    title: 'Password Updated',
    message:
        'You have updated your password. Contact the Help Center if you feel you are not doing it.',
    date: '19 Feb, 2026  |  18:35 PM',
    icon: Icons.lock_rounded,
    iconBg: Color(0xFFEEF2FF),
    iconBgDark: Color(0xFF1A2040),
    iconColor: Color(0xFF2E5BFF),
    isNew: true,
  ),
  _NotifItem(
    title: 'Jobee Has Updates!',
    message:
        'You can now make multiple apply jobs at once. You can also cancel your applications.',
    date: '14 Feb, 2026  |  10:52 AM',
    icon: Icons.system_update_rounded,
    iconBg: Color(0xFFFFF8E1),
    iconBgDark: Color(0xFF2A1F0A),
    iconColor: Color(0xFFFFA000),
  ),
  _NotifItem(
    title: 'New Updates Available!',
    message:
        'Update Jobee now to get access to the latest features and ease of applying for jobs.',
    date: '12 Feb, 2026  |  15:38 PM',
    icon: Icons.download_rounded,
    iconBg: Color(0xFFFFEBEE),
    iconBgDark: Color(0xFF2A0A0A),
    iconColor: Color(0xFFE53935),
  ),
  _NotifItem(
    title: 'Account Setup Successful!',
    message:
        'Your account creation is successful, you can now apply jobs with our services.',
    date: '12 Feb, 2026  |  14:27 PM',
    icon: Icons.person_rounded,
    iconBg: Color(0xFFE8F5E9),
    iconBgDark: Color(0xFF0A2A10),
    iconColor: Color(0xFF43A047),
  ),
];

// ════════════════════════════════════════════════════════════════
class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final scaffoldBg = isDark ? const Color(0xFF0F1014) : Colors.white;
    final appBarBg = isDark ? const Color(0xFF0F1014) : Colors.white;
    final titleColor = isDark
        ? const Color(0xFFEDF0FF)
        : const Color(0xFF0F0F0F);
    final moreBorder = isDark
        ? const Color(0xFF252836)
        : const Color(0xFFDDDDDD);
    final moreIcon = isDark ? const Color(0xFFEDF0FF) : const Color(0xFF0F0F0F);
    final tabUnsel = isDark ? const Color(0xFF5A6285) : const Color(0xFF9E9E9E);
    final tabDivider = isDark
        ? const Color(0xFF1E2130)
        : const Color(0xFFEEEEEE);

    return Scaffold(
      backgroundColor: scaffoldBg,
      appBar: AppBar(
        backgroundColor: appBarBg,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        iconTheme: IconThemeData(color: titleColor),
        title: Text(
          'Notification',
          style: TextStyle(
            color: titleColor,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.3,
          ),
        ),
        centerTitle: false,
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isDark ? const Color(0xFF1C1F2A) : Colors.transparent,
              border: Border.all(color: moreBorder, width: 1.2),
            ),
            child: Icon(Icons.more_horiz_rounded, size: 18, color: moreIcon),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: TabBar(
            controller: _tabController,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            labelColor: AppColors.primaryColor,
            unselectedLabelColor: tabUnsel,
            indicatorColor: AppColors.primaryColor,
            indicatorWeight: 2.5,
            indicatorSize: TabBarIndicatorSize.tab,
            dividerColor: tabDivider,
            labelStyle: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
            unselectedLabelStyle: const TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 14,
            ),
            tabs: const [
              Tab(text: 'General'),
              Tab(text: 'Application'),
            ],
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _GeneralTab(isDark: isDark),
          _buildEmptyState(isDark),
        ],
      ),
    );
  }

  Widget _buildEmptyState(bool isDark) {
    final titleCol = isDark ? const Color(0xFFEDF0FF) : const Color(0xFF0F0F0F);
    final subCol = isDark ? const Color(0xFF5A6285) : Colors.grey[500]!;

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(AssetIcon.placeholder, height: 240, width: 240),
          const SizedBox(height: 20),
          Text(
            'No Notifications',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: titleCol,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            "You don't have any notifications at this time",
            style: TextStyle(fontSize: 13, color: subCol),
          ),
        ],
      ),
    );
  }
}

// ── General Tab ───────────────────────────────────────────────
class _GeneralTab extends StatefulWidget {
  final bool isDark;
  const _GeneralTab({required this.isDark});

  @override
  State<_GeneralTab> createState() => _GeneralTabState();
}

class _GeneralTabState extends State<_GeneralTab> {
  final Set<int> _expanded = {};
  final Set<int> _read = {};

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
      physics: const BouncingScrollPhysics(),
      itemCount: _generalNotifications.length,
      separatorBuilder: (_, __) => const SizedBox(height: 2),
      itemBuilder: (context, i) {
        final item = _generalNotifications[i];
        final isExpanded = _expanded.contains(i);
        final isRead = _read.contains(i);

        return _NotifCard(
          item: item,
          isExpanded: isExpanded,
          isRead: isRead,
          isDark: widget.isDark,
          onTap: () => setState(() {
            if (isExpanded) {
              _expanded.remove(i);
            } else {
              _expanded.add(i);
              _read.add(i);
            }
          }),
        );
      },
    );
  }
}

// ── Notification Card ─────────────────────────────────────────
class _NotifCard extends StatelessWidget {
  final _NotifItem item;
  final bool isExpanded;
  final bool isRead;
  final bool isDark;
  final VoidCallback onTap;

  const _NotifCard({
    required this.item,
    required this.isExpanded,
    required this.isRead,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final showNew = item.isNew && !isRead;

    // Adaptive colours
    final cardBg = isDark ? const Color(0xFF16181E) : Colors.white;
    final cardBorder = isExpanded
        ? const Color(0xFF2E5BFF).withOpacity(isDark ? 0.35 : 0.2)
        : (isDark ? const Color(0xFF252836) : const Color(0xFFEEEEEE));
    final shadowCol = Colors.black.withOpacity(
      isExpanded ? (isDark ? 0.35 : 0.07) : (isDark ? 0.25 : 0.04),
    );
    final titleCol = isDark ? const Color(0xFFEDF0FF) : const Color(0xFF0F0F0F);
    final dateCol = isDark ? const Color(0xFF5A6285) : const Color(0xFFAAAAAA);
    final chevronCol = isExpanded
        ? const Color(0xFF2E5BFF)
        : (isDark ? const Color(0xFF3A3F55) : const Color(0xFFCCCCCC));
    final dividerCol = isDark
        ? const Color(0xFF1E2130)
        : const Color(0xFFF0F0F0);
    final msgCol = isDark ? const Color(0xFF8B93B0) : const Color(0xFF555555);
    final previewCol = isDark
        ? const Color(0xFF5A6285)
        : const Color(0xFFAAAAAA);
    final iconBg = isDark ? item.iconBgDark : item.iconBg;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 260),
        curve: Curves.easeInOut,
        margin: const EdgeInsets.symmetric(vertical: 4),
        decoration: BoxDecoration(
          color: cardBg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: cardBorder, width: 1.2),
          boxShadow: [
            BoxShadow(
              color: shadowCol,
              blurRadius: isExpanded ? 16 : 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Header ──────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Icon container
                  Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                      color: iconBg,
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: Icon(item.icon, color: item.iconColor, size: 22),
                  ),
                  const SizedBox(width: 12),
                  // Title + date
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                item.title,
                                style: TextStyle(
                                  fontSize: 14.5,
                                  fontWeight: FontWeight.w700,
                                  color: titleCol,
                                  letterSpacing: -0.2,
                                ),
                              ),
                            ),
                            if (showNew) ...[
                              const SizedBox(width: 8),
                              const _NewBadge(),
                            ],
                          ],
                        ),
                        const SizedBox(height: 3),
                        Text(
                          item.date,
                          style: TextStyle(
                            fontSize: 11.5,
                            color: dateCol,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 6),
                  // Chevron
                  AnimatedRotation(
                    turns: isExpanded ? 0.5 : 0,
                    duration: const Duration(milliseconds: 250),
                    child: Icon(
                      Icons.keyboard_arrow_down_rounded,
                      size: 20,
                      color: chevronCol,
                    ),
                  ),
                ],
              ),
            ),

            // ── Expanded message ─────────────────────────
            AnimatedCrossFade(
              firstChild: const SizedBox(width: double.infinity),
              secondChild: Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 1,
                      color: dividerCol,
                      margin: const EdgeInsets.only(bottom: 12),
                    ),
                    Text(
                      item.message,
                      style: TextStyle(
                        fontSize: 13,
                        color: msgCol,
                        height: 1.6,
                      ),
                    ),
                  ],
                ),
              ),
              crossFadeState: isExpanded
                  ? CrossFadeState.showSecond
                  : CrossFadeState.showFirst,
              duration: const Duration(milliseconds: 260),
            ),

            // ── Collapsed preview ─────────────────────────
            if (!isExpanded)
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 0, 14, 13),
                child: Text(
                  item.message,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12.5,
                    color: previewCol,
                    height: 1.4,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// ── New Badge ─────────────────────────────────────────────────
class _NewBadge extends StatelessWidget {
  const _NewBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
      decoration: BoxDecoration(
        color: const Color(0xFF2E5BFF),
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Text(
        'New',
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w700,
          color: Colors.white,
          letterSpacing: 0.2,
        ),
      ),
    );
  }
}
