import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:jobber_city_app/routes/app_routes.dart';
import 'package:jobber_city_app/utils/theme/asset_icon.dart';
import 'package:jobber_city_app/utils/theme/theme_provider.dart';
import 'package:provider/provider.dart';

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  String selectedLanguage = 'English (US)';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, size: 28),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Settings',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 5),
          child: Column(
            children: [
              _buildProfileCompletedCard(),
              _buildDivider(),
              GestureDetector(
                onTap: () {
                  Navigator.pushNamed(context, AppRoutes.jobSeekingStatus);
                },
                child: _buildSettingItem(
                  'Job Seeking Status',
                  AssetIcon.darkMode,
                  24,
                  24,
                ),
              ),
              _buildDivider(),

              _buildSectionHeader('Account'),
              GestureDetector(
                onTap: () {
                  Navigator.pushNamed(context, AppRoutes.personalInfo);
                },
                child: _buildSettingItem(
                  'Personal Information',
                  AssetIcon.personalInfo,
                  24,
                  24,
                ),
              ),
              GestureDetector(
                onTap: () {
                  Navigator.pushNamed(context, AppRoutes.linkededAccount);
                },
                child: _buildSettingItem(
                  'Linked Accounts',
                  AssetIcon.linkedAccounts,
                  22,
                  22,
                ),
              ),
              _buildDivider(),
              _buildSectionHeader('General'),
              GestureDetector(
                onTap: () {
                  Navigator.pushNamed(context, AppRoutes.notification);
                },
                child: _buildSettingItem(
                  'Notification',
                  AssetIcon.notifications,
                  24,
                  24,
                ),
              ),
              GestureDetector(
                onTap: () {
                  // Navigator.pushNamed(context, AppRoutes.profile);
                },
                child: _buildSettingItem(
                  'Application Issues',
                  AssetIcon.applicationIssues,
                  24,
                  24,
                ),
              ),
              _buildSettingItem('Timezone', AssetIcon.timeZone, 24, 24),
              GestureDetector(
                onTap: () {
                  Navigator.pushNamed(context, AppRoutes.security);
                },
                child: _buildSettingItem(
                  'Security',
                  AssetIcon.security,
                  24,
                  24,
                ),
              ),
              GestureDetector(
                onTap: _showLanguagePicker,
                child: _buildLanguage(
                  'Language',
                  selectedLanguage,
                  AssetIcon.language,
                ),
              ),
              _buildSettingItemWithToggle('Dark Mode', AssetIcon.darkMode),
              GestureDetector(
                onTap: () {
                  Navigator.pushNamed(context, AppRoutes.helpCenter);
                },
                child: _buildSettingItem(
                  'Help Center',
                  AssetIcon.helpCenter,
                  24,
                  24,
                ),
              ),
              GestureDetector(
                onTap: () {
                  Navigator.pushNamed(context, AppRoutes.inviteFriends);
                },
                child: _buildSettingItem(
                  'Invite Friends',
                  AssetIcon.inviteFriends,
                  24,
                  24,
                ),
              ),
              GestureDetector(
                onTap: () {
                  Navigator.pushNamed(context, AppRoutes.cityBlank);
                },
                child: _buildSettingItem('Rate us', AssetIcon.rateUs, 24, 24),
              ),
              _buildDivider(),
              _buildSectionHeader('About'),
              _buildSettingItem(
                'Privacy & Policy',
                AssetIcon.privacyPolicy,
                24,
                24,
              ),
              _buildSettingItem(
                'Terms of Services',
                AssetIcon.termsOfService,
                24,
                24,
              ),
              _buildSettingItem('About us', AssetIcon.aboutUs, 24, 24),
              _buildDivider(),
              GestureDetector(
                onTap: () {
                  Navigator.pushNamed(context, AppRoutes.deactivateAccount);
                },
                child: _buildDangerItem(
                  'Deactivate My Account',
                  AssetIcon.deactivateMyAccount,
                ),
              ),
              GestureDetector(
                onTap: () {
                  _showLogoutBottomSheet(context);
                },
                child: _buildDangerItem('Logout', AssetIcon.logout),
              ),

              SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLanguage(String title, String subtitle, String iconPath) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Row(
        children: [
          Image.asset(
            iconPath,
            width: 24,
            height: 24,
            color: Theme.of(context).iconTheme.color,
          ),
          const SizedBox(width: 20),
          Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          ),
          const Spacer(),
          Text(
            subtitle,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          ),
          const SizedBox(width: 12),
          Icon(Icons.arrow_forward_ios, size: 16),
        ],
      ),
    );
  }

  void _showLogoutBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          decoration: BoxDecoration(
            color: Theme.of(context).bottomSheetTheme.backgroundColor,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Drag indicator
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: Theme.of(context).dividerColor,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),

              // Title
              const Text(
                'Logout',
                style: TextStyle(
                  color: Colors.red,
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 12),
              Divider(thickness: 0.2, color: Theme.of(context).dividerColor),

              const SizedBox(height: 16),
              Text(
                'Are you sure you want to log out?',
                style: TextStyle(
                  fontSize: 18,
                  color: Theme.of(context).textTheme.bodyLarge?.color,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 28),

              // Buttons
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 50,
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () => Navigator.pop(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue.shade50,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        child: Text(
                          'Cancel',
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: SizedBox(
                      height: 50,
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                          // TODO: logout logic here
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Theme.of(
                            context,
                          ).colorScheme.primary,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        child: const Text(
                          'Yes, Logout',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }

  void _showLanguagePicker() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Theme.of(context).dialogTheme.backgroundColor,
          title: Text(
            'Select Language',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: Text(
                  'English (US)',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                trailing: selectedLanguage == 'English (US)'
                    ? Icon(
                        Icons.check,
                        color: Theme.of(context).colorScheme.primary,
                      )
                    : null,
                onTap: () {
                  setState(() {
                    selectedLanguage = 'English (US)';
                  });
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title: Text(
                  'ភាសាខ្មែរ (Khmer)',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                trailing: selectedLanguage == 'ភាសាខ្មែរ (Khmer)'
                    ? Icon(
                        Icons.check,
                        color: Theme.of(context).colorScheme.primary,
                      )
                    : null,
                onTap: () {
                  setState(() {
                    selectedLanguage = 'ភាសាខ្មែរ (Khmer)';
                  });
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDivider() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child: Divider(color: Theme.of(context).dividerColor, thickness: 1.2),
    );
  }

  Widget _buildSettingItem(
    String title,
    String iconPath,
    double width,
    double height,
  ) {
    return ListTile(
      leading: Image.asset(
        iconPath,
        width: width,
        height: height,
        color: Theme.of(context).iconTheme.color,
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      title: Text(
        title,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
      ),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      horizontalTitleGap: 24,
    );
  }

  Widget _buildSettingItemWithToggle(String title, String iconPath) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return ListTile(
          leading: Image.asset(
            iconPath,
            width: 24,
            height: 24,
            color: Theme.of(context).iconTheme.color,
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 6,
          ),
          title: Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          ),
          trailing: Container(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: Transform.scale(
              scaleX: 1,
              scaleY: 0.9,
              child: CupertinoSwitch(
                value: themeProvider.isDarkMode,
                activeTrackColor: Colors.blueAccent,
                onChanged: (value) {
                  themeProvider.toggleTheme();
                },
              ),
            ),
          ),
          horizontalTitleGap: 24,
        );
      },
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          title,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Theme.of(
              context,
            ).textTheme.bodyMedium?.color?.withOpacity(0.6),
          ),
        ),
      ),
    );
  }

  Widget _buildDangerItem(String title, String iconPath) {
    return ListTile(
      leading: Image.asset(iconPath, width: 24, height: 24, color: Colors.red),
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      title: Text(
        title,
        style: const TextStyle(
          color: Colors.red,
          fontSize: 16,
          fontWeight: FontWeight.w700,
        ),
      ),
      trailing: const Icon(
        Icons.arrow_forward_ios,
        size: 16,
        color: Colors.red,
      ),
      horizontalTitleGap: 24,
    );
  }

  Widget _buildProfileCompletedCard() {
    return Container(
      margin: const EdgeInsets.all(12.0),
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        color: Colors.blueAccent,
        borderRadius: BorderRadius.circular(15.0),
        boxShadow: [
          BoxShadow(
            color: Colors.blueAccent.withValues(alpha: 0.3),
            blurRadius: 15,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      child: Row(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: 50,
                height: 50,
                child: CircularProgressIndicator(
                  value: 0.95,
                  strokeWidth: 4,
                  backgroundColor: Colors.white54,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              ),
              Text(
                '95%',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(width: 13.0),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Profile Completed!',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4.0),
                Text(
                  'A complete profile increases the chances of a recruiter being more interested in recruiting you',
                  style: TextStyle(color: Colors.white, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
