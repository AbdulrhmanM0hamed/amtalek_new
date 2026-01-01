// import 'package:flutter/material.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import '../../../../core/utils/constant/font_manger.dart';
// import '../../../../core/utils/constant/styles_manger.dart';
// import '../../../../core/utils/theme/app_colors.dart';

// class FixedContactBarPremium extends StatefulWidget {
//   final String phone;
//   final String email;
//   final String whatsapp;

//   const FixedContactBarPremium({
//     super.key,
//     required this.phone,
//     required this.email,
//     required this.whatsapp,
//   });

//   @override
//   State<FixedContactBarPremium> createState() => _FixedContactBarPremiumState();
// }

// class _FixedContactBarPremiumState extends State<FixedContactBarPremium>
//     with TickerProviderStateMixin {
//   late AnimationController _pulseController;
//   late AnimationController _shimmerController;
//   late Animation<double> _pulseAnimation;
//   late Animation<double> _shimmerAnimation;

//   @override
//   void initState() {
//     super.initState();
    
//     // Pulse animation for the entire bar
//     _pulseController = AnimationController(
//       duration: const Duration(seconds: 2),
//       vsync: this,
//     );
//     _pulseAnimation = Tween<double>(
//       begin: 1.0,
//       end: 1.05,
//     ).animate(CurvedAnimation(
//       parent: _pulseController,
//       curve: Curves.easeInOut,
//     ));
    
//     // Shimmer animation for premium effect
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
    
//     // Start animations
//     _pulseController.repeat(reverse: true);
//     _shimmerController.repeat();
//   }

//   @override
//   void dispose() {
//     _pulseController.dispose();
//     _shimmerController.dispose();
//     super.dispose();
//   }

//   void _handleContact(BuildContext context, String type, String contact) {
//     // Add haptic feedback
//     // HapticFeedback.mediumImpact();
    
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text('سيتم فتح $type: $contact'),
//         backgroundColor: AppColors.primary,
//         behavior: SnackBarBehavior.floating,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(12),
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return AnimatedBuilder(
//       animation: _pulseAnimation,
//       builder: (context, child) {
//         return Transform.scale(
//           scale: _pulseAnimation.value,
//           child: Container(
//             margin: const EdgeInsets.all(12),
//             child: Stack(
//               children: [
//                 // Premium background with multiple layers
//                 Container(
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(16),
//                     border: Border.all(
//                       color: AppColors.primary.withValues(alpha: 0.15),
//                       width: 1,
//                     ),
//                     boxShadow: [
//                       // Main shadow
//                       BoxShadow(
//                         color: AppColors.primary.withValues(alpha: 0.1),
//                         blurRadius: 15,
//                         offset: const Offset(0, -8),
//                         spreadRadius: 1,
//                       ),
//                       // Secondary glow
//                       BoxShadow(
//                         color: Colors.black.withValues(alpha:0.05),
//                         blurRadius: 25,
//                         offset: const Offset(0, -12),
//                       ),
//                     ],
//                   ),
//                   child: Column(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       // Premium header with animated shimmer
//                       Container(
//                         width: double.infinity,
//                         padding: const EdgeInsets.symmetric(vertical: 8),
//                         decoration: BoxDecoration(
//                           gradient: LinearGradient(
//                             colors: [
//                               AppColors.primary.withValues(alpha:0.08),
//                               AppColors.primary.withValues(alpha:0.04),
//                               AppColors.primary.withValues(alpha:0.08),
//                             ],
//                             begin: Alignment.centerLeft,
//                             end: Alignment.centerRight,
//                           ),
//                           borderRadius: const BorderRadius.only(
//                             topLeft: Radius.circular(16),
//                             topRight: Radius.circular(16),
//                           ),
//                         ),
//                         child: Stack(
//                           children: [
//                             // Shimmer effect
//                             AnimatedBuilder(
//                               animation: _shimmerAnimation,
//                               builder: (context, child) {
//                                 return Positioned.fill(
//                                   child: Container(
//                                     decoration: BoxDecoration(
//                                       gradient: LinearGradient(
//                                         begin: Alignment(_shimmerAnimation.value - 1, 0),
//                                         end: Alignment(_shimmerAnimation.value, 0),
//                                         colors: [
//                                           Colors.transparent,
//                                           Colors.white.withValues(alpha:0.3),
//                                           Colors.transparent,
//                                         ],
//                                       ),
//                                       borderRadius: const BorderRadius.only(
//                                         topLeft: Radius.circular(32),
//                                         topRight: Radius.circular(32),
//                                       ),
//                                     ),
//                                   ),
//                                 );
//                               },
//                             ),
//                             // Header content
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               children: [
//                                 Container(
//                                   padding: const EdgeInsets.all(12),
//                                   decoration: BoxDecoration(
//                                     color: Colors.white,
//                                     borderRadius: BorderRadius.circular(15),
//                                     boxShadow: [
//                                       BoxShadow(
//                                         color: AppColors.primary.withValues(alpha:0.3),
//                                         blurRadius: 10,
//                                         offset: const Offset(0, 4),
//                                       ),
//                                     ],
//                                   ),
//                                   child: Icon(
//                                     Icons.support_agent,
//                                     color: AppColors.black,
//                                     size: 18,
//                                   ),
//                                 ),
//                                 const SizedBox(width: 12),
//                                 Column(
//                                   children: [
//                                     Text(
//                                       'تواصل مع الوكالة',
//                                       style: getBoldStyle(
//                                         fontFamily: FontConstant.cairo,
//                                         fontSize: FontSize.size18,
//                                         color: AppColors.black,
//                                       ),
//                                     ),
                                  
//                                   ],
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ),
                      
//                       // Premium contact buttons
//                       Padding(
//                         padding: const EdgeInsets.all(10),
//                         child: Row(
//                           children: [
//                             // Call Button - Premium Gold
//                             Expanded(
//                               child: _buildPremiumContactButton(
//                                 icon: FontAwesomeIcons.phone,
//                                 label: 'اتصال فوري',
//                                 subtitle: 'مكالمة مباشرة',
//                                 color: const Color(0xFFFF9800),
//                                 gradientColors: [
//                                   const Color.fromARGB(255, 227, 48, 3),
//                                   const Color.fromARGB(255, 227, 48, 3),
//                                 ],
//                                 onTap: () => _handleContact(context, 'الاتصال', widget.phone),
//                               ),
//                             ),
                            
//                             const SizedBox(width: 12),
                            
//                             // WhatsApp Button - Premium Green
//                             Expanded(
//                               child: _buildPremiumContactButton(
//                                 icon: FontAwesomeIcons.whatsapp,
//                                 label: 'واتساب',
//                                 subtitle: 'رد سريع',
//                                 color: const Color(0xFF25D366),
//                                 gradientColors: [
//                                   const Color(0xFF4CAF50),
//                                   const Color(0xFF25D366),
//                                 ],
//                                 onTap: () => _handleContact(context, 'واتساب', widget.whatsapp),
//                               ),
//                             ),
                            
//                             const SizedBox(width: 12),
                            
//                             // Email Button - Premium Blue
//                             Expanded(
//                               child: _buildPremiumContactButton(
//                                 icon: FontAwesomeIcons.envelope,
//                                 label: 'بريد إلكتروني',
//                                 subtitle: 'تفاصيل كاملة',
//                                 color: const Color(0xFF2196F3),
//                                 gradientColors: [
//                                   const Color(0xFF42A5F5),
//                                   const Color(0xFF2196F3),
//                                 ],
//                                 onTap: () => _handleContact(context, 'البريد الإلكتروني', widget.email),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
                
//                 // Premium corner decorations
//                 Positioned(
//                   top: 0,
//                   left: 0,
//                   child: Container(
//                     width: 40,
//                     height: 40,
//                     decoration: BoxDecoration(
//                       gradient: const LinearGradient(
//                         colors: [Colors.amber, Color(0xFFFFB300)],
//                       ),
//                       borderRadius: const BorderRadius.only(
//                         topLeft: Radius.circular(32),
//                         bottomRight: Radius.circular(32),
//                       ),
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.amber.withValues(alpha:0.5),
//                           blurRadius: 15,
//                           offset: const Offset(0, 5),
//                         ),
//                       ],
//                     ),
//                     child: const Icon(
//                       Icons.diamond,
//                       color: Colors.white,
//                       size: 16,
//                     ),
//                   ),
//                 ),
                
//                 Positioned(
//                   top: 0,
//                   right: 0,
//                   child: Container(
//                     width: 30,
//                     height: 30,
//                     decoration: BoxDecoration(
//                       gradient: LinearGradient(
//                         colors: [
//                           AppColors.primary,
//                           AppColors.primary.withValues(alpha:0.7),
//                         ],
//                       ),
//                       borderRadius: const BorderRadius.only(
//                         topRight: Radius.circular(24),
//                         bottomLeft: Radius.circular(16),
//                       ),
//                     ),
//                     child: const Icon(
//                       Icons.star,
//                       color: Colors.white,
//                       size: 12,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }

//   Widget _buildPremiumContactButton({
//     required IconData icon,
//     required String label,
//     required String subtitle,
//     required Color color,
//     required List<Color> gradientColors,
//     required VoidCallback onTap,
//   }) {
//     return InkWell(
//       onTap: onTap,
//       borderRadius: BorderRadius.circular(16),
//       child: Container(
//         padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 6),
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//             colors: [
//               color.withValues(alpha: 0.0),
//               color.withValues(alpha: 0.0),
//             ],
//           ),
//           borderRadius: BorderRadius.circular(16),
//           border: Border.all(
//             color: color.withValues(alpha: 0.2),
//             width: 1,
//           ),
         
//         ),
//         child: Column(
//           children: [
//             // Premium icon with glow
//             Container(
//               padding: const EdgeInsets.all(6),
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   colors: gradientColors,
//                 ),
//                 shape: BoxShape.circle,
//                 boxShadow: [
//                   BoxShadow(
//                     color: color.withValues(alpha: 0.2),
//                     blurRadius: 6,
//                     offset: const Offset(0, 3),
//                     spreadRadius: 0,
//                   ),
//                 ],
//               ),
//               child: FaIcon(
//                 icon,
//                 color: Colors.white,
//                 size: 14,
//               ),
//             ),
            
//             const SizedBox(height: 6),
            
//             // Labels
//             Text(
//               label,
//               style: getBoldStyle(
//                 fontFamily: FontConstant.cairo,
//                 fontSize: FontSize.size11,
//                 color: color,
//               ),
//               textAlign: TextAlign.center,
//             ),
            
           
//           ],
//         ),
//       ),
//     );
//   }
// }
