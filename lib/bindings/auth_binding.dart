import 'package:get/get.dart';

import '../controllers/auth_controller.dart';

class AuthBinding extends Bindings {
  @override
  void dependencies() {
    // ប្រើ lazyPut ដើម្បីឱ្យវាបង្កើត Controller តែនៅពេលដែល App ត្រូវការប្រើប៉ុណ្ណោះ
    // វាជួយសន្សំសំចៃ Memory បានយ៉ាងល្អ
    Get.lazyPut<AuthController>(() => AuthController());
  }
}
