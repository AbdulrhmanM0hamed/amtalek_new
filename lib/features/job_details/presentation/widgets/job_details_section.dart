// import 'package:amtalek_new/core/utils/constant/font_manger.dart';
// import 'package:amtalek_new/generated/app_localizations.dart';
// import 'package:flutter/material.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import '../../../../core/utils/theme/app_colors.dart';
// import '../../data/models/job_details_response.dart';
// import 'job_section_title.dart';

// class JobDetailsSectionWidget extends StatelessWidget {
//   final JobDetailsData job;
//   final AppLocalizations l10n;

//   const JobDetailsSectionWidget({
//     super.key,
//     required this.job,
//     required this.l10n,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.symmetric(horizontal: 16),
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
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           JobSectionTitle(
//             title: l10n.jobDetails,
//             icon: FontAwesomeIcons.briefcase,
//           ),
//           const SizedBox(height: 14),
          
//           if (job.jobType.isNotEmpty)
//             _buildDetailRow(
//               l10n.jobType,
//               job.jobType,
//               FontAwesomeIcons.clock,
//             ),
          
//           if (job.category.isNotEmpty)
//             _buildDetailRow(
//               l10n.category,
//               job.category,
//               FontAwesomeIcons.tag,
//             ),
          
//           if (job.workPalace.isNotEmpty)
//             _buildDetailRow(
//               l10n.workPlace,
//               job.workPalace,
//               FontAwesomeIcons.building,
//             ),
          
//           if (job.experienceRange.isNotEmpty)
//             _buildDetailRow(
//               l10n.experience,
//               '${job.experienceRange} ${l10n.years}',
//               FontAwesomeIcons.userTie,
//             ),
          
//           if (job.jobSector.isNotEmpty)
//             _buildDetailRow(
//               l10n.jobSector,
//               job.jobSector,
//               FontAwesomeIcons.industry,
//             ),
//         ],
//       ),
//     );
//   }

//   Widget _buildDetailRow(String title, String value, IconData icon) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 10),
//       child: Row(
//         children: [
//           Container(
//             padding: const EdgeInsets.all(8),
//             decoration: BoxDecoration(
//               color: AppColors.primary.withValues(alpha:0.1),
//               borderRadius: BorderRadius.circular(8),
//             ),
//             child: FaIcon(icon, size: 12, color: AppColors.primary),
//           ),
//           const SizedBox(width: 12),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   title,
//                   style: TextStyle(
//                     fontFamily: FontConstant.cairo,
//                     fontSize: 11,
//                     color: Colors.grey[600],
//                   ),
//                 ),
//                 Text(
//                   value,
//                   style: const TextStyle(
//                     fontFamily: FontConstant.cairo,
//                     fontSize: 13,
//                     fontWeight: FontWeight.w500,
//                     color: AppColors.textPrimary,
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
