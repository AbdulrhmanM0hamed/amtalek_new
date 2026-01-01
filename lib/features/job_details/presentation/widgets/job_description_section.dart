// import 'package:amtalek_new/core/utils/constant/font_manger.dart';
// import 'package:amtalek_new/generated/app_localizations.dart';
// import 'package:flutter/material.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import 'package:flutter_html/flutter_html.dart' as html;
// import '../../../../core/utils/theme/app_colors.dart';
// import 'job_section_title.dart';

// class JobDescriptionSection extends StatelessWidget {
//   final String description;
//   final AppLocalizations l10n;

//   const JobDescriptionSection({
//     super.key,
//     required this.description,
//     required this.l10n,
//   });

//   @override
//   Widget build(BuildContext context) {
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
//             title: l10n.jobDescription,
//             icon: FontAwesomeIcons.fileLines,
//           ),
//           const SizedBox(height: 12),
//           html.Html(
//             data: description,
//             style: {
//               "body": html.Style(
//                 fontFamily: FontConstant.cairo,
//                 fontSize: html.FontSize.medium,
//                 color: AppColors.textPrimary,
//                 margin: html.Margins.zero,
//                 padding: html.HtmlPaddings.zero,
//               ),
//               "ul": html.Style(
//                 padding: html.HtmlPaddings.only(right: 16),
//               ),
//               "li": html.Style(
//                 margin: html.Margins.only(bottom: 6),
//               ),
//             },
//           ),
//         ],
//       ),
//     );
//   }
// }
