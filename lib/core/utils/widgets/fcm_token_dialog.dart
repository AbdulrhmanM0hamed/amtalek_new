// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import '../constant/font_manger.dart';
// import '../constant/styles_manger.dart';
// import '../theme/app_colors.dart';
// import 'custom_snackbar.dart';

// class FcmTokenDialog extends StatelessWidget {
//   final String fcmToken;

//   const FcmTokenDialog({
//     super.key,
//     required this.fcmToken,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Dialog(
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(16),
//       ),
//       child: Container(
//         padding: const EdgeInsets.all(24),
//         decoration: BoxDecoration(
//           color: Theme.of(context).cardColor,
//           borderRadius: BorderRadius.circular(16),
//         ),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Header
//             Row(
//               children: [
//                 Container(
//                   padding: const EdgeInsets.all(12),
//                   decoration: BoxDecoration(
//                     color: AppColors.primary.withValues(alpha: 0.1),
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Icon(
//                     Icons.notifications_active,
//                     color: AppColors.primary,
//                     size: 28,
//                   ),
//                 ),
//                 const SizedBox(width: 16),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         'FCM Token',
//                         style: getBoldStyle(
//                           fontSize: FontSize.size18,
//                           fontFamily: FontConstant.cairo,
//                           color: Theme.of(context).textTheme.displayLarge?.color,
//                         ),
//                       ),
//                       const SizedBox(height: 4),
//                       Text(
//                         'رمز الإشعارات',
//                         style: getRegularStyle(
//                           fontSize: FontSize.size12,
//                           fontFamily: FontConstant.cairo,
//                           color: Colors.grey[600],
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 IconButton(
//                   icon: Icon(
//                     Icons.close,
//                     color: Colors.grey[600],
//                   ),
//                   onPressed: () => Navigator.of(context).pop(),
//                 ),
//               ],
//             ),
            
//             const SizedBox(height: 24),
            
//             // Token Container
//             Container(
//               padding: const EdgeInsets.all(16),
//               decoration: BoxDecoration(
//                 color: Colors.grey[100],
//                 borderRadius: BorderRadius.circular(12),
//                 border: Border.all(
//                   color: Colors.grey[300]!,
//                   width: 1,
//                 ),
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     children: [
//                       Icon(
//                         Icons.vpn_key,
//                         size: 16,
//                         color: Colors.grey[600],
//                       ),
//                       const SizedBox(width: 8),
//                       Text(
//                         'Token:',
//                         style: getMediumStyle(
//                           fontSize: FontSize.size12,
//                           fontFamily: FontConstant.cairo,
//                           color: Colors.grey[700],
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 12),
//                   SelectableText(
//                     fcmToken,
//                     style: getRegularStyle(
//                       fontSize: FontSize.size11,
//                       fontFamily: FontConstant.cairo,
//                       color: Theme.of(context).textTheme.bodyLarge?.color,
//                     ),
//                     maxLines: 5,
//                   ),
//                 ],
//               ),
//             ),
            
//             const SizedBox(height: 24),
            
//             // Copy Button
//             SizedBox(
//               width: double.infinity,
//               child: ElevatedButton.icon(
//                 onPressed: () {
//                   Clipboard.setData(ClipboardData(text: fcmToken));
//                   CustomSnackbar.showSuccess(
//                     context: context,
//                     message: 'تم نسخ الـ Token بنجاح',
//                   );
//                   Navigator.of(context).pop();
//                 },
//                 icon: const Icon(Icons.copy, size: 20),
//                 label: Text(
//                   'نسخ الـ Token',
//                   style: getMediumStyle(
//                     fontSize: FontSize.size14,
//                     fontFamily: FontConstant.cairo,
//                     color: Colors.white,
//                   ),
//                 ),
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: AppColors.primary,
//                   foregroundColor: Colors.white,
//                   padding: const EdgeInsets.symmetric(vertical: 16),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   elevation: 0,
//                 ),
//               ),
//             ),
            
//             const SizedBox(height: 12),
            
//             // Info Text
//             Row(
//               children: [
//                 Icon(
//                   Icons.info_outline,
//                   size: 16,
//                   color: Colors.grey[600],
//                 ),
//                 const SizedBox(width: 8),
//                 Expanded(
//                   child: Text(
//                     'استخدم هذا الرمز لاختبار الإشعارات',
//                     style: getRegularStyle(
//                       fontSize: FontSize.size11,
//                       fontFamily: FontConstant.cairo,
//                       color: Colors.grey[600],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   /// Show FCM Token Dialog
//   static Future<void> show(BuildContext context, String fcmToken) {
//     return showDialog(
//       context: context,
//       barrierDismissible: true,
//       builder: (context) => FcmTokenDialog(fcmToken: fcmToken),
//     );
//   }
// }
