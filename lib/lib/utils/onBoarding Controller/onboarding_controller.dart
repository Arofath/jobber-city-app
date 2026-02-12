import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jobber_city_app/lib/screens/login_screen.dart';

class OnboardingController extends GetxController {
  static OnboardingController get instance => Get.find();

  final PageController pageController = PageController();
  RxInt currentPage = 0.obs;

  void updatePageIndicator(int index) => currentPage.value = index;

  void dotNavigationOnClick(int index) {
    currentPage.value = index;
    pageController.jumpToPage(index);
  }

  void nextPage() { 
    if (currentPage.value == 2){
      Get.to(LoginScreen());

    }else{
      int page = currentPage.value + 1 ;
      pageController.jumpToPage(page);
    }
}
  void skipPage(){
    currentPage.value = 2;
    pageController.jumpToPage(2);
  }
}

