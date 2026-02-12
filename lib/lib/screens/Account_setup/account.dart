import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/route_manager.dart';
import 'package:iconsax/iconsax.dart';
import 'package:jobber_city_app/lib/screens/Account_setup/Job_type_screen.dart';
import 'package:jobber_city_app/lib/utils/constants/App_colors.dart';

class Account extends StatefulWidget {
  const Account({super.key});

  @override
  State<Account> createState() => _AccountState();
}

class _AccountState extends State<Account> {
  // 1. The original list of locations
  final List<String> _allLocals = [
    "Phnom Penh", "Siem Reap", "BattamBang", "Pailin",
    "Preah Sihaknouk", "Preah Vihea", "Koh Kong", "Tbong Kmom",
    "Banteay Meanchey", "Kandal", "Takeo", 

  ];

  
  List<String> _filteredLocals = [];
  String? selectedlocal = "Phnom Penh";
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();

    _allLocals.sort(); 
    _filteredLocals = _allLocals;
  }

  void _filterSearch(String query) {
    setState(() {
      _filteredLocals = _allLocals
          .where((local) => local.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: GColors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent, 
        elevation: 0,
        title: const Text("Your Region"),
      ),
      body: Column(
        children: [
          // Search Input
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: TextField(
              controller: _searchController,
              onChanged: _filterSearch, 
              style: const TextStyle(color: GColors.white),
              decoration: InputDecoration(
                labelText: "Search",
                labelStyle: const TextStyle(color: GColors.darkergrey),
                prefixIcon: const Icon(Iconsax.search_normal, color: GColors.darkergrey),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: const BorderSide(color: GColors.darkergrey),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: const BorderSide(color: GColors.borderprimary),
                ),
              ),
            ),
          ),

          // Region List
          Expanded(
            child: ListView.builder(
              itemCount: _filteredLocals.length,
              itemBuilder: (context, index) {
                final local = _filteredLocals[index];
                final isSelected = selectedlocal == local;
                return ListTile(
                  onTap: () => setState(() => selectedlocal = local),
                  leading: Icon(
                    isSelected ? Icons.radio_button_checked : Icons.radio_button_off,
                    color: isSelected ? GColors.borderprimary : GColors.darkergrey,
                  ),
                  title: Text(
                    local,
                    style: TextStyle(
                      color: isSelected ? GColors.dark : GColors.darkergrey,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                );
              },
            ),
          ),

          // Continue Button
          Padding(
            padding: const EdgeInsets.all(20),
            child: SizedBox(
              width: double.infinity, 
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  print("Selected region: $selectedlocal");
                  Get.to(()=> JobTypeScreen());
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: GColors.borderprimary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: const Text(
                  "Continue",
                  style: TextStyle(
                    color: GColors.lightContainer,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}