// import 'package:flutter/material.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import '../../../../core/utils/theme/app_colors.dart';
// import '../../../../core/utils/constant/styles_manger.dart';
// import '../../../../core/utils/constant/font_manger.dart';
// import '../../../agents/data/models/developer.dart';

// class DeveloperAboutSection extends StatelessWidget {
//   final Developer developer;

//   const DeveloperAboutSection({
//     super.key,
//     required this.developer,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(16),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Header
//           Row(
//             children: [
//               Container(
//                 padding: const EdgeInsets.all(10),
//                 decoration: BoxDecoration(
//                   gradient: const LinearGradient(
//                     colors: [AppColors.primary, AppColors.primarySecondary],
//                   ),
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: const FaIcon(
//                   FontAwesomeIcons.circleInfo,
//                   color: Colors.white,
//                   size: 20,
//                 ),
//               ),
//               const SizedBox(width: 12),
//               Text(
//                 'نبذة عن الشركة',
//                 style: getBoldStyle(
//                   fontFamily: FontConstant.cairo,
//                   fontSize: FontSize.size18,
//                   color: AppColors.charcoalGray,
//                 ),
//               ),
//             ],
//           ),
          
//           const SizedBox(height: 16),
          
//           // Description
//           Text(
//             developer.description,
//             style: getRegularStyle(
//               fontFamily: FontConstant.cairo,
//               fontSize: FontSize.size14,
//               color: AppColors.charcoalGray,
//             ),
//           ),
          
//           const SizedBox(),
          
//           // Specializations
//           if (developer.specializations.isNotEmpty) ...[
//             Text(
//               'التخصصات',
//               style: getBoldStyle(
//                 fontFamily: FontConstant.cairo,
//                 fontSize: FontSize.size16,
//                 color: AppColors.charcoalGray,
//               ),
//             ),
//             const SizedBox(height: 12),
//             Wrap(
//               spacing: 8,
//               runSpacing: 8,
//               children: developer.specializations.map((spec) {
//                 return Container(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 12,
//                     vertical: 8,
//                   ),
//                   decoration: BoxDecoration(
//                     gradient: LinearGradient(
//                       colors: [
//                         AppColors.primary.withValues(alpha: 0.1),
//                         AppColors.primarySecondary.withValues(alpha: 0.05),
//                       ],
//                     ),
//                     borderRadius: BorderRadius.circular(20),
//                     border: Border.all(
//                       color: AppColors.primary.withValues(alpha: 0.2),
//                     ),
//                   ),
//                   child: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       const FaIcon(
//                         FontAwesomeIcons.check,
//                         size: 12,
//                         color: AppColors.primary,
//                       ),
//                       const SizedBox(width: 6),
//                       Text(
//                         spec,
//                         style: getMediumStyle(
//                           fontFamily: FontConstant.cairo,
//                           fontSize: FontSize.size12,
//                           color: AppColors.primary,
//                         ),
//                       ),
//                     ],
//                   ),
//                 );
//               }).toList(),
//             ),
//           ],
//         ],
//       ),
//     );
//   }
// }
