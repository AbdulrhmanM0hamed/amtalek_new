// import 'package:flutter/material.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import '../../../../core/utils/theme/app_colors.dart';
// import '../../../../core/utils/constant/styles_manger.dart';
// import '../../../../core/utils/constant/font_manger.dart';
// import 'job_section_title.dart';

// class JobSkillsSection extends StatelessWidget {
//   final List<String> skills;

//   const JobSkillsSection({super.key, required this.skills});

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
//           const JobSectionTitle(title: 'المهارات المطلوبة', icon: FontAwesomeIcons.code),
//           const SizedBox(height: 16),
//           Wrap(
//             spacing: 12,
//             runSpacing: 12,
//             children: skills.map((skill) {
//               return Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//                 decoration: BoxDecoration(
//                   gradient: LinearGradient(
//                     colors: [
//                       AppColors.primary.withValues(alpha:0.1),
//                       AppColors.primary.withValues(alpha:0.05),
//                     ],
//                   ),
//                   borderRadius: BorderRadius.circular(20),
//                   border: Border.all(
//                     color: AppColors.primary.withValues(alpha:0.2),
//                     width: 1,
//                   ),
//                 ),
//                 child: Text(
//                   skill,
//                   style: getMediumStyle(
//                     fontFamily: FontConstant.cairo,
//                     fontSize: FontSize.size13,
//                     color: AppColors.primary,
//                   ),
//                 ),
//               );
//             }).toList(),
//           ),
//         ],
//       ),
//     );
//   }
// }
