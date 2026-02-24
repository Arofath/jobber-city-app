import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jobber_city_app/controllers/city_controller.dart';

class CityBlankScreen extends StatelessWidget {
  const CityBlankScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // ប្រើ Get.put ដើម្បីការពារកំហុស "Controller not found"
    final controller = Get.put(CityController());

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "Your City",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            // ១. របារស្វែងរក (Search Bar)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(15),
              ),
              child: TextField(
                onChanged: (value) => controller.searchQuery.value = value,
                decoration: const InputDecoration(
                  icon: Icon(Icons.search, color: Colors.grey),
                  hintText: "Search city...",
                  border: InputBorder.none,
                ),
              ),
            ),
            const SizedBox(height: 20),

            // ២. បញ្ជីខេត្តក្រុង (Filtered List)
            Expanded(
              child: Obx(() {
                final list = controller.filteredProvinces;
                return ListView.builder(
                  itemCount: list.length,
                  itemBuilder: (context, index) {
                    final city = list[index];
                    return Obx(() {
                      final isSelected = controller.selectedCity.value == city;
                      return ListTile(
                        contentPadding: EdgeInsets.zero,
                        onTap: () => controller.selectCity(city),
                        leading: Icon(
                          isSelected
                              ? Icons.radio_button_checked
                              : Icons.radio_button_off,
                          color: isSelected
                              ? const Color(0xFF246AFD)
                              : Colors.grey,
                        ),
                        title: Text(city, style: const TextStyle(fontSize: 16)),
                      );
                    });
                  },
                );
              }),
            ),

            // ៣. ប៊ូតុង Continue
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () => controller.saveAndNext(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF246AFD),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  child: const Text(
                    "Continue",
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
