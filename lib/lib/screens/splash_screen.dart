// import 'package:flutter/material.dart';
// import 'package:get/route_manager.dart';
// import 'package:get/utils.dart';
// import 'package:jobber_city_app/utils/onBoarding%20Controller/onboarding_navigation.dart';

// class SplashScreen extends StatefulWidget {
//   const SplashScreen({super.key});

//   @override
//   State<SplashScreen> createState() => _SplashScreenState();
// }

// class _SplashScreenState extends State<SplashScreen>
//     with SingleTickerProviderStateMixin {

//   late AnimationController _controller;
//   late Animation<double> _fadeAnimation;
//   late Animation<double> _scaleAnimation;

//   @override
//   void initState() {
//     super.initState();

//     _controller = AnimationController(
//       vsync: this,
//       duration: const Duration(seconds: 2),
//     );

//     _fadeAnimation = Tween<double>(
//       begin: 0.0,
//       end: 1.0,
//     ).animate(_controller);

//     _scaleAnimation = Tween<double>(
//       begin: 0.8,
//       end: 1.0,
//     ).animate(
//       CurvedAnimation(
//         parent: _controller,
//         curve: Curves.easeOut,
//       ),
//     );

//     _controller.forward();

//     // Navigate after splash
//     Future.delayed(const Duration(seconds: 3), () {
      
//       OnTap()=> Get.to(() => onboardingNavigation());
//       // Navigator.pushReplacement(
//       //   context,
//       //   MaterialPageRoute(builder: (_) => const HomeScreen()),
//       // );
    
//     });
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         width: double.infinity,
//         height: double.infinity,
//         decoration: const BoxDecoration(
//           color: Colors.black, // or your brand color
//         ),
//         child: Center(
//           child: FadeTransition(
//             opacity: _fadeAnimation,
//             child: ScaleTransition(
//               scale: _scaleAnimation,
//               child: Image.asset(
//                 "assets/logos/JBC_logo.png",
//                 width: 180,
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
