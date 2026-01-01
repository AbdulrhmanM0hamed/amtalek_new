// import 'package:flutter/material.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import '../../../../core/utils/theme/app_colors.dart';
// import '../../../../core/utils/constant/styles_manger.dart';
// import '../../../../core/utils/constant/font_manger.dart';
// import '../../../../generated/app_localizations.dart';
// import '../../data/models/projects_extra_sections_response.dart';
// import 'project_section_card.dart';

// class ProjectRegionSectionWidget extends StatelessWidget {
//   final ProjectRegionSection section;
//   final VoidCallback? onViewAllTap;
//   final Function(ProjectItem)? onProjectTap;
//   final Function(ProjectItem)? onFavoriteTap;
//   final IconData? icon;
//   final Color? iconColor;
//   final bool showViewAll;

//   const ProjectRegionSectionWidget({
//     super.key,
//     required this.section,
//     this.onViewAllTap,
//     this.onProjectTap,
//     this.onFavoriteTap,
//     this.icon,
//     this.iconColor,
//     this.showViewAll = true,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final loc = AppLocalizations.of(context)!;
//     final locale = Localizations.localeOf(context).languageCode;

//     if (section.projects.isEmpty) {
//       return const SizedBox.shrink();
//     }

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         // Section Header
//         Padding(
//           padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
//           child: Row(
//             children: [
//               // Icon
//               Container(
//                 padding: const EdgeInsets.all(10),
//                 decoration: BoxDecoration(
//                   gradient: LinearGradient(
//                     colors: [
//                       iconColor ?? AppColors.primary,
//                       (iconColor ?? AppColors.primary).withValues(alpha:0.7),
//                     ],
//                   ),
//                   borderRadius: BorderRadius.circular(12),
//                   boxShadow: [
//                     BoxShadow(
//                       color: (iconColor ?? AppColors.primary).withValues(alpha:0.3),
//                       blurRadius: 8,
//                       offset: const Offset(0, 4),
//                     ),
//                   ],
//                 ),
//                 child: FaIcon(
//                   icon ?? FontAwesomeIcons.building,
//                   color: Colors.white,
//                   size: 16,
//                 ),
//               ),
//               const SizedBox(width: 12),
//               // Title & Subtitle
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       section.getLocalizedName(locale),
//                       style: getBoldStyle(
//                         fontSize: FontSize.size16,
//                         fontFamily: FontConstant.cairo,
//                         color: AppColors.textPrimary,
//                       ),
//                       maxLines: 1,
//                       overflow: TextOverflow.ellipsis,
//                     ),
//                     Text(
//                       '${section.projects.length} ${loc.project}',
//                       style: getRegularStyle(
//                         fontSize: FontSize.size12,
//                         fontFamily: FontConstant.cairo,
//                         color: AppColors.textSecondary,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               // View All Button
//               if (showViewAll)
//                 TextButton(
//                   onPressed: onViewAllTap,
//                   style: TextButton.styleFrom(
//                     padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(20),
//                     ),
//                     backgroundColor: AppColors.primary.withValues(alpha:0.1),
//                   ),
//                   child: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       Text(
//                         loc.view_all,
//                         style: getMediumStyle(
//                           fontSize: FontSize.size12,
//                           fontFamily: FontConstant.cairo,
//                           color: AppColors.primary,
//                         ),
//                       ),
//                       const SizedBox(width: 4),
//                       const FaIcon(
//                         FontAwesomeIcons.arrowLeft,
//                         size: 10,
//                         color: AppColors.primary,
//                       ),
//                     ],
//                   ),
//                 ),
//             ],
//           ),
//         ),
//         // Projects Horizontal List
//         SizedBox(
//           height: 280,
//           child: ListView.builder(
//             scrollDirection: Axis.horizontal,
//             padding: const EdgeInsets.only(left: 20, right: 8),
//             itemCount: section.projects.length,
//             itemBuilder: (context, index) {
//               final project = section.projects[index];
//               return Container(
//                 width: 220,
//                 margin: const EdgeInsets.only(right: 12),
//                 child: ProjectSectionCard(
//                   project: project,
//                   onTap: () => onProjectTap?.call(project),
//                   onFavoriteTap: () => onFavoriteTap?.call(project),
//                 ),
//               );
//             },
//           ),
//         ),
//       ],
//     );
//   }
// }
