import 'package:flutter/material.dart';
import 'package:jobber_city_app/routes/app_routes.dart';
import 'package:jobber_city_app/screens/application_screen/application_screen.dart';
import 'package:jobber_city_app/screens/bookmark_screen/bookmark_screen.dart';
import 'package:jobber_city_app/screens/home_screen/home_screen.dart';
import 'package:jobber_city_app/screens/message_screen/message_screen.dart';
import 'package:jobber_city_app/screens/profile/profile_screen.dart';
import 'package:jobber_city_app/utils/theme/app_colors.dart';
import 'package:jobber_city_app/utils/theme/asset_icon.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  late PersistentTabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = PersistentTabController(initialIndex: 0);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // ── Adaptive colours ───────────────────────────────────
    final activeColor = isDark
        ? const Color(0xFF6B94FF)
        : AppColors.primaryColor;

    final inactiveColor = isDark
        ? const Color(0xFF5A6285)
        : AppColors.thirdColor;

    final navBg = isDark ? const Color(0xFF0F1014) : Colors.white;

    final navBorderColor = isDark
        ? const Color(0xFF1E2130)
        : const Color(0xFFEBEDF5);

    return PersistentTabView(
      context,
      screens: _screens(),
      controller: _tabController,
      items: _navItems(activeColor: activeColor, inactiveColor: inactiveColor),
      navBarHeight: kBottomNavigationBarHeight + 6,
      padding: const EdgeInsets.only(top: 6, bottom: 6),
      navBarStyle: NavBarStyle.style6,
      stateManagement: true,
      handleAndroidBackButtonPress: true,

      // ── backgroundColor is the correct param for nav bg ──
      backgroundColor: navBg,

      // ── Top border via decoration (border only, no color) ─
      decoration: NavBarDecoration(
        border: Border(top: BorderSide(color: navBorderColor, width: 0.75)),
      ),
    );
  }

  // ─────────────────────────────────────────────────────────

  List<Widget> _screens() => [
    _tab(initialRoute: AppRoutes.HomeScreen),
    _tab(initialRoute: AppRoutes.BookmarkScreen),
    _tab(initialRoute: AppRoutes.ApplicationScreen),
    _tab(initialRoute: AppRoutes.MessageScreen),
    _tab(initialRoute: AppRoutes.ProfileScreen),
  ];

  Widget _tab({required String initialRoute}) {
    return Navigator(
      initialRoute: initialRoute,
      onGenerateRoute: _onGenerateRoute,
    );
  }

  Route _onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.HomeScreen:
        return MaterialPageRoute(builder: (_) => HomeScreen());
      case AppRoutes.BookmarkScreen:
        return MaterialPageRoute(builder: (_) => BookmarkScreen());
      case AppRoutes.ApplicationScreen:
        return MaterialPageRoute(builder: (_) => ApplicationScreen());
      case AppRoutes.MessageScreen:
        return MaterialPageRoute(builder: (_) => MessageScreen());
      case AppRoutes.ProfileScreen:
        return MaterialPageRoute(builder: (_) => ProfileScreen());
      default:
        return MaterialPageRoute(builder: (_) => const SizedBox());
    }
  }

  List<PersistentBottomNavBarItem> _navItems({
    required Color activeColor,
    required Color inactiveColor,
  }) {
    return [
      _item(
        activeIcon: AssetIcon.homeFilled,
        inactiveIcon: AssetIcon.home,
        title: "Home",
        activeColor: activeColor,
        inactiveColor: inactiveColor,
      ),
      _item(
        activeIcon: AssetIcon.bookmarkFilled,
        inactiveIcon: AssetIcon.bookmark,
        title: "Bookmark",
        activeColor: activeColor,
        inactiveColor: inactiveColor,
      ),
      _item(
        activeIcon: AssetIcon.applicationFilled,
        inactiveIcon: AssetIcon.application,
        title: "Application",
        activeColor: activeColor,
        inactiveColor: inactiveColor,
      ),
      _item(
        activeIcon: AssetIcon.messageFilled,
        inactiveIcon: AssetIcon.message,
        title: "Message",
        activeColor: activeColor,
        inactiveColor: inactiveColor,
      ),
      _item(
        activeIcon: AssetIcon.profileFilled,
        inactiveIcon: AssetIcon.profile,
        title: "Profile",
        activeColor: activeColor,
        inactiveColor: inactiveColor,
      ),
    ];
  }

  PersistentBottomNavBarItem _item({
    required String activeIcon,
    required String inactiveIcon,
    required String title,
    required Color activeColor,
    required Color inactiveColor,
  }) {
    return PersistentBottomNavBarItem(
      icon: Image.asset(activeIcon, color: activeColor),
      inactiveIcon: Image.asset(inactiveIcon, color: inactiveColor, height: 22),
      title: title,
      textStyle: const TextStyle(fontSize: 12, height: 0.5),
      activeColorPrimary: activeColor,
      inactiveColorPrimary: inactiveColor,
    );
  }
}
