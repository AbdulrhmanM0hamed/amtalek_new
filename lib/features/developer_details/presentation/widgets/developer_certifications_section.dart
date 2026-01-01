// import 'package:flutter/material.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import '../../../../core/utils/theme/app_colors.dart';
// import '../../../../core/utils/constant/styles_manger.dart';
// import '../../../../core/utils/constant/font_manger.dart';
// import '../../../agents/data/models/developer.dart';

// class DeveloperCertificationsSection extends StatelessWidget {
//   final Developer developer;

//   const DeveloperCertificationsSection({super.key, required this.developer});

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(16),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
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
//                 child: const FaIcon(FontAwesomeIcons.certificate, color: Colors.white, size: 20),
//               ),
//               const SizedBox(width: 12),
//               Text(
//                 'الشهادات والاعتمادات',
//                 style: getBoldStyle(fontFamily: FontConstant.cairo, fontSize: FontSize.size18, color: AppColors.charcoalGray),
//               ),
//             ],
//           ),
//           const SizedBox(height: 16),
//           Text(
//             'موثقون من الجهات الرسمية',
//             style: getRegularStyle(fontFamily: FontConstant.cairo, fontSize: FontSize.size14, color: Colors.grey[600]!),
//           ),
//         ],
//       ),
//     );
//   }
// }
