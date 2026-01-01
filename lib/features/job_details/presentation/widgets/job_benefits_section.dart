// import 'package:flutter/material.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import '../../../../core/utils/theme/app_colors.dart';
// import '../../../../core/utils/constant/styles_manger.dart';
// import '../../../../core/utils/constant/font_manger.dart';
// import 'job_section_title.dart';

// class JobBenefitsSection extends StatelessWidget {
//   final List<String> benefits;

//   const JobBenefitsSection({super.key, required this.benefits});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withValues(alpha:0.08),
//             blurRadius: 20,
//             offset: const Offset(0, 8),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const JobSectionTitle(title: 'المزايا والفوائد', icon: FontAwesomeIcons.gift),
//           const SizedBox(height: 16),
//           ...benefits.map((benefit) {
//             return Padding(
//               padding: const EdgeInsets.only(bottom: 12),
//               child: Row(
//                 children: [
//                   Container(
//                     padding: const EdgeInsets.all(6),
//                     decoration: BoxDecoration(
//                       color: AppColors.primary.withValues(alpha:0.1),
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     child: const FaIcon(FontAwesomeIcons.check, size: 12, color: AppColors.primary),
//                   ),
//                   const SizedBox(width: 12),
//                   Expanded(
//                     child: Text(
//                       benefit,
//                       style: getRegularStyle(
//                         fontFamily: FontConstant.cairo,
//                         fontSize: FontSize.size14,
//                         color: AppColors.textPrimary,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             );
//           }),
//         ],
//       ),
//     );
//   }
// }
