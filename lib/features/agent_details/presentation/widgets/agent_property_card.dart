// import 'package:flutter/material.dart';
// import '../../../../core/utils/theme/app_colors.dart';
// import '../../../../core/utils/constant/styles_manger.dart';
// import '../../../../core/utils/constant/font_manger.dart';
// import '../../../../core/utils/widgets/custom_image_view.dart';
// import '../../data/model/company_property_response.dart';
// import '../../../../generated/app_localizations.dart';

// class CompanyPropertyCard extends StatelessWidget {
//   final CompanyProperty property;

//   const CompanyPropertyCard({super.key, required this.property});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 300,
//       margin: const EdgeInsets.only(left: 12),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withValues(alpha: 0.08),
//             blurRadius: 12,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Image
//           Stack(
//             children: [
//               ClipRRect(
//                 borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
//                 child: CustomImageView(
//                   imagePath: property.primaryImage,
//                   width: double.infinity,
//                   height: 180,
//                   fit: BoxFit.cover,
//                 ),
//               ),
//               if (property.priority == 'featured')
//                 Positioned(
//                   top: 12,
//                   right: 12,
//                   child: Container(
//                     padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
//                     decoration: BoxDecoration(
//                       gradient: const LinearGradient(
//                         colors: [Color(0xFFFFD700), Color(0xFFFFA500)],
//                       ),
//                       borderRadius: BorderRadius.circular(20),
//                     ),
//                     child: Row(
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         const Icon(Icons.star, size: 12, color: Colors.white),
//                         const SizedBox(width: 4),
//                         Text(
//                           AppLocalizations.of(context)!.featured_label,
//                           style: getBoldStyle(
//                             fontFamily: FontConstant.cairo,
//                             fontSize: FontSize.size11,
//                             color: Colors.white,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//             ],
//           ),
          
//           // Content
//           Padding(
//             padding: const EdgeInsets.all(12),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Title
//                 Text(
//                   property.title,
//                   style: getBoldStyle(
//                     fontFamily: FontConstant.cairo,
//                     fontSize: FontSize.size14,
//                     color: AppColors.charcoalGray,
//                   ),
//                   maxLines: 2,
//                   overflow: TextOverflow.ellipsis,
//                 ),
                
//                 const SizedBox(height: 8),
                
//                 // Location
//                 Row(
//                   children: [
//                     const Icon(Icons.location_on, size: 14, color: AppColors.primary),
//                     const SizedBox(width: 4),
//                     Expanded(
//                       child: Text(
//                         '${property.region}, ${property.city}',
//                         style: getRegularStyle(
//                           fontFamily: FontConstant.cairo,
//                           fontSize: FontSize.size12,
//                           color: Colors.grey[600]!,
//                         ),
//                         maxLines: 1,
//                         overflow: TextOverflow.ellipsis,
//                       ),
//                     ),
//                   ],
//                 ),
                
//                 const SizedBox(height: 12),
                
//                 // Price
//                 Text(
//                   _getPrice(context),
//                   style: getBoldStyle(
//                     fontFamily: FontConstant.cairo,
//                     fontSize: FontSize.size16,
//                     color: AppColors.primary,
//                   ),
//                 ),
                
//                 const SizedBox(height: 8),
                
//                 // Property Type
//                 Container(
//                   padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                   decoration: BoxDecoration(
//                     color: AppColors.primary.withValues(alpha: 0.1),
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   child: Text(
//                     property.propertyType,
//                     style: getRegularStyle(
//                       fontFamily: FontConstant.cairo,
//                       fontSize: FontSize.size11,
//                       color: AppColors.primary,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   String _getPrice(BuildContext context) {
//     if (property.forWhat == 'for_sale' && property.salePrice != null) {
//       return '${property.salePrice!.toStringAsFixed(0)} ${property.currency}';
//     } else if (property.forWhat == 'for_rent' && property.rentPrice != null) {
//       return '${property.rentPrice!.toStringAsFixed(0)} ${property.currency} / ${AppLocalizations.of(context)!.monthly}';
//     }
//     return AppLocalizations.of(context)!.price_not_specified;
//   }
// }
