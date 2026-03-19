import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class NotificationSettingScreen extends StatefulWidget {
  const NotificationSettingScreen({super.key});

  @override
  State<NotificationSettingScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationSettingScreen> {
  final List<Map<String, dynamic>> notifications = [
    {'title': 'General Notification', 'isEnabled': true},
    {'title': 'Sound', 'isEnabled': true},
    {'title': 'Vibrate', 'isEnabled': false},
    {
      'title': 'Notify me when there is a job\nrecommendation',
      'isEnabled': true,
    },
    {'title': 'Notify me when there is a job\ninvitation', 'isEnabled': true},
    {
      'title': 'Notify me when a recruiter view my\nprofile',
      'isEnabled': false,
    },
    {'title': 'App Update', 'isEnabled': true},
    {'title': 'New Services Available', 'isEnabled': false},
    {'title': 'New Tips Available', 'isEnabled': true},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: Theme.of(context).iconTheme.color,
            size: 28,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Notification',
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 22),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
        child: ListView.builder(
          itemCount: notifications.length,
          itemBuilder: (context, index) {
            return Container(
              margin: const EdgeInsets.only(bottom: 20),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      notifications[index]['title'],
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 5),
                    child: Transform.scale(
                      scaleX: 1,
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
