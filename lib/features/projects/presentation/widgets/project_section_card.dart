// import 'package:flutter/material.dart';
// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import '../../../../core/utils/theme/app_colors.dart';
// import '../../../../core/utils/constant/styles_manger.dart';
// import '../../../../core/utils/constant/font_manger.dart';
// import '../../../../generated/app_localizations.dart';
// import '../../data/models/projects_extra_sections_response.dart';

// class ProjectSectionCard extends StatelessWidget {
//   final ProjectItem project;
//   final VoidCallback? onTap;
//   final VoidCallback? onFavoriteTap;

//   const ProjectSectionCard({
//     super.key,
//     required this.project,
//     this.onTap,
//     this.onFavoriteTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final loc = AppLocalizations.of(context)!;

//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(20),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withValues(alpha:0.08),
//               blurRadius: 16,
//               offset: const Offset(0, 4),
//             ),
//           ],
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Image Section
//             Expanded(
//               flex: 3,
//               child: Stack(
//                 children: [
//                   // Image
//                   ClipRRect(
//                     borderRadius: const BorderRadius.only(
//                       topLeft: Radius.circular(20),
//                       topRight: Radius.circular(20),
//                     ),
//                     child: CachedNetworkImage(
//                       imageUrl: project.primaryImage,
//                       width: double.infinity,
//                       height: double.infinity,
//                       fit: BoxFit.cover,
//                       placeholder: (context, url) => Container(
//                         color: Colors.grey[200],
//                         child: const Center(
//                           child: CircularProgressIndicator(strokeWidth: 2),
//                         ),
//                       ),
//                       errorWidget: (context, url, error) => Container(
//                         color: Colors.grey[200],
//                         child: const Icon(Icons.image_not_supported, size: 40),
//                       ),
//                     ),
//                   ),
//                   // Gradient Overlay
//                   Container(
//                     decoration: BoxDecoration(
//                       borderRadius: const BorderRadius.only(
//                         topLeft: Radius.circular(20),
//                         topRight: Radius.circular(20),
//                       ),
//                       gradient: LinearGradient(
//                         begin: Alignment.topCenter,
//                         end: Alignment.bottomCenter,
//                         colors: [
//                           Colors.transparent,
//                           Colors.black.withValues(alpha:0.4),
//                         ],
//                       ),
//                     ),
//                   ),
//                   // Favorite Button
//                   Positioned(
//                     top: 10,
//                     left: 10,
//                     child: GestureDetector(
//                       onTap: onFavoriteTap,
//                       child: Container(
//                         padding: const EdgeInsets.all(8),
//                         decoration: BoxDecoration(
//                           color: Colors.white.withValues(alpha:0.9),
//                           shape: BoxShape.circle,
//                           boxShadow: [
//                             BoxShadow(
//                               color: Colors.black.withValues(alpha:0.1),
//                               blurRadius: 8,
//                             ),
//                           ],
//                         ),
//                         child: FaIcon(
//                           project.isFav
//                               ? FontAwesomeIcons.solidHeart
//                               : FontAwesomeIcons.heart,
//                           size: 14,
//                           color: project.isFav ? AppColors.red : Colors.grey,
//                         ),
//                       ),
//                     ),
//                   ),
//                   // Properties Count Badge
//                   if (project.propertiesCount > 0)
//                     Positioned(
//                       top: 10,
//                       right: 10,
//                       child: Container(
//                         padding: const EdgeInsets.symmetric(
//                           horizontal: 10,
//                           vertical: 5,
//                         ),
//                         decoration: BoxDecoration(
//                           gradient: const LinearGradient(
//                             colors: [AppColors.primary, AppColors.primarySecondary],
//                           ),
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                         child: Row(
//                           mainAxisSize: MainAxisSize.min,
//                           children: [
//                             const FaIcon(
//                               FontAwesomeIcons.building,
//                               size: 10,
//                               color: Colors.white,
//                             ),
//                             const SizedBox(width: 4),
//                             Text(
//                               '${project.propertiesCount}',
//                               style: getBoldStyle(
//                                 fontSize: FontSize.size10,
//                                 fontFamily: FontConstant.cairo,
//                                 color: Colors.white,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   // Developer Logo
//                   Positioned(
//                     bottom: 10,
//                     right: 10,
//                     child: Container(
//                       padding: const EdgeInsets.all(4),
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(8),
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.black.withValues(alpha:0.1),
//                             blurRadius: 8,
//                           ),
//                         ],
//                       ),
//                       child: CachedNetworkImage(
//                         imageUrl: project.companyData.logo,
//                         width: 28,
//                         height: 28,
//                         fit: BoxFit.contain,
//                         errorWidget: (context, url, error) => const Icon(
//                           Icons.business,
//                           size: 28,
//                           color: AppColors.primary,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             // Content Section
//             Expanded(
//               flex: 2,
//               child: Padding(
//                 padding: const EdgeInsets.all(12),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     // Project Name
//                     Text(
//                       project.name,
//                       maxLines: 2,
//                       overflow: TextOverflow.ellipsis,
//                       style: getBoldStyle(
//                         fontSize: FontSize.size13,
//                         fontFamily: FontConstant.cairo,
//                         color: AppColors.textPrimary,
//                       ),
//                     ),
//                     const SizedBox(height: 6),
//                     // Location
//                     Row(
//                       children: [
//                         const FaIcon(
//                           FontAwesomeIcons.locationDot,
//                           size: 10,
//                           color: AppColors.red,
//                         ),
//                         const SizedBox(width: 4),
//                         Expanded(
//                           child: Text(
//                             project.fullLocation,
//                             maxLines: 1,
//                             overflow: TextOverflow.ellipsis,
//                             style: getRegularStyle(
//                               fontSize: FontSize.size11,
//                               fontFamily: FontConstant.cairo,
//                               color: AppColors.textSecondary,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                     const Spacer(),
//                     // Price Row
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         // Developer Name
//                         Expanded(
//                           child: Text(
//                             project.companyData.companyName,
//                             maxLines: 1,
//                             overflow: TextOverflow.ellipsis,
//                             style: getMediumStyle(
//                               fontSize: FontSize.size10,
//                               fontFamily: FontConstant.cairo,
//                               color: AppColors.textSecondary,
//                             ),
//                           ),
//                         ),
//                         // Price
//                         Column(
//                           crossAxisAlignment: CrossAxisAlignment.end,
//                           children: [
//                             Text(
//                               loc.property_starts_from,
//                               style: getRegularStyle(
//                                 fontSize: FontSize.size9,
//                                 fontFamily: FontConstant.cairo,
//                                 color: AppColors.textSecondary,
//                               ),
//                             ),
//                             Text(
//                               '${_formatPrice(project.startingPrice)} ${loc.currency_egp}',
//                               style: getBoldStyle(
//                                 fontSize: FontSize.size12,
//                                 fontFamily: FontConstant.cairo,
//                                 color: AppColors.primary,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   String _formatPrice(double price) {
//     if (price <= 0) return '0';
//     String priceStr = price.toStringAsFixed(0);
//     String formattedPrice = '';
//     int counter = 0;

//     for (int i = priceStr.length - 1; i >= 0; i--) {
//       if (counter == 3) {
//         formattedPrice = ',$formattedPrice';
//         counter = 0;
//       }
//       formattedPrice = priceStr[i] + formattedPrice;
//       counter++;
//     }

//     return formattedPrice;
//   }
// }
