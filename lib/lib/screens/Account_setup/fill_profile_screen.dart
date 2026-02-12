import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:jobber_city_app/lib/utils/constants/App_colors.dart';
import 'package:jobber_city_app/lib/utils/constants/sizes.dart';

class FillProfileScreen extends StatefulWidget {
  const FillProfileScreen({super.key});

  @override
  State<FillProfileScreen> createState() => _FillProfileScreenState();

}

class _FillProfileScreenState extends State<FillProfileScreen> {
  final txtCtrl = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: GColors.black,
      appBar: AppBar(
        title: Text("Fill Your Profile"),
      ),
      body: Column(
        children: [
         Center(
          child: Stack(
            children: [
               SizedBox(
                height: 200, 
                width: 200,
                child: CircleAvatar(
                  backgroundImage: AssetImage("assets/img/onBoarding_images/circle_avatar_.webp"),
                ),
              ),
                Positioned(
                  bottom: 5,
                  right: 5,
                  child: Container(
                    padding:  EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: GColors.borderprimary,
                      shape: BoxShape.circle,
                      border: Border.all(color: GColors.black, width: 3), 
                    ),
                    child:  Icon(
                      Iconsax.edit,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                  
                ),
              ],
            ),
            
            
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              controller: txtCtrl,
              decoration: InputDecoration(
                labelText: "FullName",
                prefixIcon: Icon(Iconsax.user),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20)
                )
              ),
            ),
          ),
          SizedBox(
            height: 10,
          ),
           Padding(
             padding: const EdgeInsets.all(10),
             child: TextField(
              controller: txtCtrl,
              decoration: InputDecoration(
                labelText: "NickName",
              prefixIcon: Icon(Iconsax.user),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20)
                )
              ),
                       ),
           ),
           SizedBox(
            height: 10,
          ),
           Padding(
             padding: const EdgeInsets.all(10),
             child: TextField(
              controller: txtCtrl,
              decoration: InputDecoration(
                labelText: "Data Of Birth",
                prefixIcon: Icon(Iconsax.calendar),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20)
                )
              ),
                       ),
           ),
           SizedBox(
            height: 10,
          ),
           Padding(
             padding: const EdgeInsets.all(10),
             child: TextField(
              controller: txtCtrl,
              decoration: InputDecoration(
                labelText: "Email",
                prefixIcon: Icon(Icons.email_rounded),
                // suffixIcon: Icon(Iconsax.message),
                 
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20)
                )
              ),
                       ),
           ),
           SizedBox(
            height: 10,
          ),
           Padding(
             padding: const EdgeInsets.all(10),
             child: TextField(
              controller: txtCtrl,
              decoration: InputDecoration(
                labelText: "Country",
                prefixIcon: Icon(Iconsax.courthouse),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20)
                )
              ),
                       ),
           ),
           SizedBox(
            height: 10,
          ),
           Padding(
             padding: const EdgeInsets.all(10),
             child: TextField(
              controller: txtCtrl,
              decoration: InputDecoration(
                labelText: "Gender",
                // suffixIcon: Icon(Iconsax.routing),
                prefixIcon: Icon(Icons.male),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20)
                )
              ),
                       ),
           ),
          SizedBox(
            height: GSizes.defaultSpace,
          ),
          SizedBox(
            width: double.infinity,
            height: 55,
            child: ElevatedButton(
              onPressed: (){}, 
            child: Text("Continue",
            style: TextStyle(
              color: GColors.lightContainer,
              fontWeight: FontWeight.bold
            ),),
            style: OutlinedButton.styleFrom(
              backgroundColor: GColors.borderprimary
            ),),
          )

        ],
      ),
    );
  }
}