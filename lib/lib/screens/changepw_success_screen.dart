import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jobber_city_app/lib/screens/login_screen.dart';
import 'package:jobber_city_app/lib/utils/constants/App_colors.dart';

class ChangepwSuccessScreen extends StatelessWidget {
  const ChangepwSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: GColors.black,
      appBar: AppBar(
        automaticallyImplyLeading: false, 
        backgroundColor: Colors.transparent
        ),
      body: Padding(
        padding:  EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
        
          Center(
            child: Container(
            margin: EdgeInsets.symmetric(horizontal: 20),
            padding:  EdgeInsets.symmetric(vertical: 40, horizontal: 20),
            decoration: BoxDecoration(
              color: GColors.borderprimary.withOpacity(0.1), 
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: GColors.borderprimary.withOpacity(0.2)),
            ),
              child: Column(
                mainAxisSize: MainAxisSize.min, 
                children: [
                    TweenAnimationBuilder(
                      tween: Tween<double>(begin: 0, end: 1),
                      duration:  Duration(milliseconds: 800),
                      curve: Curves.elasticOut,
                      builder: (context, double value, child) {
                        return Transform.scale(
                          scale: value,
                          child: Container(
                            width: 100,
                            height: 100,
                            decoration: BoxDecoration(
                              color: GColors.borderprimary,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: GColors.borderprimary.withOpacity(0.4),
                                  blurRadius: 20,
                                  spreadRadius: 2,
                                )
                              ],
                            ),
                            child: Icon(Icons.check, color: Colors.white, size: 60),
                          ),
                        );
                      },
                    ),

          SizedBox(height: 30),

   
          TweenAnimationBuilder(
            tween: Tween<double>(begin: 0, end: 1),
            duration: Duration(milliseconds: 600),
            builder: (context, double value, child) {
              return Opacity(
                opacity: value,
                child: Padding(
                  padding: EdgeInsets.only(top: 20 * (1 - value)),
                  child: child,
                ),
              );
            },
            child: Text(
              "Password Changed!",
              style: TextStyle(
                color: Colors.black, 
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          SizedBox(height: 15),

      
           Text(
            "Your password has been reset successfully.\nNow you can log in with your new password.",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.grey, 
              fontSize: 14,
              height: 1.5, // Improves readability
            ),
          ),
        ],
      ),
    ),
  ),

             Spacer(),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () => Get.offAll(() =>  LoginScreen()),
                style: ElevatedButton.styleFrom(
                  backgroundColor: GColors.borderprimary,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                ),
                child:  Text(
                  "Back to Login",
                  style: TextStyle(color: GColors.lightContainer, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}