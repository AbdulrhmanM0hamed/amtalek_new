// import 'package:flutter/material.dart';
// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:shimmer/shimmer.dart';
// import '../../../../core/utils/theme/app_colors.dart';
// import '../../../../core/utils/constant/styles_manger.dart';
// import '../../../../core/utils/constant/font_manger.dart';
// import '../../data/models/project_model.dart';

// class ProjectCardNew extends StatelessWidget {
//   final ProjectModel project;

//   const ProjectCardNew({super.key, required this.project});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 300,
//       decoration: BoxDecoration(
//         color: AppColors.white,
//         borderRadius: BorderRadius.circular(22),
//         border: Border.all(
//           color: project.badge.isNotEmpty
//               ? AppColors.primary
//               : AppColors.borderColor.withValues(alpha:0.2),
//           width: 2,
//         ),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Image Section with Overlay
//           Stack(
//             children: [
//               // Project Image
//               ClipRRect(
//                 borderRadius: const BorderRadius.only(
//                   topLeft: Radius.circular(20),
//                   topRight: Radius.circular(20),
//                 ),
//                 child: CachedNetworkImage(
//                   imageUrl: project.imageUrl,
//                   height: 160,
//                   width: double.infinity,
//                   fit: BoxFit.cover,
//                   placeholder: (context, url) => Shimmer.fromColors(
//                     baseColor: AppColors.shimmerBase,
//                     highlightColor: AppColors.shimmerHighlight,
//                     child: Container(color: AppColors.white),
//                   ),
//                   errorWidget: (context, url, error) => Container(
//                     color: AppColors.lightGray,
//                     child: const Icon(Icons.error, color: AppColors.grey),
//                   ),
//                 ),
//               ),

//               PositionedDirectional(
//                 top: 12,
//                 start: 12,
//                 child: Container(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 10,
//                     vertical: 6,
//                   ),
//                   decoration: BoxDecoration(
//                     color: AppColors.primary,
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   child: Row(
//                     children: [
//                       Icon(
//                         Icons.apartment,
//                         color: AppColors.white,
//                         size: 14,
//                       ),
//                       const SizedBox(width: 4),
//                       Text(
//                         "مشروع ",
//                         style: getBoldStyle(
//                           fontSize: FontSize.size11,
//                           fontFamily: FontConstant.cairo,
//                           color: AppColors.white,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//               // Badge
//               if (project.badge.isNotEmpty)
//                 PositionedDirectional(
//                   bottom: 12,
//                   start: 12,
//                   child: Container(
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 10,
//                       vertical: 6,
//                     ),
//                     decoration: BoxDecoration(
//                       color: const Color.fromARGB(237, 9, 213, 87),
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     child: Text(
//                       project.badge,
//                       style: getBoldStyle(
//                         fontSize: FontSize.size11,
//                         fontFamily: FontConstant.cairo,
//                         color: AppColors.white,
//                       ),
//                     ),
//                   ),
//                 ),

//               // Favorite Button
//               PositionedDirectional(
//                 bottom: 12,
//                 end: 12,
//                 child: Container(
//                   padding: const EdgeInsets.all(8),
//                   decoration: BoxDecoration(
//                     color: AppColors.white,
//                     shape: BoxShape.circle,
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black.withValues(alpha:0.15),
//                         blurRadius: 8,
//                         offset: const Offset(0, 2),
//                       ),
//                     ],
//                   ),
//                   child: const Icon(
//                     Icons.favorite_border,
//                     color: AppColors.errorRed,
//                     size: 18,
//                   ),
//                 ),
//               ),
//             ],
//           ),

//           // Content Section
//           Padding(
//             padding: const EdgeInsets.all(10),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 // Project Name
//                 Text(
//                   project.name,
//                   maxLines: 1,
//                   overflow: TextOverflow.ellipsis,
//                   style: getSemiBoldStyle(
//                     fontSize: FontSize.size14,
//                     fontFamily: FontConstant.cairo,
//                     color: AppColors.textPrimary,
//                   ),
//                 ),

//                 const SizedBox(height: 5),

//                 // Location
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.end,
//                   children: [
//                     Expanded(
//                       child: Text(
//                         project.location,
//                         maxLines: 1,
//                         overflow: TextOverflow.ellipsis,
//                         style: getRegularStyle(
//                           fontSize: FontSize.size11,
//                           fontFamily: FontConstant.cairo,
//                           color: AppColors.textLight70,
//                         ),
//                       ),
//                     ),
//                     const SizedBox(width: 4),
//                     const Icon(
//                       Icons.location_on,
//                       size: 12,
//                       color: AppColors.brightOrange,
//                     ),
//                   ],
//                 ),

//                 // Project Type

//                 // Divider
//                 Divider(
//                   height: 1,
//                   thickness: 1,
//                   color: AppColors.borderColor.withValues(alpha:0.2),
//                 ),

//                 const SizedBox(height: 8),

//                 // Developer Info & Price
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     // Price on Left (رقمي)
//                     Row(
//                       crossAxisAlignment: CrossAxisAlignment.baseline,
//                       textBaseline: TextBaseline.alphabetic,
//                       children: [
//                         const SizedBox(width: 3),
//                         Text(
//                           'ج.م',
//                           style: getRegularStyle(
//                             fontSize: FontSize.size11,
//                             fontFamily: FontConstant.cairo,
//                             color: AppColors.textLight70,
//                           ),
//                         ),
//                         const SizedBox(width: 3),
//                         Text(
//                           _formatPriceNumeric(project.startingPrice),
//                           style: getBoldStyle(
//                             fontSize: FontSize.size15,
//                             fontFamily: FontConstant.cairo,
//                             color: AppColors.primary,
//                           ),
//                         ),
//                         const SizedBox(width: 3),

//                         Text(
//                           'يبدأ من',
//                           style: getRegularStyle(
//                             fontSize: FontSize.size11,
//                             fontFamily: FontConstant.cairo,
//                             color: AppColors.textLight70,
//                           ),
//                         ),
//                       ],
//                     ),
//                     // Developer on Right
//                     Row(
//                       children: [
//                         Text(
//                           project.developerName,
//                           maxLines: 1,
//                           overflow: TextOverflow.ellipsis,
//                           style: getMediumStyle(
//                             fontSize: FontSize.size10,
//                             fontFamily: FontConstant.cairo,
//                             color: AppColors.textPrimary,
//                           ),
//                         ),
//                         const SizedBox(width: 5),
//                         Container(
//                           padding: const EdgeInsets.all(3),
//                           decoration: BoxDecoration(
//                             color: AppColors.scaffoldBackground,
//                             borderRadius: BorderRadius.circular(5),
//                           ),
//                           child: CachedNetworkImage(
//                             imageUrl: project.developerLogo,
//                             width: 20,
//                             height: 20,
//                             errorWidget: (context, url, error) => const Icon(
//                               Icons.business,
//                               size: 16,
//                               color: AppColors.primary,
//                             ),
//                           ),
//                         ),
//                       ],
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

//   String _formatPriceNumeric(double price) {
//     // Format with commas
//     String priceStr = price.toInt().toString();
//     String result = '';
//     int count = 0;

//     for (int i = priceStr.length - 1; i >= 0; i--) {
//       if (count == 3) {
//         result = ',$result';
//         count = 0;
//       }
//       result = priceStr[i] + result;
//       count++;
//     }

//     return result;
//   }
// }
