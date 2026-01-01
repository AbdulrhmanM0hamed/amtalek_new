// import 'package:flutter/material.dart';
// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:shimmer/shimmer.dart';
// import '../../../../core/utils/theme/app_colors.dart';
// import '../../../../core/utils/constant/styles_manger.dart';
// import '../../../../core/utils/constant/font_manger.dart';
// import '../../data/models/property_model.dart';

// class PropertyCardModern extends StatelessWidget {
//   final PropertyModel property;

//   const PropertyCardModern({
//     super.key,
//     required this.property,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 280,
//       margin: const EdgeInsets.only(right: 12),
//       decoration: BoxDecoration(
//         color: AppColors.white,
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(
//           color: AppColors.border.withValues(alpha:0.2),
//           width: 1,
//         ),
//         boxShadow: [
//           BoxShadow(
//             color: AppColors.charcoalGray.withValues(alpha:0.08),
//             blurRadius: 16,
//             offset: const Offset(0, 4),
//             spreadRadius: 0,
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           // Image Section
//           Stack(
//             children: [
//               // Property Image
//               ClipRRect(
//                 borderRadius: const BorderRadius.only(
//                   topLeft: Radius.circular(16),
//                   topRight: Radius.circular(16),
//                 ),
//                 child: CachedNetworkImage(
//                   imageUrl: property.imageUrl,
//                   height: 180,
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

//               // Top Badges
//               Positioned(
//                 top: 10,
//                 left: 10,
//                 right: 10,
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     // Listing Type Badge
//                     Container(
//                       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
//                       decoration: BoxDecoration(
//                         color: property.listingType == 'بيع'
//                             ? const Color(0xFF10B981)
//                             : AppColors.primary,
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                       child: Text(
//                         property.listingType,
//                         style: getBoldStyle(
//                           fontSize: FontSize.size11,
//                           fontFamily: FontConstant.cairo,
//                           color: AppColors.white,
//                         ),
//                       ),
//                     ),
                    
//                     // Featured Badge
//                     if (property.isFeatured)
//                       Container(
//                         padding: const EdgeInsets.all(6),
//                         decoration: BoxDecoration(
//                           color: const Color(0xFFFFD700),
//                           shape: BoxShape.circle,
//                         ),
//                         child: const Icon(
//                           Icons.star,
//                           color: AppColors.white,
//                           size: 14,
//                         ),
//                       ),
//                   ],
//                 ),
//               ),

//               // Favorite Button
//               Positioned(
//                 bottom: 10,
//                 right: 10,
//                 child: Container(
//                   padding: const EdgeInsets.all(8),
//                   decoration: BoxDecoration(
//                     color: AppColors.white,
//                     shape: BoxShape.circle,
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black.withValues(alpha:0.1),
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
//             padding: const EdgeInsets.all(12),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Price
//                 Row(
//                   children: [
//                     Text(
//                       property.listingType == 'إيجار'
//                           ? '${_formatPrice(property.price)} جنيه'
//                           : '${_formatPrice(property.price)} مليون',
//                       style: getBoldStyle(
//                         fontSize: FontSize.size18,
//                         fontFamily: FontConstant.cairo,
//                         color: AppColors.primary,
//                       ),
//                     ),
//                     if (property.listingType == 'إيجار')
//                       Text(
//                         '/شهر',
//                         style: getRegularStyle(
//                           fontSize: FontSize.size12,
//                           fontFamily: FontConstant.cairo,
//                           color: AppColors.textLight70,
//                         ),
//                       ),
//                   ],
//                 ),
                
//                 const SizedBox(height: 8),
                
//                 // Property Title
//                 Text(
//                   property.name,
//                   maxLines: 1,
//                   overflow: TextOverflow.ellipsis,
//                   style: getSemiBoldStyle(
//                     fontSize: FontSize.size15,
//                     fontFamily: FontConstant.cairo,
//                     color: AppColors.textPrimary,
//                   ),
//                 ),
                
//                 const SizedBox(height: 6),
                
//                 // Location
//                 Row(
//                   children: [
//                     const Icon(
//                       Icons.location_on_outlined,
//                       size: 14,
//                       color: AppColors.textLight70,
//                     ),
//                     const SizedBox(width: 4),
//                     Expanded(
//                       child: Text(
//                         property.address,
//                         maxLines: 1,
//                         overflow: TextOverflow.ellipsis,
//                         style: getRegularStyle(
//                           fontSize: FontSize.size12,
//                           fontFamily: FontConstant.cairo,
//                           color: AppColors.textLight70,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
                
//                 const SizedBox(height: 12),
                
//                 // Property Details
//                 Row(
//                   children: [
//                     _buildDetailChip(
//                       Icons.hotel_outlined,
//                       '${property.bedrooms}',
//                     ),
//                     const SizedBox(width: 8),
//                     _buildDetailChip(
//                       Icons.bathroom_outlined,
//                       '${property.bathrooms}',
//                     ),
//                     const SizedBox(width: 8),
//                     _buildDetailChip(
//                       Icons.straighten_outlined,
//                       '${property.area.toInt()}م²',
//                     ),
//                   ],
//                 ),
                
//                 const SizedBox(height: 12),
                
//                 // Divider
//                 const Divider(height: 1, thickness: 1),
                
//                 const SizedBox(height: 10),
                
//                 // Agency Info
//                 Row(
//                   children: [
//                     Container(
//                       padding: const EdgeInsets.all(4),
//                       decoration: BoxDecoration(
//                         color: AppColors.scaffoldBackground,
//                         borderRadius: BorderRadius.circular(6),
//                       ),
//                       child: CachedNetworkImage(
//                         imageUrl: property.agencyLogo,
//                         width: 20,
//                         height: 20,
//                         errorWidget: (context, url, error) => const Icon(
//                           Icons.business,
//                           size: 20,
//                           color: AppColors.primary,
//                         ),
//                       ),
//                     ),
//                     const SizedBox(width: 8),
//                     Expanded(
//                       child: Text(
//                         property.agencyName,
//                         maxLines: 1,
//                         overflow: TextOverflow.ellipsis,
//                         style: getMediumStyle(
//                           fontSize: FontSize.size12,
//                           fontFamily: FontConstant.cairo,
//                           color: AppColors.textPrimary,
//                         ),
//                       ),
//                     ),
//                     Container(
//                       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                       decoration: BoxDecoration(
//                         color: AppColors.primary.withValues(alpha:0.1),
//                         borderRadius: BorderRadius.circular(6),
//                       ),
//                       child: Text(
//                         'Agency',
//                         style: getSemiBoldStyle(
//                           fontSize: FontSize.size9,
//                           fontFamily: FontConstant.cairo,
//                           color: AppColors.primary,
//                         ),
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

//   Widget _buildDetailChip(IconData icon, String value) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
//       decoration: BoxDecoration(
//         color: AppColors.scaffoldBackground,
//         borderRadius: BorderRadius.circular(8),
//         border: Border.all(
//           color: AppColors.border.withValues(alpha:0.3),
//           width: 1,
//         ),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Icon(
//             icon,
//             size: 14,
//             color: AppColors.primary,
//           ),
//           const SizedBox(width: 4),
//           Text(
//             value,
//             style: getSemiBoldStyle(
//               fontSize: FontSize.size12,
//               fontFamily: FontConstant.cairo,
//               color: AppColors.textPrimary,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   String _formatPrice(double price) {
//     if (price >= 1000000) {
//       return '${(price / 1000000).toStringAsFixed(1)}';
//     } else if (price >= 1000) {
//       return '${(price / 1000).toStringAsFixed(0)}';
//     }
//     return price.toStringAsFixed(0);
//   }
// }
