import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:jobber_city_app/utils/theme/asset_icon.dart';

class LinkedAccountScreen extends StatefulWidget {
  const LinkedAccountScreen({super.key});

  @override
  State<LinkedAccountScreen> createState() => _LinkedAccountScreenState();
}

class _LinkedAccountScreenState extends State<LinkedAccountScreen> {
  final List<Map<String, dynamic>> _linkedAccounts = [
    {
      'name': 'Google',
      'icon': AssetIcon.google,
      'isLinked': true,
      'size': 29.0,
    },
    {'name': 'Apple', 'icon': AssetIcon.apple, 'isLinked': true, 'size': 37.0},
    {
      'name': 'Facebook',
      'icon': AssetIcon.facebook,
      'isLinked': true,
      'size': 39.0,
    },
    {
      'name': 'Twitter',
      'icon': AssetIcon.twitter,
      'isLinked': false,
      'size': 42.0,
    },
    {
      'name': 'Linkedin',
      'icon': AssetIcon.linkedin,
      'isLinked': false,
      'size': 34.0,
    },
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
        title: Text(
          'Linked Accounts',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 22,
            color: Theme.of(context).textTheme.titleLarge?.color,
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
              child: ListView.builder(
                itemCount: _linkedAccounts.length,
                itemBuilder: (context, index) {
                  final account = _linkedAccounts[index];
                  return Container(
                    margin: const EdgeInsets.only(bottom: 23),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child:
                              account['name'] == 'Apple' &&
                                  Theme.of(context).brightness ==
                                      Brightness.dark
                              ? ColorFiltered(
                                  colorFilter: const ColorFilter.mode(
                                    Colors.white,
                                    BlendMode.srcIn,
                                  ),
                                  child: Image.asset(
                                    account['icon'],
                                    width: account['size'],
                                    height: account['size'],
                                    fit: BoxFit.cover,
                                  ),
                                )
                              : Image.asset(
                                  account['icon'],
                                  width: account['size'],
                                  height: account['size'],
                                  fit: BoxFit.cover,
                                ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Text(
                            account['name'],
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: Theme.of(
                                context,
                              ).textTheme.bodyLarge?.color,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(vertical: 5),
                          child: Transform.scale(
                            scaleX: 1,
                            scaleY: 0.9,

                            child: CupertinoSwitch(
                              value: account['isLinked'],
                              activeTrackColor: Colors.blue,
                              onChanged: (value) {
                                setState(() {
                                  _linkedAccounts[index]['isLinked'] = value;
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
          ),
        ],
      ),
    );
  }
}
