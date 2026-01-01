// import 'package:flutter/material.dart';
// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:shimmer/shimmer.dart';
// import '../../../../core/theme/app_theme.dart';
// import '../../../../core/constants/app_constants.dart';
// import '../../data/models/city_model.dart';

// class CityCard extends StatelessWidget {
//   final CityModel city;

//   const CityCard({
//     super.key,
//     required this.city,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 160,
//       margin: const EdgeInsets.only(right: 12),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withValues(alpha:0.1),
//             blurRadius: 10,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Stack(
//         children: [
//           // Background Image
//           ClipRRect(
//             borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
//             child: CachedNetworkImage(
//               imageUrl: city.imageUrl,
//               height: 200,
//               width: double.infinity,
//               fit: BoxFit.cover,
//               placeholder: (context, url) => Shimmer.fromColors(
//                 baseColor: Colors.grey[300]!,
//                 highlightColor: Colors.grey[100]!,
//                 child: Container(
//                   color: Colors.white,
//                 ),
//               ),
//               errorWidget: (context, url, error) => Container(
//                 color: Colors.grey[300],
//                 child: const Icon(Icons.error),
//               ),
//             ),
//           ),
//           // Gradient Overlay
//           Container(
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
//               gradient: LinearGradient(
//                 begin: Alignment.topCenter,
//                 end: Alignment.bottomCenter,
//                 colors: [
//                   Colors.transparent,
//                   Colors.black.withValues(alpha:0.7),
//                 ],
//               ),
//             ),
//           ),
//           // Content
//           Positioned(
//             bottom: 0,
//             left: 0,
//             right: 0,
//             child: Padding(
//               padding: const EdgeInsets.all(12),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.end,
//                 children: [
//                   Text(
//                     city.name,
//                     textAlign: TextAlign.right,
//                     style: const TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.white,
//                     ),
//                   ),
//                   const SizedBox(height: 4),
//                   Container(
//                     padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                     decoration: BoxDecoration(
//                       color: AppThemeManager.primaryColor.withValues(alpha:0.9),
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: Text(
//                       '${city.projectCount} مشروع',
//                       style: const TextStyle(
//                         fontSize: 11,
//                         fontWeight: FontWeight.w600,
//                         color: Colors.white,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
