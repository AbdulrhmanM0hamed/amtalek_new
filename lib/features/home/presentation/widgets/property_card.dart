// import 'package:flutter/material.dart';
// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:shimmer/shimmer.dart';
// import '../../../../core/theme/app_theme.dart';
// import '../../../../core/constants/app_constants.dart';
// import '../../data/models/property_model.dart';

// class PropertyCard extends StatelessWidget {
//   final PropertyModel property;

//   const PropertyCard({
//     super.key,
//     required this.property,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 280,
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
//                   imageUrl: property.imageUrl,
//                   height: 180,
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
//               if (property.isFeatured)
//                 Positioned(
//                   top: 12,
//                   left: 12,
//                   child: Container(
//                     padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//                     decoration: BoxDecoration(
//                       gradient: const LinearGradient(
//                         colors: [
//                           AppThemeManager.yellowColor,
//                           Color(0xFFFFD700),
//                         ],
//                       ),
//                       borderRadius: BorderRadius.circular(20),
//                       boxShadow: [
//                         BoxShadow(
//                           color: AppThemeManager.yellowColor.withValues(alpha:0.4),
//                           blurRadius: 8,
//                           offset: const Offset(0, 2),
//                         ),
//                       ],
//                     ),
//                     child: const Row(
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         Icon(Icons.star, color: Colors.white, size: 14),
//                         SizedBox(width: 4),
//                         Text(
//                           'مميز',
//                           style: TextStyle(
//                             color: Colors.white,
//                             fontSize: 11,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               // Listing Type Badge
//               Positioned(
//                 top: 12,
//                 right: 12,
//                 child: Container(
//                   padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
//                   decoration: BoxDecoration(
//                     color: property.listingType == 'بيع'
//                         ? AppThemeManager.greenColor
//                         : AppThemeManager.primaryColor,
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   child: Text(
//                     property.listingType,
//                     style: const TextStyle(
//                       color: Colors.white,
//                       fontSize: 11,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                 ),
//               ),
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
//             padding: const EdgeInsets.all(12),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.end,
//               children: [
//                 // Price
//                 Text(
//                   property.listingType == 'إيجار'
//                       ? '${_formatPrice(property.price)} جنيه/شهر'
//                       : '${_formatPrice(property.price)} جنيه',
//                   style: const TextStyle(
//                     fontSize: 18,
//                     fontWeight: FontWeight.bold,
//                     color: AppThemeManager.primaryColor,
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 // Title
//                 Text(
//                   property.name,
//                   maxLines: 1,
//                   overflow: TextOverflow.ellipsis,
//                   textAlign: TextAlign.right,
//                   style: const TextStyle(
//                     fontSize: 14,
//                     fontWeight: FontWeight.w600,
//                     color: AppThemeManager.textPrimaryColor,
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 // Location
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.end,
//                   children: [
//                     Expanded(
//                       child: Text(
//                         property.address,
//                         maxLines: 1,
//                         overflow: TextOverflow.ellipsis,
//                         textAlign: TextAlign.right,
//                         style: const TextStyle(
//                           fontSize: 12,
//                           color: AppThemeManager.darkGreyColor,
//                         ),
//                       ),
//                     ),
//                     const SizedBox(width: 4),
//                     const Icon(
//                       Icons.location_on,
//                       size: 14,
//                       color: AppThemeManager.darkGreyColor,
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 12),
//                 // Property Details
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     _buildDetailItem(Icons.bed, '${property.bedrooms}'),
//                     _buildDetailItem(Icons.bathtub_outlined, '${property.bathrooms}'),
//                     _buildDetailItem(Icons.square_foot, '${property.area.toInt()}م²'),
//                   ],
//                 ),
//                 const SizedBox(height: 12),
//                 const Divider(height: 1),
//                 const SizedBox(height: 8),
//                 // Agency Info
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.end,
//                   children: [
//                     Expanded(
//                       child: Text(
//                         property.agencyName,
//                         maxLines: 1,
//                         overflow: TextOverflow.ellipsis,
//                         textAlign: TextAlign.right,
//                         style: const TextStyle(
//                           fontSize: 12,
//                           color: AppThemeManager.darkGreyColor,
//                         ),
//                       ),
//                     ),
//                     const SizedBox(width: 8),
//                     CachedNetworkImage(
//                       imageUrl: property.agencyLogo,
//                       width: 24,
//                       height: 24,
//                       errorWidget: (context, url, error) => const Icon(
//                         Icons.business,
//                         size: 24,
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

//   Widget _buildDetailItem(IconData icon, String value) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
//       decoration: BoxDecoration(
//         color: AppThemeManager.primaryColor.withValues(alpha:0.05),
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Icon(icon, size: 16, color: AppThemeManager.primaryColor),
//           const SizedBox(width: 4),
//           Text(
//             value,
//             style: const TextStyle(
//               fontSize: 12,
//               fontWeight: FontWeight.w600,
//               color: AppThemeManager.primaryColor,
//             ),
//           ),
//         ],
//       ),
//     );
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
