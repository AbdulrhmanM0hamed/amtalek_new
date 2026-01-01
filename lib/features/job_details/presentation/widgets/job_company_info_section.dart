// import 'package:amtalek_new/core/utils/constant/font_manger.dart';
// import 'package:amtalek_new/generated/app_localizations.dart';
// import 'package:flutter/material.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import 'package:cached_network_image/cached_network_image.dart';
// import '../../../../core/utils/theme/app_colors.dart';
// import '../../data/models/job_details_response.dart';
// import 'job_section_title.dart';

// class JobCompanyInfoSectionWidget extends StatelessWidget {
//   final JobCompanyDetails? companyData;
//   final CompanyJobDetailsData? companyDetails;
//   final AppLocalizations l10n;

//   const JobCompanyInfoSectionWidget({
//     super.key,
//     this.companyData,
//     this.companyDetails,
//     required this.l10n,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final name = companyData?.companyName ?? companyDetails?.companyName ?? '';
//     final email = companyData?.companyEmail ?? companyDetails?.companyEmail ?? '';
//     final phone = companyData?.companyPhone ?? companyDetails?.companyPhone ?? '';
//     final logo = companyData?.logo ?? companyDetails?.logo;
//     final bio = companyData?.bio ?? companyDetails?.bio;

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
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           JobSectionTitle(
//             title: l10n.companyInfo,
//             icon: FontAwesomeIcons.building,
//           ),
//           const SizedBox(height: 14),
          
//           // Company Header
//           Row(
//             children: [
//               _buildCompanyLogo(logo),
//               const SizedBox(width: 14),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       name,
//                       style: const TextStyle(
//                         fontFamily: FontConstant.cairo,
//                         fontSize: 15,
//                         fontWeight: FontWeight.bold,
//                         color: AppColors.textPrimary,
//                       ),
//                     ),
//                     if (email.isNotEmpty) ...[
//                       const SizedBox(height: 4),
//                       Row(
//                         children: [
//                           FaIcon(
//                             FontAwesomeIcons.envelope,
//                             size: 12,
//                             color: Colors.grey[500],
//                           ),
//                           const SizedBox(width: 6),
//                           Expanded(
//                             child: Text(
//                               email,
//                               style: TextStyle(
//                                 fontFamily: FontConstant.cairo,
//                                 fontSize: 12,
//                                 color: Colors.grey[600],
//                               ),
//                               overflow: TextOverflow.ellipsis,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                     if (phone.isNotEmpty) ...[
//                       const SizedBox(height: 4),
//                       Row(
//                         children: [
//                           FaIcon(
//                             FontAwesomeIcons.phone,
//                             size: 12,
//                             color: Colors.grey[500],
//                           ),
//                           const SizedBox(width: 6),
//                           Text(
//                             phone,
//                             style: TextStyle(
//                               fontFamily: FontConstant.cairo,
//                               fontSize: 12,
//                               color: Colors.grey[600],
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ],
//                 ),
//               ),
//             ],
//           ),
          
//           // Company Bio
//           if (bio != null && bio.isNotEmpty) ...[
//             const SizedBox(height: 14),
//             const Divider(height: 1),
//             const SizedBox(height: 14),
//             Text(
//               bio,
//               style: TextStyle(
//                 fontFamily: FontConstant.cairo,
//                 fontSize: 13,
//                 color: Colors.grey[700],
//                 height: 1.5,
//               ),
//               maxLines: 4,
//               overflow: TextOverflow.ellipsis,
//             ),
//           ],
          
//           // Company Stats
//           if (companyData?.counters != null) ...[
//             const SizedBox(height: 14),
//             const Divider(height: 1),
//             const SizedBox(height: 14),
//             _buildCompanyStats(companyData!.counters!),
//           ],
//         ],
//       ),
//     );
//   }

//   Widget _buildCompanyLogo(String? logo) {
//     return Container(
//       width: 56,
//       height: 56,
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(14),
//         border: Border.all(color: Colors.grey[200]!, width: 1),
//       ),
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(13),
//         child: logo != null
//             ? CachedNetworkImage(
//                 imageUrl: logo,
//                 fit: BoxFit.cover,
//                 placeholder: (_, __) => _buildLogoPlaceholder(),
//                 errorWidget: (_, __, ___) => _buildLogoPlaceholder(),
//               )
//             : _buildLogoPlaceholder(),
//       ),
//     );
//   }

//   Widget _buildLogoPlaceholder() {
//     return Container(
//       color: Colors.grey[100],
//       child: const Icon(Icons.business, color: AppColors.primary, size: 28),
//     );
//   }

//   Widget _buildCompanyStats(JobCompanyCounters counters) {
//     return Row(
//       children: [
//         _buildStatItem(
//           l10n.properties,
//           counters.allProperties.toString(),
//           FontAwesomeIcons.building,
//         ),
//         const SizedBox(width: 16),
//         _buildStatItem(
//           l10n.projects,
//           counters.allProjects.toString(),
//           FontAwesomeIcons.city,
//         ),
//         const SizedBox(width: 16),
//         _buildStatItem(
//           l10n.jobs,
//           counters.allJobs.toString(),
//           FontAwesomeIcons.briefcase,
//         ),
//       ],
//     );
//   }

//   Widget _buildStatItem(String label, String value, IconData icon) {
//     return Expanded(
//       child: Container(
//         padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
//         decoration: BoxDecoration(
//           color: AppColors.primary.withValues(alpha:0.08),
//           borderRadius: BorderRadius.circular(10),
//         ),
//         child: Column(
//           children: [
//             FaIcon(icon, size: 14, color: AppColors.primary),
//             const SizedBox(height: 6),
//             Text(
//               value,
//               style: const TextStyle(
//                 fontFamily: FontConstant.cairo,
//                 fontSize: 14,
//                 fontWeight: FontWeight.bold,
//                 color: AppColors.primary,
//               ),
//             ),
//             Text(
//               label,
//               style: TextStyle(
//                 fontFamily: FontConstant.cairo,
//                 fontSize: 10,
//                 color: Colors.grey[600],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
