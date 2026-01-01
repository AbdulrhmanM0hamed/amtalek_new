// import 'package:amtalek_new/core/utils/constant/font_manger.dart';
// import 'package:amtalek_new/generated/app_localizations.dart';
// import 'package:flutter/material.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import '../../../../core/utils/theme/app_colors.dart';
// import '../../data/models/job_details_response.dart';

// class JobHeaderSection extends StatelessWidget {
//   final JobDetailsData job;

//   const JobHeaderSection({super.key, required this.job});

//   @override
//   Widget build(BuildContext context) {
//     final l10n = AppLocalizations.of(context)!;
//     return Container(
//       margin: const EdgeInsets.all(16),
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withValues(alpha:0.06),
//             blurRadius: 16,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Column(
//         children: [
//           // Location
//           Row(
//             children: [
//               const FaIcon(
//                 FontAwesomeIcons.locationDot,
//                 size: 14,
//                 color: AppColors.primary,
//               ),
//               const SizedBox(width: 8),
//               Expanded(
//                 child: Text(
//                   job.location,
//                   style: const TextStyle(
//                     fontFamily: FontConstant.cairo,
//                     fontSize: 14,
//                     color: AppColors.textPrimary,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 10),
          
//           // Date
//           Row(
//             children: [
//               const FaIcon(
//                 FontAwesomeIcons.clock,
//                 size: 14,
//                 color: AppColors.primary,
//               ),
//               const SizedBox(width: 8),
//               Text(
//                 job.createdDate,
//                 style: TextStyle(
//                   fontFamily: FontConstant.cairo,
//                   fontSize: 12,
//                   color: Colors.grey[600],
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 16),
          
//           // Salary Card
//           _buildSalaryCard(l10n),
//         ],
//       ),
//     );
//   }

//   Widget _buildSalaryCard(AppLocalizations l10n) {
//     return Container(
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//           colors: [AppColors.primary, AppColors.primary.withValues(alpha:0.85)],
//         ),
//         borderRadius: BorderRadius.circular(14),
//       ),
//       child: Row(
//         children: [
//           Container(
//             padding: const EdgeInsets.all(10),
//             decoration: BoxDecoration(
//               color: Colors.white.withValues(alpha:0.2),
//               borderRadius: BorderRadius.circular(10),
//             ),
//             child: const FaIcon(
//               FontAwesomeIcons.coins,
//               size: 20,
//               color: Colors.white,
//             ),
//           ),
//           const SizedBox(width: 14),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   l10n.salary,
//                   style: TextStyle(
//                     fontFamily: FontConstant.cairo,
//                     fontSize: 12,
//                     color: Colors.white.withValues(alpha:0.9),
//                   ),
//                 ),
//                 const SizedBox(height: 2),
//                 Text(
//                   job.salaryDisplay,
//                   style: const TextStyle(
//                     fontFamily: FontConstant.cairo,
//                     fontSize: 16,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.white,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
