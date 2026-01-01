// import 'package:flutter/material.dart';
// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:shimmer/shimmer.dart';
// import '../../../../core/theme/app_theme.dart';
// import '../../../../core/constants/app_constants.dart';
// import '../../data/models/project_model.dart';

// class ProjectCard extends StatelessWidget {
//   final ProjectModel project;

//   const ProjectCard({
//     super.key,
//     required this.project,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 300,
//       margin: const EdgeInsets.only(right: 16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withValues(alpha:0.08),
//             blurRadius: 12,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.end,
//         children: [
//           // Image Section
//           Stack(
//             children: [
//               ClipRRect(
//                 borderRadius: const BorderRadius.only(
//                   topLeft: Radius.circular(AppConstants.radiusLarge),
//                   topRight: Radius.circular(AppConstants.radiusLarge),
//                 ),
//                 child: CachedNetworkImage(
//                   imageUrl: project.imageUrl,
//                   height: 200,
//                   width: double.infinity,
//                   fit: BoxFit.cover,
//                   placeholder: (context, url) => Shimmer.fromColors(
//                     baseColor: Colors.grey[300]!,
//                     highlightColor: Colors.grey[100]!,
//                     child: Container(
//                       color: Colors.white,
//                     ),
//                   ),
//                   errorWidget: (context, url, error) => Container(
//                     color: Colors.grey[300],
//                     child: const Icon(Icons.error),
//                   ),
//                 ),
//               ),
//               // Badge
//               if (project.badge.isNotEmpty)
//                 Positioned(
//                   top: 12,
//                   left: 12,
//                   child: Container(
//                     padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//                     decoration: BoxDecoration(
//                       gradient: LinearGradient(
//                         colors: [
//                           _getBadgeColor(project.badge),
//                           _getBadgeColor(project.badge).withValues(alpha:0.8),
//                         ],
//                       ),
//                       borderRadius: BorderRadius.circular(20),
//                       boxShadow: [
//                         BoxShadow(
//                           color: _getBadgeColor(project.badge).withValues(alpha:0.4),
//                           blurRadius: 8,
//                           offset: const Offset(0, 2),
//                         ),
//                       ],
//                     ),
//                     child: Text(
//                       project.badge,
//                       style: const TextStyle(
//                         color: Colors.white,
//                         fontSize: 11,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),
//                 ),
//               // Favorite Button
//               Positioned(
//                 bottom: 12,
//                 right: 12,
//                 child: Container(
//                   padding: const EdgeInsets.all(8),
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     shape: BoxShape.circle,
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black.withValues(alpha:0.1),
//                         blurRadius: 8,
//                       ),
//                     ],
//                   ),
//                   child: const Icon(
//                     Icons.favorite_border,
//                     color: AppThemeManager.redColor,
//                     size: 20,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           // Content Section
//           Padding(
//             padding: const EdgeInsets.all(14),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.end,
//               children: [
//                 // Project Name
//                 Text(
//                   project.name,
//                   maxLines: 1,
//                   overflow: TextOverflow.ellipsis,
//                   textAlign: TextAlign.right,
//                   style: const TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.bold,
//                     color: AppThemeManager.textPrimaryColor,
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 // Location
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.end,
//                   children: [
//                     Expanded(
//                       child: Text(
//                         project.location,
//                         maxLines: 1,
//                         overflow: TextOverflow.ellipsis,
//                         textAlign: TextAlign.right,
//                         style: const TextStyle(
//                           fontSize: 13,
//                           color: AppThemeManager.darkGreyColor,
//                         ),
//                       ),
//                     ),
//                     const SizedBox(width: 4),
//                     const Icon(
//                       Icons.location_on,
//                       size: 16,
//                       color: AppThemeManager.darkGreyColor,
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 12),
//                 // Price
//                 Container(
//                   padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//                   decoration: BoxDecoration(
//                     gradient: LinearGradient(
//                       colors: [
//                         AppThemeManager.primaryColor.withValues(alpha:0.1),
//                         AppThemeManager.primaryColorDark.withValues(alpha:0.05),
//                       ],
//                     ),
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   child: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       const Text(
//                         'يبدأ من ',
//                         style: TextStyle(
//                           fontSize: 12,
//                           color: AppThemeManager.darkGreyColor,
//                         ),
//                       ),
//                       Text(
//                         '${_formatPrice(project.startingPrice)} جنيه',
//                         style: const TextStyle(
//                           fontSize: 15,
//                           fontWeight: FontWeight.bold,
//                           color: AppThemeManager.primaryColor,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 const SizedBox(height: 12),
//                 const Divider(height: 1),
//                 const SizedBox(height: 10),
//                 // Developer Info
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.end,
//                   children: [
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.end,
//                         children: [
//                           const Text(
//                             'المطور',
//                             textAlign: TextAlign.right,
//                             style: TextStyle(
//                               fontSize: 10,
//                               color: AppThemeManager.darkGreyColor,
//                             ),
//                           ),
//                           Text(
//                             project.developerName,
//                             maxLines: 1,
//                             overflow: TextOverflow.ellipsis,
//                             textAlign: TextAlign.right,
//                             style: const TextStyle(
//                               fontSize: 12,
//                               fontWeight: FontWeight.w600,
//                               color: AppThemeManager.textPrimaryColor,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                     const SizedBox(width: 10),
//                     CachedNetworkImage(
//                       imageUrl: project.developerLogo,
//                       width: 28,
//                       height: 28,
//                       errorWidget: (context, url, error) => const Icon(
//                         Icons.business,
//                         size: 28,
//                         color: AppThemeManager.darkGreyColor,
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Color _getBadgeColor(String badge) {
//     switch (badge) {
//       case 'جديد':
//         return AppThemeManager.greenColor;
//       case 'عرض حصري':
//         return AppThemeManager.redColor;
//       case 'أفضل سعر':
//         return AppThemeManager.yellowColor;
//       default:
//         return AppThemeManager.primaryColor;
//     }
//   }

//   String _formatPrice(double price) {
//     if (price >= 1000000) {
//       return '${(price / 1000000).toStringAsFixed(1)} مليون';
//     } else if (price >= 1000) {
//       return '${(price / 1000).toStringAsFixed(0)} ألف';
//     }
//     return price.toStringAsFixed(0);
//   }
// }
