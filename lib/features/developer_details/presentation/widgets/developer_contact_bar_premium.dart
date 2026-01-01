// import 'package:flutter/material.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import '../../../../core/utils/theme/app_colors.dart';
// import '../../../../core/utils/constant/styles_manger.dart';
// import '../../../../core/utils/constant/font_manger.dart';

// class DeveloperContactBarPremium extends StatefulWidget {
//   final String phone;
//   final String email;
//   final String whatsapp;

//   const DeveloperContactBarPremium({
//     super.key,
//     required this.phone,
//     required this.email,
//     required this.whatsapp,
//   });

//   @override
//   State<DeveloperContactBarPremium> createState() => _DeveloperContactBarPremiumState();
// }

// class _DeveloperContactBarPremiumState extends State<DeveloperContactBarPremium>
//     with TickerProviderStateMixin {
//   late AnimationController _pulseController;
//   late AnimationController _shimmerController;
//   late Animation<double> _pulseAnimation;
//   late Animation<double> _shimmerAnimation;

//   @override
//   void initState() {
//     super.initState();
    
//     _pulseController = AnimationController(
//       duration: const Duration(seconds: 2),
//       vsync: this,
//     );
//     _pulseAnimation = Tween<double>(
//       begin: 1.0,
//       end: 1.02,
//     ).animate(CurvedAnimation(
//       parent: _pulseController,
//       curve: Curves.easeInOut,
//     ));
    
//     _shimmerController = AnimationController(
//       duration: const Duration(seconds: 3),
//       vsync: this,
//     );
//     _shimmerAnimation = Tween<double>(
//       begin: -1.0,
//       end: 2.0,
//     ).animate(CurvedAnimation(
//       parent: _shimmerController,
//       curve: Curves.easeInOut,
//     ));
    
//     _pulseController.repeat(reverse: true);
//     _shimmerController.repeat();
//   }

//   @override
//   void dispose() {
//     _pulseController.dispose();
//     _shimmerController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return AnimatedBuilder(
//       animation: _pulseAnimation,
//       builder: (context, child) {
//         return Transform.scale(
//           scale: _pulseAnimation.value,
//           child: Container(
//             margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(20),
//               border: Border.all(
//                 color: AppColors.primary.withValues(alpha: 0.15),
//                 width: 1,
//               ),
//               boxShadow: [
//                 BoxShadow(
//                   color: AppColors.primary.withValues(alpha: 0.15),
//                   blurRadius: 20,
//                   offset: const Offset(0, -8),
//                   spreadRadius: 2,
//                 ),
//                 BoxShadow(
//                   color: Colors.black.withValues(alpha: 0.05),
//                   blurRadius: 30,
//                   offset: const Offset(0, -12),
//                 ),
//               ],
//             ),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 // Premium Header
//                 Container(
//                   width: double.infinity,
//                   padding: const EdgeInsets.symmetric(vertical: 12),
//                   decoration: BoxDecoration(
//                     gradient: LinearGradient(
//                       colors: [
//                         AppColors.primary.withValues(alpha: 0.1),
//                         AppColors.primary.withValues(alpha: 0.05),
//                         AppColors.primary.withValues(alpha: 0.1),
//                       ],
//                     ),
//                     borderRadius: const BorderRadius.only(
//                       topLeft: Radius.circular(20),
//                       topRight: Radius.circular(20),
//                     ),
//                   ),
//                   child: Stack(
//                     children: [
//                       // Shimmer Effect
//                       AnimatedBuilder(
//                         animation: _shimmerAnimation,
//                         builder: (context, child) {
//                           return Positioned.fill(
//                             child: Container(
//                               decoration: BoxDecoration(
//                                 gradient: LinearGradient(
//                                   begin: Alignment(_shimmerAnimation.value - 1, 0),
//                                   end: Alignment(_shimmerAnimation.value, 0),
//                                   colors: [
//                                     Colors.transparent,
//                                     Colors.white.withValues(alpha: 0.3),
//                                     Colors.transparent,
//                                   ],
//                                 ),
//                                 borderRadius: const BorderRadius.only(
//                                   topLeft: Radius.circular(20),
//                                   topRight: Radius.circular(20),
//                                 ),
//                               ),
//                             ),
//                           );
//                         },
//                       ),
//                       // Header Content
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Container(
//                             padding: const EdgeInsets.all(10),
//                             decoration: BoxDecoration(
//                               color: Colors.white,
//                               borderRadius: BorderRadius.circular(12),
//                               boxShadow: [
//                                 BoxShadow(
//                                   color: AppColors.primary.withValues(alpha: 0.3),
//                                   blurRadius: 10,
//                                   offset: const Offset(0, 4),
//                                 ),
//                               ],
//                             ),
//                             child: const Icon(
//                               Icons.support_agent,
//                               color: AppColors.primary,
//                               size: 20,
//                             ),
//                           ),
//                           const SizedBox(width: 12),
//                           Text(
//                             'تواصل مع المطور',
//                             style: getBoldStyle(
//                               fontFamily: FontConstant.cairo,
//                               fontSize: FontSize.size18,
//                               color: AppColors.primary,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
                
//                 // Contact Buttons
//                 Padding(
//                   padding: const EdgeInsets.all(12),
//                   child: Row(
//                     children: [
//                       // Call Button
//                       Expanded(
//                         child: _buildContactButton(
//                           icon: FontAwesomeIcons.phone,
//                           label: 'اتصال',
//                           gradientColors: [
//                             const Color(0xFFE53935),
//                             const Color(0xFFC62828),
//                           ],
//                         ),
//                       ),
                      
//                       const SizedBox(width: 10),
                      
//                       // WhatsApp Button
//                       Expanded(
//                         child: _buildContactButton(
//                           icon: FontAwesomeIcons.whatsapp,
//                           label: 'واتساب',
//                           gradientColors: [
//                             const Color(0xFF4CAF50),
//                             const Color(0xFF2E7D32),
//                           ],
//                         ),
//                       ),
                      
//                       const SizedBox(width: 10),
                      
//                       // Email Button
//                       Expanded(
//                         child: _buildContactButton(
//                           icon: FontAwesomeIcons.envelope,
//                           label: 'بريد',
//                           gradientColors: [
//                             const Color(0xFF2196F3),
//                             const Color(0xFF1976D2),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }

//   Widget _buildContactButton({
//     required IconData icon,
//     required String label,
//     required List<Color> gradientColors,
//   }) {
//     return Material(
//       color: Colors.transparent,
//       child: InkWell(
//         onTap: () {},
//         borderRadius: BorderRadius.circular(12),
//         child: Container(
//           padding: const EdgeInsets.symmetric(vertical: 12),
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               colors: gradientColors,
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//             ),
//             borderRadius: BorderRadius.circular(12),
//             boxShadow: [
//               BoxShadow(
//                 color: gradientColors[0].withValues(alpha: 0.3),
//                 blurRadius: 8,
//                 offset: const Offset(0, 4),
//               ),
//             ],
//           ),
//           child: Column(
//             children: [
//               FaIcon(
//                 icon,
//                 color: Colors.white,
//                 size: 20,
//               ),
//               const SizedBox(height: 4),
//               Text(
//                 label,
//                 style: getBoldStyle(
//                   fontFamily: FontConstant.cairo,
//                   fontSize: FontSize.size12,
//                   color: Colors.white,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
