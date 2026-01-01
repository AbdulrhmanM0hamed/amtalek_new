// import 'package:flutter/material.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import '../../../../generated/app_localizations.dart';
// import '../../../../core/utils/constant/font_manger.dart';
// import '../../../../core/utils/constant/styles_manger.dart';
// import '../../../../core/utils/theme/app_colors.dart';
// import '../../data/models/property_details_model.dart';

// class PropertyOwnerCard extends StatelessWidget {
//   final PropertyOwner owner;

//   const PropertyOwnerCard({super.key, required this.owner});

//   @override
//   Widget build(BuildContext context) {
//     final l10n = AppLocalizations.of(context);
//     if (l10n == null) {
//       return const Center(child: CircularProgressIndicator());
//     }

//     return Container(
//       margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
//       child: Stack(
//         children: [
//           // Background with gradient and premium effects
//           Container(
//             padding: const EdgeInsets.all(20),
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//                 colors: [
//                   Colors.white,
//                   AppColors.primary.withValues(alpha:0.02),
//                   Colors.white,
//                 ],
//               ),
//               borderRadius: BorderRadius.circular(24),
//               border: Border.all(
//                 color: AppColors.primary.withValues(alpha:0.2),
//                 width: 1.5,
//               ),
//               boxShadow: [
//                 BoxShadow(
//                   color: AppColors.primary.withValues(alpha:0.15),
//                   blurRadius: 20,
//                   offset: const Offset(0, 10),
//                   spreadRadius: 2,
//                 ),
//                 BoxShadow(
//                   color: Colors.black.withValues(alpha:0.05),
//                   blurRadius: 40,
//                   offset: const Offset(0, 20),
//                 ),
//               ],
//             ),
//             child: Column(
//               children: [
//                 Row(
//                   children: [
//                     // Premium Owner Image with glow effect
//                     Stack(
//                       children: [
//                         Container(
//                           width: 70,
//                           height: 70,
//                           decoration: BoxDecoration(
//                             shape: BoxShape.circle,
//                             gradient: LinearGradient(
//                               colors: [
//                                 AppColors.primary,
//                                 AppColors.primary.withValues(alpha:0.7),
//                               ],
//                             ),
//                             boxShadow: [
//                               BoxShadow(
//                                 color: AppColors.primary.withValues(alpha:0.4),
//                                 blurRadius: 15,
//                                 spreadRadius: 2,
//                               ),
//                             ],
//                           ),
//                           child: Container(
//                             margin: const EdgeInsets.all(3),
//                             decoration: BoxDecoration(
//                               shape: BoxShape.circle,
//                               color: Colors.white,
//                             ),
//                             child: ClipOval(
//                               child: Image.network(
//                                 owner.image,
//                                 fit: BoxFit.cover,
//                                 errorBuilder: (context, error, stackTrace) {
//                                   return Container(
//                                     decoration: BoxDecoration(
//                                       gradient: LinearGradient(
//                                         colors: [
//                                           AppColors.primary.withValues(alpha:0.1),
//                                           AppColors.primary.withValues(alpha:0.05),
//                                         ],
//                                       ),
//                                     ),
//                                     child: Icon(
//                                       Icons.person,
//                                       size: 35,
//                                       color: AppColors.primary,
//                                     ),
//                                   );
//                                 },
//                               ),
//                             ),
//                           ),
//                         ),
//                         // Premium badge
//                         Positioned(
//                           top: -2,
//                           right: -2,
//                           child: Container(
//                             padding: const EdgeInsets.all(4),
//                             decoration: BoxDecoration(
//                               color: Colors.amber,
//                               shape: BoxShape.circle,
//                               boxShadow: [
//                                 BoxShadow(
//                                   color: Colors.amber.withValues(alpha:0.5),
//                                   blurRadius: 8,
//                                   spreadRadius: 1,
//                                 ),
//                               ],
//                             ),
//                             child: Icon(
//                               Icons.star,
//                               color: Colors.white,
//                               size: 12,
//                             ),
//                           ),
//                         ),
//                         const SizedBox(width: 20),
//                         // Owner Info
//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Row(
//                                 children: [
//                                   Expanded(
//                                     child: Text(
//                                       owner.name,
//                                       style: getBoldStyle(
//                                         fontFamily: FontConstant.cairo,
//                                         fontSize: FontSize.size18,
//                                         color: AppColors.textPrimary,
//                                       ),
//                                     ),
//                                   ),
//                                   Container(
//                                     padding: const EdgeInsets.symmetric(
//                                       horizontal: 8,
//                                       vertical: 2,
//                                     ),
//                                     decoration: BoxDecoration(
//                                       gradient: LinearGradient(
//                                         colors: [
//                                           Colors.green,
//                                           Colors.green.shade400,
//                                         ],
//                                       ),
//                                       borderRadius: BorderRadius.circular(12),
//                                     ),
//                                     child: Text(
//                                       'موثق',
//                                       style: getBoldStyle(
//                                         fontFamily: FontConstant.cairo,
//                                         fontSize: FontSize.size10,
//                                         color: Colors.white,
//                                       ),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                               const SizedBox(height: 4),
//                               const SizedBox(height: 2),
//                               Row(
//                                 children: [
//                                   Icon(
//                                     Icons.business_center,
//                                     size: 14,
//                                     color: AppColors.primary,
//                                   ),
//                                   const SizedBox(width: 4),
//                                   Text(
//                                     owner.role,
//                                     style: getMediumStyle(
//                                       fontFamily: FontConstant.cairo,
//                                       fontSize: FontSize.size14,
//                                       color: AppColors.primary,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ],
//                           ),
//                         ),
//                         // Premium View Profile Button
//                         InkWell(
//                           onTap: () {
//                             // Navigate to profile
//                           },
//                           child: Container(
//                             padding: const EdgeInsets.symmetric(
//                               horizontal: 12,
//                               vertical: 8,
//                             ),
//                             decoration: BoxDecoration(
//                               gradient: LinearGradient(
//                                 colors: [
//                                   AppColors.primary,
//                                   AppColors.primary.withValues(alpha:0.8),
//                                 ],
//                               ),
//                               borderRadius: BorderRadius.circular(20),
//                               boxShadow: [
//                                 BoxShadow(
//                                   color: AppColors.primary.withValues(alpha:0.3),
//                                   blurRadius: 8,
//                                   offset: const Offset(0, 4),
//                                 ),
//                               ],
//                             ),
//                             child: Row(
//                               mainAxisSize: MainAxisSize.min,
//                               children: [
//                                 Text(
//                                   l10n.viewProfile,
//                                   style: getBoldStyle(
//                                     fontFamily: FontConstant.cairo,
//                                     fontSize: FontSize.size12,
//                                     color: Colors.white,
//                                   ),
//                                 ),
//                                 const SizedBox(width: 6),
//                                 Icon(
//                                   Icons.arrow_forward,
//                                   color: Colors.white,
//                                   size: 16,
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 20),
//                     Container(
//                       height: 1,
//                       decoration: BoxDecoration(
//                         gradient: LinearGradient(
//                           colors: [
//                             Colors.transparent,
//                             AppColors.primary.withValues(alpha:0.3),
//                             Colors.transparent,
//                           ],
//                         ),
//                       ),
//                     ),
//                     const SizedBox(height: 16),
//                     // Contact Info
//                     Row(
//                       children: [
//                         Expanded(
//                           child: _buildContactItem(
//                             icon: FontAwesomeIcons.phone,
//                             label: 'اتصال',
//                             color: Color.fromARGB(255, 203, 187, 12),
//                           ),
//                         ),
//                         const SizedBox(width: 12),
//                         Expanded(
//                           child: _buildContactItem(
//                             icon: Icons.email,
//                             label: 'بريد',
//                             color: Colors.blue,
//                           ),
//                         ),
//                         const SizedBox(width: 12),
//                         Expanded(
//                           child: _buildContactItem(
//                             icon: FontAwesomeIcons.whatsapp,
//                             label: 'واتساب',
//                             color: const Color(0xFF25D366),
//                           ),
//                         ),
//                       ],
//                     ),
//                     // Premium corner decoration
//                     Positioned(
//                       top: 0,
//                       left: 0,
//                       child: Container(
//                         width: 40,
//                         height: 40,
//                         decoration: BoxDecoration(
//                           gradient: LinearGradient(
//                             colors: [Colors.amber, Colors.amber.shade600],
//                           ),
//                           borderRadius: const BorderRadius.only(
//                             topLeft: Radius.circular(24),
//                             bottomRight: Radius.circular(24),
//                           ),
//                         ),
//                         child: Icon(
//                           Icons.diamond,
//                           color: Colors.white,
//                           size: 16,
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

//   Widget _buildContactItem({
//     required IconData icon,
//     required String label,
//     required Color color,
//   }) {
//     return InkWell(
//       onTap: () {
//         // Handle contact action
//       },
//       child: Container(
//         padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//             colors: [color.withValues(alpha:0.15), color.withValues(alpha:0.05)],
//           ),
//           borderRadius: BorderRadius.circular(16),
//           border: Border.all(color: color.withValues(alpha:0.3), width: 1),
//           boxShadow: [
//             BoxShadow(
//               color: color.withValues(alpha:0.2),
//               blurRadius: 8,
//               offset: const Offset(0, 4),
//             ),
//           ],
//         ),
//         child: Column(
//           children: [
//             Container(
//               padding: const EdgeInsets.all(8),
//               decoration: BoxDecoration(
//                 color: color.withValues(alpha:0.2),
//                 shape: BoxShape.circle,
//               ),
//               child: Icon(icon, color: color, size: 20),
//             ),
//             const SizedBox(height: 6),
//             Text(
//               label,
//               style: getBoldStyle(
//                 fontFamily: FontConstant.cairo,
//                 fontSize: FontSize.size12,
//                 color: color,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
