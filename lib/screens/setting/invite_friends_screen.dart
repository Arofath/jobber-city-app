import 'package:flutter/material.dart';

class InviteFriendsScreen extends StatefulWidget {
  const InviteFriendsScreen({super.key});

  @override
  State<InviteFriendsScreen> createState() => _InviteFriendsScreenState();
}

class _InviteFriendsScreenState extends State<InviteFriendsScreen> {
  final List<bool> _isInvited = List.generate(25, (index) => false);

  final List<Map<String, dynamic>> friends = [
    {
      'image': 'assets/setting_image/profile_two.jpg',
      'name': 'Jane Smith',
      'phone': '234-567-890',
    },
    {
      'image': 'assets/setting_image/profile_three.jpg',
      'name': 'Mike Johnson',
      'phone': '345-678-901',
    },
    {
      'image': 'assets/setting_image/profile_four.jpg',
      'name': 'Sarah Williams',
      'phone': '456-789-012',
    },
    {
      'image': 'assets/setting_image/profile_five.jpg',
      'name': 'David Brown',
      'phone': '567-890-123',
    },
    {
      'image': 'assets/setting_image/profile_six.jpg',
      'name': 'Emily Davis',
      'phone': '678-901-234',
    },
    {
      'image': 'assets/setting_image/profile_seven.jpg',
      'name': 'Chris Wilson',
      'phone': '789-012-345',
    },
    {
      'image': 'assets/setting_image/profile_eight.jpg',
      'name': 'Amanda Miller',
      'phone': '890-123-456',
    },
    {
      'image': 'assets/setting_image/profile_nine.jpg',
      'name': 'Robert Taylor',
      'phone': '901-234-567',
    },
    {
      'image': 'assets/setting_image/profile_ten.jpg',
      'name': 'Lisa Anderson',
      'phone': '012-345-678',
    },
    {
      'image': 'assets/setting_image/profile_one.jpg',
      'name': 'James Thomas',
      'phone': '123-456-789',
    },
    {
      'image': 'assets/setting_image/profile_two.jpg',
      'name': 'Jennifer Jackson',
      'phone': '234-567-890',
    },
    {
      'image': 'assets/setting_image/profile_three.jpg',
      'name': 'William White',
      'phone': '345-678-901',
    },
    {
      'image': 'assets/setting_image/profile_four.jpg',
      'name': 'Patricia Harris',
      'phone': '456-789-012',
    },
    {
      'image': 'assets/setting_image/profile_five.jpg',
      'name': 'Richard Martin',
      'phone': '567-890-123',
    },
    {
      'image': 'assets/setting_image/profile_six.jpg',
      'name': 'Linda Thompson',
      'phone': '678-901-234',
    },
    {
      'image': 'assets/setting_image/profile_seven.jpg',
      'name': 'Charles Garcia',
      'phone': '789-012-345',
    },
    {
      'image': 'assets/setting_image/profile_eight.jpg',
      'name': 'Barbara Martinez',
      'phone': '890-123-456',
    },
    {
      'image': 'assets/setting_image/profile_nine.jpg',
      'name': 'Joseph Robinson',
      'phone': '901-234-567',
    },
    {
      'image': 'assets/setting_image/profile_ten.jpg',
      'name': 'Nancy Clark',
      'phone': '012-345-678',
    },
    {
      'image': 'assets/setting_image/profile_one.jpg',
      'name': 'Thomas Rodriguez',
      'phone': '123-456-789',
    },
    {
      'image': 'assets/setting_image/profile_two.jpg',
      'name': 'Betty Lewis',
      'phone': '234-567-890',
    },
    {
      'image': 'assets/setting_image/profile_three.jpg',
      'name': 'Daniel Lee',
      'phone': '345-678-901',
    },
    {
      'image': 'assets/setting_image/profile_four.jpg',
      'name': 'Helen Walker',
      'phone': '456-789-012',
    },
    {
      'image': 'assets/setting_image/profile_five.jpg',
      'name': 'Matthew Hall',
      'phone': '567-890-123',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Invite Friends',
          style: TextStyle(
            color: Colors.black,
            fontSize: 22,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: ListView.builder(
        itemCount: friends.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.all(18.0),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 29,
                  backgroundImage: AssetImage(friends[index]['image']),
                ),
                SizedBox(width: 20),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      friends[index]['name'],
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      friends[index]['phone'],
                      style: TextStyle(fontSize: 16),
                    ),
                  ],
                ),
                Spacer(),
                SizedBox(
                  height: 33,
                  width: 105,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _isInvited[index]
                          ? Colors.white
                          : Colors.blue,
                      foregroundColor: _isInvited[index]
                          ? Colors.blue
                          : Colors.white,
                      side: BorderSide(
                        color: _isInvited[index]
                            ? Colors.blue
                            : Colors.transparent,
                        width: 1,
                      ),
                    ),
                    onPressed: () {
                      setState(() {
                        _isInvited[index] = !_isInvited[index];
                      });
                    },
                    child: Text(_isInvited[index] ? 'Invited' : 'Invite'),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
