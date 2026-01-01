// import 'package:flutter/material.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import '../../../../core/utils/constant/font_manger.dart';
// import '../../../../core/utils/constant/styles_manger.dart';
// import '../../../../core/utils/theme/app_colors.dart';

// class FixedContactBar extends StatelessWidget {
//   final String phone;
//   final String email;
//   final String whatsapp;

//   const FixedContactBar({
//     super.key,
//     required this.phone,
//     required this.email,
//     required this.whatsapp,
//   });

//   void _handleContact(BuildContext context, String type) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text('سيتم فتح $type قريباً')),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.all(24),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withValues(alpha:0.15),
//             blurRadius: 25,
//             offset: const Offset(0, -8),
//             spreadRadius: 0,
//           ),
//         ],
//       ),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           // Header with gradient background
//           Container(
//             width: double.infinity,
//             padding: const EdgeInsets.symmetric(vertical: 12),
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [
//                   AppColors.primary.withValues(alpha:0.1),
//                   AppColors.primary.withValues(alpha:0.05),
//                 ],
//                 begin: Alignment.centerLeft,
//                 end: Alignment.centerRight,
//               ),
//               borderRadius: const BorderRadius.only(
//                 topLeft: Radius.circular(20),
//                 topRight: Radius.circular(20),
//               ),
//             ),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Container(
//                   padding: const EdgeInsets.all(6),
//                   decoration: BoxDecoration(
//                     color: AppColors.primary.withValues(alpha:0.15),
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   child: Icon(
//                     Icons.support_agent,
//                     color: AppColors.primary,
//                     size: 18,
//                   ),
//                 ),
//                 const SizedBox(width: 8),
//                 Text(
//                   'تواصل مع الوكالة',
//                   style: getBoldStyle(
//                     fontFamily: FontConstant.cairo,
//                     fontSize: FontSize.size14,
//                     color: AppColors.primary,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           // Contact Buttons
//           Padding(
//             padding: const EdgeInsets.all(12),
//             child: Row(
//               children: [
//                 // Call Button
//                 Expanded(
//                   child: _buildContactButton(
//                     icon: FontAwesomeIcons.phone,
//                     label: 'اتصال',
//                     color: const Color.fromARGB(255, 203, 187, 12),
//                     onTap: () => _handleContact(context, 'الاتصال'),
//                   ),
//                 ),
//                 const SizedBox(width: 8),
//                 // Email Button
//                 Expanded(
//                   child: _buildContactButton(
//                     icon: FontAwesomeIcons.envelope,
//                     label: 'بريد',
//                     color: const Color(0xFF007AFF),
//                     onTap: () => _handleContact(context, 'البريد الإلكتروني'),
//                   ),
//                 ),
//                 const SizedBox(width: 8),
//                 // WhatsApp Button
//                 Expanded(
//                   child: _buildContactButton(
//                     icon: FontAwesomeIcons.whatsapp,
//                     label: 'واتساب',
//                     color: const Color(0xFF25D366),
//                     onTap: () => _handleContact(context, 'واتساب'),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildContactButton({
//     required IconData icon,
//     required String label,
//     required Color color,
//     required VoidCallback onTap,
//   }) {
//     return InkWell(
//       onTap: onTap,
//       borderRadius: BorderRadius.circular(12),
//       child: Container(
//         padding: const EdgeInsets.symmetric(vertical: 10),
//         decoration: BoxDecoration(
//           color: color.withValues(alpha:0.08),
//           borderRadius: BorderRadius.circular(12),
//           border: Border.all(
//             color: color.withValues(alpha:0.2),
//             width: 1,
//           ),
//         ),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             FaIcon(
//               icon, 
//               color: color, 
//               size: 18,
//             ),
//             const SizedBox(height: 4),
//             Text(
//               label,
//               style: getMediumStyle(
//                 fontFamily: FontConstant.cairo,
//                 fontSize: FontSize.size11,
//                 color: color,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
