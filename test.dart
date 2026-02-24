// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:jobber_city_app/controllers/category_controller.dart';

// class CategoryTestScreen extends StatelessWidget {
//   const CategoryTestScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     // ចាក់បញ្ចូល Controller ដើម្បីចាប់ផ្ដើមទាញទិន្នន័យ
//     //final controller = Get.put(CategoryTestController());

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Category Test Screen"),
//         backgroundColor: const Color(0xFF246AFD),
//         foregroundColor: Colors.white,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(20.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const Text(
//               "បញ្ជី Category ដែលទាញបានពី jobList:",
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 10),

//             // បង្ហាញ Category ទាំងអស់ដែលរកឃើញ
//             Obx(
//               () => Container(
//                 width: double.infinity,
//                 padding: const EdgeInsets.all(15),
//                 decoration: BoxDecoration(
//                   color: Colors.blue.withOpacity(0.1),
//                   borderRadius: BorderRadius.circular(12),
//                   border: Border.all(color: const Color(0xFF246AFD)),
//                 ),
//                 child: controller.categories.isEmpty
//                     ? const Text(
//                         "❌ រកមិនឃើញ Category ទេ (បញ្ជីទទេ)",
//                         style: TextStyle(
//                           color: Colors.red,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       )
//                     : Wrap(
//                         spacing: 8,
//                         runSpacing: 8,
//                         children: controller.categories.map((cat) {
//                           return Chip(
//                             label: Text(cat),
//                             backgroundColor: Colors.white,
//                             side: const BorderSide(color: Color(0xFF246AFD)),
//                           );
//                         }).toList(),
//                       ),
//               ),
//             ),

//             const SizedBox(height: 30),
//             const Text(
//               "ការណែនាំសម្រាប់ពិនិត្យ (Debugging):",
//               style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 10),
//             const Card(
//               child: Padding(
//                 padding: EdgeInsets.all(15.0),
//                 child: Text(
//                   "១. ប្រសិនបើឃើញតែពាក្យ 'General' មានន័យថា Key ក្នុង jobList មិនត្រូវនឹង Model ទេ។\n\n"
//                   "២. ប្រសិនបើចេញបញ្ជីទទេ [] មានន័យថា Logic ក្នុង Controller កំពុងជម្រុះទិន្នន័យចោលអស់។\n\n"
//                   "៣. សូមពិនិត្យមើល 'Debug Console' ក្នុង VS Code ដើម្បីមើល Log លម្អិត។",
//                   style: TextStyle(height: 1.5),
//                 ),
//               ),
//             ),

//             const Spacer(),
//             // ប៊ូតុងសម្រាប់សាកល្បងទាញទិន្នន័យម្ដងទៀត
//             SizedBox(
//               width: double.infinity,
//               height: 50,
//               child: ElevatedButton(
//                 onPressed: () => controller.testExtractCategories(),
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: const Color(0xFF246AFD),
//                 ),
//                 child: const Text(
//                   "ទាញទិន្នន័យឡើងវិញ (Refresh)",
//                   style: TextStyle(color: Colors.white),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
