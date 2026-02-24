import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../routes/app_routes.dart';

class CityController extends GetxController {
  var selectedCity =
      "".obs; // ប្រើ String ជំនួស List បើចង់ឱ្យរើសបានតែ ១ ដូចក្នុងរូប
  var searchQuery = "".obs;

  final List<String> provinces = [
    'Phnom Penh',
    'Banteay Meanchey',
    'Battambang',
    'Kampong Cham',
    'Kampong Chhnang',
    'Kampong Speu',
    'Kampong Thom',
    'Kampot',
    'Kandal',
    'Kep',
    'Koh Kong',
    'Kratie',
    'Mondulkiri',
    'Oddar Meanchey',
    'Pailin',
    'Preah Sihanouk',
    'Preah Vihear',
    'Prey Veng',
    'Pursat',
    'Ratanakiri',
    'Siem Reap',
    'Stung Treng',
    'Svay Rieng',
    'Takeo',
    'Tboung Khmum',
  ];

  // Logic សម្រាប់ Filter ឈ្មោះខេត្តក្រុងពេលវាយស្វែងរក
  List<String> get filteredProvinces {
    if (searchQuery.isEmpty) return provinces;
    return provinces
        .where((p) => p.toLowerCase().contains(searchQuery.value.toLowerCase()))
        .toList();
  }

  void selectCity(String city) {
    selectedCity.value = city;
  }

  Future<void> saveAndNext() async {
    if (selectedCity.isEmpty) return;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('selected_city', selectedCity.value);
    Get.toNamed(AppRoutes.SelectExpertiseScreen);
  }
}
