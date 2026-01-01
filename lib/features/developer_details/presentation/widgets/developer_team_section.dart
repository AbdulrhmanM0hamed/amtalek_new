// import 'package:flutter/material.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import '../../../../core/utils/theme/app_colors.dart';
// import '../../../../core/utils/constant/styles_manger.dart';
// import '../../../../core/utils/constant/font_manger.dart';
// import '../../../agents/data/models/developer.dart';

// class DeveloperTeamSection extends StatelessWidget {
//   final Developer developer;

//   const DeveloperTeamSection({super.key, required this.developer});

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
//                 child: const FaIcon(FontAwesomeIcons.users, color: Colors.white, size: 20),
//               ),
//               const SizedBox(width: 12),
//               Text(
//                 'فريق العمل',
//                 style: getBoldStyle(fontFamily: FontConstant.cairo, fontSize: FontSize.size18, color: AppColors.charcoalGray),
//               ),
//             ],
//           ),
//           const SizedBox(height: 16),
//           Text(
//             'فريق من المحترفين في خدمتك',
//             style: getRegularStyle(fontFamily: FontConstant.cairo, fontSize: FontSize.size14, color: Colors.grey[600]!),
//           ),
//           const SizedBox(height: 16),
          
//           // Team Members Grid
//           GridView.builder(
//             padding: EdgeInsets.zero,
//             shrinkWrap: true,
//             physics: const NeverScrollableScrollPhysics(),
//             gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//               crossAxisCount: 3,
//               childAspectRatio: 0.75,
//               crossAxisSpacing: 12,
//               mainAxisSpacing: 12,
//             ),
//             itemCount: 6,
//             itemBuilder: (context, index) {
//               return _buildTeamMemberCard(index);
//             },
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildTeamMemberCard(int index) {
//     final members = [
//       {'name': 'أحمد محمد', 'role': 'مدير المبيعات', 'image': 'https://i.pravatar.cc/150?img=${index + 1}'},
//       {'name': 'سارة أحمد', 'role': 'مستشار عقاري', 'image': 'https://i.pravatar.cc/150?img=${index + 10}'},
//       {'name': 'محمد علي', 'role': 'مسوق عقاري', 'image': 'https://i.pravatar.cc/150?img=${index + 20}'},
//       {'name': 'فاطمة حسن', 'role': 'خدمة العملاء', 'image': 'https://i.pravatar.cc/150?img=${index + 30}'},
//       {'name': 'عمر خالد', 'role': 'مهندس معماري', 'image': 'https://i.pravatar.cc/150?img=${index + 40}'},
//       {'name': 'نور الدين', 'role': 'مدير التسويق', 'image': 'https://i.pravatar.cc/150?img=${index + 50}'},
//     ];

//     final member = members[index];

//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: Colors.grey[200]!, width: 1),
//       ),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           CircleAvatar(
//             radius: 30,
//             backgroundImage: NetworkImage(member['image']!),
//           ),
//           const SizedBox(height: 8),
//           Text(
//             member['name']!,
//             style: getBoldStyle(
//               fontFamily: FontConstant.cairo,
//               fontSize: FontSize.size12,
//               color: AppColors.charcoalGray,
//             ),
//             textAlign: TextAlign.center,
//             maxLines: 1,
//             overflow: TextOverflow.ellipsis,
//           ),
//           const SizedBox(height: 2),
//           Text(
//             member['role']!,
//             style: getRegularStyle(
//               fontFamily: FontConstant.cairo,
//               fontSize: FontSize.size10,
//               color: Colors.grey[600]!,
//             ),
//             textAlign: TextAlign.center,
//             maxLines: 1,
//             overflow: TextOverflow.ellipsis,
//           ),
//         ],
//       ),
//     );
//   }
// }
