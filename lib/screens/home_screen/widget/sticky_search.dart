import 'package:flutter/material.dart';

class SearchBarDelegate extends SliverPersistentHeaderDelegate {
  final Widget child;
  final double height;

  SearchBarDelegate({required this.child, this.height = 60});

  @override
  double get minExtent => height;

  @override
  double get maxExtent => height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: child,
    );
  }

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) {
    return false;
  }
}

// return Scaffold(
//       body: NestedScrollView(
//         physics: const BouncingScrollPhysics(),
//         headerSliverBuilder: (context, innerBoxIsScrolled) {
//           return [
//             // 🔹 Animated AppBar
//             SliverAppBar(
//               pinned: true,
//               expandedHeight: 120,
//               backgroundColor: Colors.white,
//               elevation: innerBoxIsScrolled ? 4 : 0,
//               flexibleSpace: FlexibleSpaceBar(
//                 background: Padding(
//                   padding: const EdgeInsets.all(16.0),
//                   child: Align(
//                     alignment: Alignment.bottomCenter,
//                     child: _buildAppBar(),
//                   ),
//                 ),
//               ),
//             ),

//             // 🔹 Sticky Search Bar
//             SliverPersistentHeader(
//               pinned: true,
//               delegate: SearchBarDelegate(child: _buildSearchBar()),
//             ),
//           ];
//         },

//         // 🔹 Scrollable Content
//         body: SingleChildScrollView(
//           physics: const BouncingScrollPhysics(),
//           child: Padding(
//             padding: const EdgeInsets.all(16.0),
//             child: Column(
//               children: [
//                 const SizedBox(height: 20),
//                 _buildCardPoster(context),
//                 const SizedBox(height: 20),

//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Text(
//                       'Recommendation',
//                       style: GoogleFonts.roboto(
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     Text(
//                       'See All',
//                       style: GoogleFonts.roboto(
//                         fontSize: 14,
//                         color: AppColors.primaryColor,
//                       ),
//                     ),
//                   ],
//                 ),

//                 const SizedBox(height: 10),
//                 _buildRecommendation(height, width),
//                 const SizedBox(height: 20),

//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Text(
//                       'Recent Jobs',
//                       style: GoogleFonts.roboto(
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     Text(
//                       'See All',
//                       style: GoogleFonts.roboto(
//                         fontSize: 14,
//                         color: AppColors.primaryColor,
//                       ),
//                     ),
//                   ],
//                 ),

//                 const SizedBox(height: 10),
//                 _buildCategory(),
//                 const SizedBox(height: 10),
//                 _buildRecentJobs(width),
//                 const SizedBox(height: 20),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
