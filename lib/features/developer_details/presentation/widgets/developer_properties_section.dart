// import 'package:flutter/material.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import '../../../../core/utils/theme/app_colors.dart';
// import '../../../../core/utils/constant/styles_manger.dart';
// import '../../../../core/utils/constant/font_manger.dart';
// import '../../../../core/utils/widgets/empty_state_widget.dart';
// import '../../../../core/models/property_card_model.dart';
// import '../../../agents/data/models/developer.dart';
// import '../../../home/presentation/widgets/property_card_new.dart';
// import '../../../home/data/models/property_model.dart';

// class DeveloperPropertiesSection extends StatelessWidget {
//   final Developer developer;

//   const DeveloperPropertiesSection({super.key, required this.developer});

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(16),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Row(
//                 children: [
//                   Container(
//                     padding: const EdgeInsets.all(10),
//                     decoration: BoxDecoration(
//                       gradient: const LinearGradient(
//                         colors: [AppColors.primary, AppColors.primarySecondary],
//                       ),
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: const FaIcon(
//                       FontAwesomeIcons.houseChimney,
//                       color: Colors.white,
//                       size: 20,
//                     ),
//                   ),
//                   const SizedBox(width: 12),
//                   Text(
//                     'العقارات المتاحة',
//                     style: getBoldStyle(
//                       fontFamily: FontConstant.cairo,
//                       fontSize: FontSize.size18,
//                       color: AppColors.charcoalGray,
//                     ),
//                   ),
//                 ],
//               ),
//               TextButton(
//                 onPressed: () {},
//                 child: Text(
//                   'عرض الكل',
//                   style: getBoldStyle(
//                     fontFamily: FontConstant.cairo,
//                     fontSize: FontSize.size14,
//                     color: AppColors.primary,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 16),
//           // TODO: استبدال بـ API عند التوفر
//           developer.propertiesCount > 0
//               ? SizedBox(
//                   height: 480,
//                   child: ListView.builder(
//                     scrollDirection: Axis.horizontal,
//                     itemCount: developer.propertiesCount > 8 ? 8 : developer.propertiesCount,
//                     itemBuilder: (context, index) {
//                       return Container(
//                         width: 320,
//                         margin: const EdgeInsets.only(left: 12),
//                         child: PropertyCardNew(
//                           property: PropertyCardModel.fromPropertyModel(
//                             _getDummyProperty(index),
//                           ),
//                         ),
//                       );
//                     },
//                   ),
//                 )
//               : EmptyStateWidget(
//                   icon: FontAwesomeIcons.houseChimney,
//                   title: 'لا توجد عقارات',
//                   message: 'لا توجد عقارات متاحة حالياً من هذا المطور',
//                   height: 300,
//                 ),
//         ],
//       ),
//     );
//   }

//   PropertyModel _getDummyProperty(int index) {
//     return PropertyModel(
//       id: '$index',
//       name: 'وحدة سكنية في ${developer.name}',
//       address: 'مشروع ${developer.name}، المرحلة ${index + 1}',
//       location: developer.location,
//       price: (index + 1) * 750000.0,
//       propertyType: index % 2 == 0 ? 'apartment' : 'villa',
//       listingType: 'بيع',
//       bedrooms: 3 + (index % 3),
//       bathrooms: 2 + (index % 2),
//       area: (180 + index * 15).toDouble(),
//       imageUrl: 'https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?w=800',
//       agencyLogo: developer.image,
//       agencyName: developer.name,
//       isFeatured: index % 3 == 0,
//     );
//   }
// }
