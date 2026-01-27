import 'package:flutter/material.dart';
import 'package:jobber_city_app/utils/theme/asset_icon.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFE5E5E5),
      appBar: AppBar(
        title: Text('Home Screen'),
        automaticallyImplyLeading: false,
      ),
      body: Image.asset(
        AssetIcon.bookmarkFilled,
        color: Colors.amber,
        width: 100,
        height: 100,
      ),
    );
  }
}
