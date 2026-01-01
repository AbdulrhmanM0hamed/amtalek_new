// import 'package:flutter/material.dart';
// import '../../../../core/utils/constant/styles_manger.dart';
// import '../../../../core/utils/constant/font_manger.dart';
// import '../../../../core/utils/widgets/custom_image_view.dart';
// import '../../../agents/data/models/developer.dart';

// class DeveloperHeroHeader extends StatelessWidget {
//   final Developer developer;

//   const DeveloperHeroHeader({
//     super.key,
//     required this.developer,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       fit: StackFit.expand,
//       children: [
//         // Cover Image with Gradient Overlay
//         CustomImageView(
//           imagePath: developer.image,
//           width: double.infinity,
//           height: double.infinity,
//           fit: BoxFit.cover,
//         ),
        
//         // Gradient Overlay
//         Container(
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               begin: Alignment.topCenter,
//               end: Alignment.bottomCenter,
//               colors: [
//                 Colors.black.withValues(alpha: 0.3),
//                 Colors.black.withValues(alpha: 0.7),
//               ],
//             ),
//           ),
//         ),
        
//         // Content
//         Positioned(
//           bottom: 0,
//           left: 0,
//           right: 0,
//           child: Container(
//             padding: const EdgeInsets.all(20),
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 begin: Alignment.topCenter,
//                 end: Alignment.bottomCenter,
//                 colors: [
//                   Colors.transparent,
//                   Colors.black.withValues(alpha: 0.8),
//                 ],
//               ),
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Company Logo
//                 Container(
//                   width: 80,
//                   height: 80,
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(16),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black.withValues(alpha: 0.2),
//                         blurRadius: 15,
//                         offset: const Offset(0, 4),
//                       ),
//                     ],
//                   ),
//                   child: ClipRRect(
//                     borderRadius: BorderRadius.circular(16),
//                     child: Image.network(
//                       developer.image,
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                 ),
                
//                 const SizedBox(height: 16),
                
//                 // Company Name
//                 Row(
//                   children: [
//                     Expanded(
//                       child: Text(
//                         developer.name,
//                         style: getBoldStyle(
//                           fontFamily: FontConstant.cairo,
//                           fontSize: FontSize.size24,
//                           color: Colors.white,
//                         ),
//                       ),
//                     ),
//                     if (developer.isVerified)
//                       Container(
//                         padding: const EdgeInsets.symmetric(
//                           horizontal: 12,
//                           vertical: 6,
//                         ),
//                         decoration: BoxDecoration(
//                           color: const Color(0xFF4CAF50),
//                           borderRadius: BorderRadius.circular(20),
//                           boxShadow: [
//                             BoxShadow(
//                               color: const Color(0xFF4CAF50).withValues(alpha: 0.3),
//                               blurRadius: 8,
//                               offset: const Offset(0, 2),
//                             ),
//                           ],
//                         ),
//                         child: Row(
//                           mainAxisSize: MainAxisSize.min,
//                           children: [
//                             const Icon(
//                               Icons.verified,
//                               color: Colors.white,
//                               size: 16,
//                             ),
//                             const SizedBox(width: 4),
//                             Text(
//                               'موثق',
//                               style: getBoldStyle(
//                                 fontFamily: FontConstant.cairo,
//                                 fontSize: FontSize.size12,
//                                 color: Colors.white,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                   ],
//                 ),
                
//                 const SizedBox(height: 8),
                
//                 // Location
//                 Row(
//                   children: [
//                     const Icon(
//                       Icons.location_on,
//                       color: Colors.white70,
//                       size: 16,
//                     ),
//                     const SizedBox(width: 4),
//                     Text(
//                       developer.location,
//                       style: getRegularStyle(
//                         fontFamily: FontConstant.cairo,
//                         fontSize: FontSize.size14,
//                         color: Colors.white70,
//                       ),
//                     ),
//                   ],
//                 ),
                
//                 const SizedBox(height: 12),
                
//                 // Rating & Established Year
//                 Row(
//                   children: [
//                     // Rating
//                     Container(
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 12,
//                         vertical: 6,
//                       ),
//                       decoration: BoxDecoration(
//                         color: Colors.white.withValues(alpha: 0.2),
//                         borderRadius: BorderRadius.circular(20),
//                         border: Border.all(
//                           color: Colors.white.withValues(alpha: 0.3),
//                         ),
//                       ),
//                       child: Row(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           const Icon(
//                             Icons.star,
//                             color: Colors.amber,
//                             size: 16,
//                           ),
//                           const SizedBox(width: 4),
//                           Text(
//                             developer.rating.toString(),
//                             style: getBoldStyle(
//                               fontFamily: FontConstant.cairo,
//                               fontSize: FontSize.size14,
//                               color: Colors.white,
//                             ),
//                           ),
//                           const SizedBox(width: 4),
//                           Text(
//                             '(${developer.reviewsCount} تقييم)',
//                             style: getRegularStyle(
//                               fontFamily: FontConstant.cairo,
//                               fontSize: FontSize.size12,
//                               color: Colors.white70,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
                    
//                     const SizedBox(width: 12),
                    
//                     // Established Year
//                     Container(
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 12,
//                         vertical: 6,
//                       ),
//                       decoration: BoxDecoration(
//                         color: Colors.white.withValues(alpha: 0.2),
//                         borderRadius: BorderRadius.circular(20),
//                         border: Border.all(
//                           color: Colors.white.withValues(alpha: 0.3),
//                         ),
//                       ),
//                       child: Row(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           const Icon(
//                             Icons.calendar_today,
//                             color: Colors.white70,
//                             size: 14,
//                           ),
//                           const SizedBox(width: 6),
//                           Text(
//                             'منذ ${developer.establishedYear}',
//                             style: getRegularStyle(
//                               fontFamily: FontConstant.cairo,
//                               fontSize: FontSize.size12,
//                               color: Colors.white,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }
