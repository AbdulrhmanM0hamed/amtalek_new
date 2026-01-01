// import 'package:flutter/material.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import '../../../../core/utils/theme/app_colors.dart';
// import '../../../../core/utils/constant/styles_manger.dart';
// import '../../../../core/utils/constant/font_manger.dart';
// import '../../../../core/utils/widgets/custom_image_view.dart';
// import '../../../../core/utils/widgets/empty_state_widget.dart';
// import '../../../agents/data/models/developer.dart';

// class DeveloperProjectsSection extends StatelessWidget {
//   final Developer developer;

//   const DeveloperProjectsSection({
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
//                     begin: Alignment.topLeft,
//                     end: Alignment.bottomRight,
//                   ),
//                   borderRadius: BorderRadius.circular(16),
//                   boxShadow: [
//                     BoxShadow(
//                       color: AppColors.primary.withValues(alpha: 0.3),
//                       blurRadius: 10,
//                       offset: const Offset(0, 2),
//                     ),
//                   ],
//                 ),
//                 child: const FaIcon(
//                   FontAwesomeIcons.building,
//                   color: Colors.white,
//                   size: 20,
//                 ),
//               ),
//               const SizedBox(width: 12),
//               Expanded(
//                 child: Text(
//                   'مشاريعنا',
//                   style: getBoldStyle(
//                     fontFamily: FontConstant.cairo,
//                     fontSize: FontSize.size18,
//                     color: AppColors.charcoalGray,
//                   ),
//                 ),
//               ),
//               Text(
//                 'عرض الكل',
//                 style: getMediumStyle(
//                   fontFamily: FontConstant.cairo,
//                   fontSize: FontSize.size14,
//                   color: AppColors.primary,
//                 ),
//               ),
//               const SizedBox(width: 4),
//               const Icon(
//                 Icons.arrow_forward,
//                 color: AppColors.primary,
//                 size: 18,
//               ),
//             ],
//           ),
          
//           const SizedBox(height: 16),
          
//           // Projects Grid
//           // TODO: استبدال بـ API عند التوفر
//           developer.projectsCount > 0
//               ? GridView.builder(
//                   padding: EdgeInsets.zero,
//                   shrinkWrap: true,
//                   physics: const NeverScrollableScrollPhysics(),
//                   gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                     crossAxisCount: 2,
//                     childAspectRatio: 0.99,
//                     crossAxisSpacing: 12,
//                     mainAxisSpacing: 12,
//                   ),
//                   itemCount: developer.projectsCount > 4 ? 4 : developer.projectsCount,
//                   itemBuilder: (context, index) {
//                     return _buildProjectCard(index);
//                   },
//                 )
//               : EmptyStateWidget(
//                   icon: FontAwesomeIcons.building,
//                   title: 'لا توجد مشاريع',
//                   message: 'لا توجد مشاريع متاحة حالياً',
//                   height: 300,
//                 ),
//         ],
//       ),
//     );
//   }

//   Widget _buildProjectCard(int index) {
//     final projects = [
//       {
//         'name': 'كمبوند النخيل',
//         'location': 'التجمع الخامس',
//         'units': '500',
//         'image': 'https://picsum.photos/200/150?random=$index',
//       },
//       {
//         'name': 'برج السماء',
//         'location': 'العاصمة الإدارية',
//         'units': '350',
//         'image': 'https://picsum.photos/200/150?random=${index + 10}',
//       },
//       {
//         'name': 'مول المدينة',
//         'location': 'الشيخ زايد',
//         'units': '200',
//         'image': 'https://picsum.photos/200/150?random=${index + 20}',
//       },
//       {
//         'name': 'فيلات الربوة',
//         'location': 'القاهرة الجديدة',
//         'units': '150',
//         'image': 'https://picsum.photos/200/150?random=${index + 30}',
//       },
//     ];

//     final project = projects[index];

//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withValues(alpha: 0.08),
//             blurRadius: 10,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Image
//           ClipRRect(
//             borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
//             child: Stack(
//               children: [
//                 CustomImageView(
//                   imagePath: project['image']!,
//                   height: 100,
//                   width: double.infinity,
//                   fit: BoxFit.cover,
//                 ),
//                 Positioned(
//                   top: 8,
//                   right: 8,
//                   child: Container(
//                     padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                     decoration: BoxDecoration(
//                       color: Colors.black.withValues(alpha: 0.6),
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: Row(
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         const Icon(
//                           Icons.home,
//                           color: Colors.white,
//                           size: 12,
//                         ),
//                         const SizedBox(width: 4),
//                         Text(
//                           '${project['units']} وحدة',
//                           style: getBoldStyle(
//                             fontFamily: FontConstant.cairo,
//                             fontSize: FontSize.size10,
//                             color: Colors.white,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
          
//           // Info
//           Padding(
//             padding: const EdgeInsets.all(12),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   project['name']!,
//                   style: getBoldStyle(
//                     fontFamily: FontConstant.cairo,
//                     fontSize: FontSize.size14,
//                     color: AppColors.charcoalGray,
//                   ),
//                   maxLines: 1,
//                   overflow: TextOverflow.ellipsis,
//                 ),
//                 const SizedBox(height: 4),
//                 Row(
//                   children: [
//                     const Icon(
//                       Icons.location_on,
//                       color: AppColors.primary,
//                       size: 14,
//                     ),
//                     const SizedBox(width: 4),
//                     Expanded(
//                       child: Text(
//                         project['location']!,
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
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
