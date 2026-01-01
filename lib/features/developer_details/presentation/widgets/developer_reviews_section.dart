// import 'package:amtalek_new/core/utils/common/custom_button.dart';
// import 'package:flutter/material.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import '../../../../core/utils/theme/app_colors.dart';
// import '../../../../core/utils/constant/styles_manger.dart';
// import '../../../../core/utils/constant/font_manger.dart';
// import '../../../../core/utils/widgets/custom_image_view.dart';
// import '../../../agents/data/models/developer.dart';

// class DeveloperReviewsSection extends StatefulWidget {
//   final Developer developer;

//   const DeveloperReviewsSection({super.key, required this.developer});

//   @override
//   State<DeveloperReviewsSection> createState() => _DeveloperReviewsSectionState();
// }

// class _DeveloperReviewsSectionState extends State<DeveloperReviewsSection> {
//   double _userRating = 0;
//   final TextEditingController _commentController = TextEditingController();

//   @override
//   void dispose() {
//     _commentController.dispose();
//     super.dispose();
//   }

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
//                 child: const FaIcon(FontAwesomeIcons.star, color: Colors.white, size: 20),
//               ),
//               const SizedBox(width: 12),
//               Text(
//                 'آراء العملاء',
//                 style: getBoldStyle(fontFamily: FontConstant.cairo, fontSize: FontSize.size18, color: AppColors.charcoalGray),
//               ),
//             ],
//           ),
//           const SizedBox(height: 16),
//           Text(
//             'تقييمات العملاء السابقين',
//             style: getRegularStyle(fontFamily: FontConstant.cairo, fontSize: FontSize.size14, color: Colors.grey[600]!),
//           ),
//           const SizedBox(height: 16),
          
//           // Add Review Section
//           _buildAddReviewSection(),
          
//           const SizedBox(height: 20),
          
//           // Reviews List
//           ListView.separated(
//             padding: EdgeInsets.zero,
//             shrinkWrap: true,
//             physics: const NeverScrollableScrollPhysics(),
//             itemCount: 4,
//             separatorBuilder: (context, index) => const SizedBox(height: 12),
//             itemBuilder: (context, index) {
//               return _buildReviewCard(index);
//             },
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildAddReviewSection() {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.grey[50],
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(
//           color: Colors.grey[200]!,
//           width: 1,
//         ),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             'أضف تقييمك',
//             style: getBoldStyle(
//               fontFamily: FontConstant.cairo,
//               fontSize: FontSize.size14,
//               color: AppColors.primary,
//             ),
//           ),
//           const SizedBox(height: 12),
          
//           // Rating Stars
//           Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: List.generate(5, (index) {
//               return GestureDetector(
//                 onTap: () {
//                   setState(() {
//                     _userRating = index + 1.0;
//                   });
//                 },
//                 child: Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 4),
//                   child: Icon(
//                     index < _userRating ? Icons.star : Icons.star_border,
//                     color: index < _userRating ? Colors.amber : Colors.grey[300],
//                     size: 32,
//                   ),
//                 ),
//               );
//             }),
//           ),
//           if (_userRating > 0) ...[
//             const SizedBox(height: 6),
//             Center(
//               child: Text(
//                 _getRatingText(_userRating),
//                 style: getMediumStyle(
//                   fontFamily: FontConstant.cairo,
//                   fontSize: FontSize.size11,
//                   color: AppColors.primary,
//                 ),
//               ),
//             ),
//           ],
          
//           const SizedBox(height: 12),
//           TextField(
//             controller: _commentController,
//             maxLines: 3,
//             decoration: InputDecoration(
//               hintText: 'شاركنا تجربتك...',
//               hintStyle: getRegularStyle(
//                 fontFamily: FontConstant.cairo,
//                 fontSize: FontSize.size13,
//                 color: Colors.grey[400]!,
//               ),
//               filled: true,
//               fillColor: Colors.white,
//               border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(10),
//                 borderSide: BorderSide(color: Colors.grey[300]!),
//               ),
//               enabledBorder: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(10),
//                 borderSide: BorderSide(color: Colors.grey[300]!),
//               ),
//               focusedBorder: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(10),
//                 borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
//               ),
//               contentPadding: const EdgeInsets.all(12),
//               isDense: true,
//             ),
//             style: getRegularStyle(
//               fontFamily: FontConstant.cairo,
//               fontSize: FontSize.size13,
//               color: AppColors.charcoalGray,
//             ),
//           ),
          
//           const SizedBox(height: 12),
          
//           // Submit Button
//           SizedBox(
//             width: double.infinity,
//             height: 42,
//             child: CustomButton(
//               text: 'إرسال التقييم',
//               onPressed: _userRating > 0 && _commentController.text.isNotEmpty
//                   ? () {
//                       ScaffoldMessenger.of(context).showSnackBar(
//                         SnackBar(
//                           content: Text(
//                             'تم إرسال تقييمك بنجاح',
//                             style: getMediumStyle(
//                               fontFamily: FontConstant.cairo,
//                               fontSize: FontSize.size13,
//                               color: Colors.white,
//                             ),
//                             textAlign: TextAlign.center,
//                           ),
//                           backgroundColor: AppColors.primary,
//                           behavior: SnackBarBehavior.floating,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(10),
//                           ),
//                           duration: const Duration(seconds: 2),
//                         ),
//                       );
//                       setState(() {
//                         _userRating = 0;
//                         _commentController.clear();
//                       });
//                     }
//                   : null,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   String _getRatingText(double rating) {
//     if (rating == 5) return 'ممتاز جداً! ⭐';
//     if (rating == 4) return 'ممتاز 👍';
//     if (rating == 3) return 'جيد 👌';
//     if (rating == 2) return 'مقبول 😐';
//     return 'ضعيف 👎';
//   }

//   Widget _buildReviewCard(int index) {
//     final reviews = [
//       {
//         'name': 'محمد أحمد',
//         'rating': 5.0,
//         'date': 'منذ أسبوع',
//         'comment': 'تجربة ممتازة في التعامل مع الشركة. احترافية عالية ومصداقية في المواعيد.',
//         'image': 'https://i.pravatar.cc/100?img=1',
//       },
//       {
//         'name': 'فاطمة حسن',
//         'rating': 4.5,
//         'date': 'منذ أسبوعين',
//         'comment': 'خدمة ممتازة وفريق محترف. ساعدوني في ايجاد العقار المناسب.',
//         'image': 'https://i.pravatar.cc/100?img=5',
//       },
//       {
//         'name': 'عمر خالد',
//         'rating': 5.0,
//         'date': 'منذ شهر',
//         'comment': 'أنصح بالتعامل معهم. مشاريع متميزة وأسعار منافسة.',
//         'image': 'https://i.pravatar.cc/100?img=8',
//       },
//       {
//         'name': 'سارة محمد',
//         'rating': 4.0,
//         'date': 'منذ شهرين',
//         'comment': 'تجربة جيدة بشكل عام. التعامل مع الفريق كان مريح.',
//         'image': 'https://i.pravatar.cc/100?img=10',
//       },
//     ];

//     final review = reviews[index];

//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: Colors.grey[200]!, width: 1),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               ClipOval(
//                 child: CustomImageView(
//                   imagePath: review['image'] as String,
//                   width: 40,
//                   height: 40,
//                   fit: BoxFit.cover,
//                 ),
//               ),
//               const SizedBox(width: 12),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       review['name'] as String,
//                       style: getBoldStyle(
//                         fontFamily: FontConstant.cairo,
//                         fontSize: FontSize.size14,
//                         color: AppColors.charcoalGray,
//                       ),
//                     ),
//                     const SizedBox(height: 2),
//                     Row(
//                       children: [
//                         ...List.generate(5, (starIndex) {
//                           final rating = review['rating'] as double;
//                           if (starIndex < rating.floor()) {
//                             return const Icon(Icons.star, color: Colors.amber, size: 14);
//                           } else if (starIndex < rating) {
//                             return const Icon(Icons.star_half, color: Colors.amber, size: 14);
//                           } else {
//                             return Icon(Icons.star_border, color: Colors.grey[400], size: 14);
//                           }
//                         }),
//                         const SizedBox(width: 8),
//                         Text(
//                           review['date'] as String,
//                           style: getRegularStyle(
//                             fontFamily: FontConstant.cairo,
//                             fontSize: FontSize.size10,
//                             color: Colors.grey[500]!,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 12),
//           Text(
//             review['comment'] as String,
//             style: getRegularStyle(
//               fontFamily: FontConstant.cairo,
//               fontSize: FontSize.size13,
//               color: Colors.grey[700]!,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
