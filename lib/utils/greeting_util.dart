import 'package:get/get.dart'; // ✅ Required for .tr

class GreetingUtil {
  static String getGreeting() {
    final hour = DateTime.now().hour;

    if (hour < 12) {
      return 'greet_morning'.tr;
    } else if (hour < 17) {
      return 'greet_afternoon'.tr;
    } else {
      return 'greet_evening'.tr;
    }
  }
}
