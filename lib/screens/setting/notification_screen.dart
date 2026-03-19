import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart'; // REQUIRED for .tr

class NotificationSettingScreen extends StatefulWidget {
  const NotificationSettingScreen({super.key});

  @override
  State<NotificationSettingScreen> createState() =>
      _NotificationSettingScreenState();
}

class _NotificationSettingScreenState extends State<NotificationSettingScreen> {
  // Use translation keys as titles
  final List<Map<String, dynamic>> notifications = [
    {'title': 'gen_noti', 'isEnabled': true},
    {'title': 'sound', 'isEnabled': true},
    {'title': 'vibrate', 'isEnabled': false},
    {'title': 'job_remind', 'isEnabled': true},
    {'title': 'job_invite', 'isEnabled': true},
    {'title': 'view_profile', 'isEnabled': false},
    {'title': 'app_update', 'isEnabled': true},
    {'title': 'new_service', 'isEnabled': false},
    {'title': 'new_tips', 'isEnabled': true},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        scrolledUnderElevation: 0,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: Theme.of(context).iconTheme.color,
            size: 28,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'notification_title'.tr,
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 22),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        child: ListView.builder(
          physics: const BouncingScrollPhysics(),
          itemCount: notifications.length,
          itemBuilder: (context, index) {
            // FIX: Ensure title is treated as a String to avoid red screen errors
            final String titleKey = notifications[index]['title'].toString();

            return Container(
              margin: const EdgeInsets.only(bottom: 20),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      titleKey.tr,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        height: 1.4, // Better spacing for Khmer script
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 5),
                    child: Transform.scale(
                      scaleY: 0.9,
                      child: CupertinoSwitch(
                        value: notifications[index]['isEnabled'],
                        activeTrackColor: Colors.blue,
                        onChanged: (value) {
                          setState(() {
                            notifications[index]['isEnabled'] = value;
                          });
                        },
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
