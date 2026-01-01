// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import '../../../../core/utils/theme/app_colors.dart';
// import '../../../../core/utils/constant/styles_manger.dart';
// import '../../../../core/utils/constant/font_manger.dart';
// import '../../../../generated/app_localizations.dart';
// import '../widgets/auth_header_widget.dart';
// import '../widgets/auth_button.dart';

// class OtpVerificationPage extends StatefulWidget {
//   final String phoneNumber;

//   const OtpVerificationPage({
//     super.key,
//     required this.phoneNumber,
//   });

//   @override
//   State<OtpVerificationPage> createState() => _OtpVerificationPageState();
// }

// class _OtpVerificationPageState extends State<OtpVerificationPage>
//     with SingleTickerProviderStateMixin {
//   final List<TextEditingController> _controllers = List.generate(
//     6,
//     (_) => TextEditingController(),
//   );
//   final List<FocusNode> _focusNodes = List.generate(6, (_) => FocusNode());

//   bool _isLoading = false;
//   bool _isVerified = false;
//   int _resendTimer = 60;
//   Timer? _timer;

//   late AnimationController _animationController;
//   late Animation<double> _fadeAnimation;
//   late Animation<Offset> _slideAnimation;

//   @override
//   void initState() {
//     super.initState();
//     _startTimer();

//     _animationController = AnimationController(
//       duration: const Duration(milliseconds: 800),
//       vsync: this,
//     );

//     _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
//       CurvedAnimation(
//         parent: _animationController,
//         curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
//       ),
//     );

//     _slideAnimation = Tween<Offset>(
//       begin: const Offset(0, 0.3),
//       end: Offset.zero,
//     ).animate(
//       CurvedAnimation(
//         parent: _animationController,
//         curve: const Interval(0.2, 1.0, curve: Curves.easeOutCubic),
//       ),
//     );

//     _animationController.forward();
//   }

//   void _startTimer() {
//     _timer?.cancel();
//     setState(() => _resendTimer = 60);
//     _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
//       if (_resendTimer > 0) {
//         setState(() => _resendTimer--);
//       } else {
//         timer.cancel();
//       }
//     });
//   }

//   @override
//   void dispose() {
//     _timer?.cancel();
//     _animationController.dispose();
//     for (var controller in _controllers) {
//       controller.dispose();
//     }
//     for (var node in _focusNodes) {
//       node.dispose();
//     }
//     super.dispose();
//   }

//   String get _otp => _controllers.map((c) => c.text).join();

//   void _handleVerify() async {
//     if (_otp.length == 6) {
//       setState(() => _isLoading = true);
//       await Future.delayed(const Duration(seconds: 2));
//       setState(() {
//         _isLoading = false;
//         _isVerified = true;
//       });

//       await Future.delayed(const Duration(seconds: 2));
//       if (mounted) {
//         // Navigate to home or dashboard
//         Navigator.of(context).popUntil((route) => route.isFirst);
//       }
//     }
//   }

//   void _onOtpChanged(String value, int index) {
//     if (value.length == 1 && index < 5) {
//       _focusNodes[index + 1].requestFocus();
//     }
//     if (value.isEmpty && index > 0) {
//       _focusNodes[index - 1].requestFocus();
//     }
//     setState(() {});
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             // Header
//             AuthHeaderWidget(
//               subtitle: AppLocalizations.of(context)!.auth_subtitle_otp,
//             ),

//             // Content
//             FadeTransition(
//               opacity: _fadeAnimation,
//               child: SlideTransition(
//                 position: _slideAnimation,
//                 child: Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 24),
//                   child: _isVerified
//                       ? _buildSuccessView()
//                       : _buildOtpForm(),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildOtpForm() {
//     return Column(
//       children: [
//         // Back Button
//         Align(
//           alignment: Alignment.centerRight,
//           child: GestureDetector(
//             onTap: () => Navigator.pop(context),
//             child: Container(
//               padding: const EdgeInsets.all(12),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(12),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black.withValues(alpha:0.05),
//                     blurRadius: 10,
//                     offset: const Offset(0, 4),
//                   ),
//                 ],
//               ),
//               child: const Icon(
//                 Icons.arrow_back_rounded,
//                 color: AppColors.primary,
//               ),
//             ),
//           ),
//         ),
//         const SizedBox(height: 24),

//         // Title
//         Text(
//           AppLocalizations.of(context)!.otp_title,
//           style: getBoldStyle(
//             fontSize: FontSize.size24,
//             fontFamily: FontConstant.cairo,
//             color: AppColors.textPrimary,
//           ),
//         ),
//         const SizedBox(height: 8),
//         RichText(
//           textAlign: TextAlign.center,
//           text: TextSpan(
//             text: '${AppLocalizations.of(context)!.otp_subtitle}\n',
//             style: getRegularStyle(
//               fontSize: FontSize.size14,
//               fontFamily: FontConstant.cairo,
//               color: AppColors.textSecondary,
//             ),
//             children: [
//               TextSpan(
//                 text: widget.phoneNumber,
//                 style: getMediumStyle(
//                   fontSize: FontSize.size16,
//                   fontFamily: FontConstant.cairo,
//                   color: AppColors.primary,
//                 ),
//               ),
//             ],
//           ),
//         ),
//         const SizedBox(height: 40),

//         // OTP Fields
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//           children: List.generate(6, (index) => _buildOtpField(index)),
//         ),
//         const SizedBox(height: 32),

//         // Verify Button
//         AuthButton(
//           text: AppLocalizations.of(context)!.verify_button,
//           onPressed: _otp.length == 6 ? _handleVerify : () {},
//           isLoading: _isLoading,
//         ),
//         const SizedBox(height: 24),

//         // Resend Timer
//         if (_resendTimer > 0)
//           Column(
//             children: [
//               Text(
//                 AppLocalizations.of(context)!.resend_in,
//                 style: getRegularStyle(
//                   fontSize: FontSize.size14,
//                   fontFamily: FontConstant.cairo,
//                   color: AppColors.textSecondary,
//                 ),
//               ),
//               const SizedBox(height: 8),
//               Container(
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 20,
//                   vertical: 10,
//                 ),
//                 decoration: BoxDecoration(
//                   color: AppColors.primary.withValues(alpha:0.1),
//                   borderRadius: BorderRadius.circular(30),
//                 ),
//                 child: Text(
//                   '$_resendTimer ${AppLocalizations.of(context)!.seconds}',
//                   style: getBoldStyle(
//                     fontSize: FontSize.size18,
//                     fontFamily: FontConstant.cairo,
//                     color: AppColors.primary,
//                   ),
//                 ),
//               ),
//             ],
//           )
//         else
//           GestureDetector(
//             onTap: _startTimer,
//             child: Container(
//               padding: const EdgeInsets.symmetric(
//                 horizontal: 24,
//                 vertical: 12,
//               ),
//               decoration: BoxDecoration(
//                 border: Border.all(color: AppColors.primary),
//                 borderRadius: BorderRadius.circular(30),
//               ),
//               child: Row(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   const Icon(
//                     Icons.refresh_rounded,
//                     color: AppColors.primary,
//                     size: 20,
//                   ),
//                   const SizedBox(width: 8),
//                   Text(
//                     AppLocalizations.of(context)!.resend_code,
//                     style: getMediumStyle(
//                       fontSize: FontSize.size14,
//                       fontFamily: FontConstant.cairo,
//                       color: AppColors.primary,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         const SizedBox(height: 32),

//         // Change Number
//         GestureDetector(
//           onTap: () => Navigator.pop(context),
//           child: Text(
//             'تغيير رقم الهاتف',
//             style: getMediumStyle(
//               fontSize: FontSize.size14,
//               fontFamily: FontConstant.cairo,
//               color: AppColors.textSecondary,
//             ),
//           ),
//         ),
//         const SizedBox(height: 32),
//       ],
//     );
//   }

//   Widget _buildOtpField(int index) {
//     final hasValue = _controllers[index].text.isNotEmpty;
//     final isFocused = _focusNodes[index].hasFocus;

//     return AnimatedContainer(
//       duration: const Duration(milliseconds: 200),
//       width: 50,
//       height: 60,
//       decoration: BoxDecoration(
//         color: hasValue ? AppColors.primary.withValues(alpha:0.1) : Colors.white,
//         borderRadius: BorderRadius.circular(14),
//         border: Border.all(
//           color: isFocused
//               ? AppColors.primary
//               : hasValue
//                   ? AppColors.primary.withValues(alpha:0.5)
//                   : AppColors.lightGray,
//           width: isFocused ? 2 : 1,
//         ),
//         boxShadow: isFocused
//             ? [
//                 BoxShadow(
//                   color: AppColors.primary.withValues(alpha:0.2),
//                   blurRadius: 10,
//                   offset: const Offset(0, 4),
//                 ),
//               ]
//             : null,
//       ),
//       child: TextField(
//         controller: _controllers[index],
//         focusNode: _focusNodes[index],
//         textAlign: TextAlign.center,
//         keyboardType: TextInputType.number,
//         maxLength: 1,
//         style: getBoldStyle(
//           fontSize: FontSize.size22,
//           fontFamily: FontConstant.cairo,
//           color: AppColors.primary,
//         ),
//         decoration: const InputDecoration(
//           counterText: '',
//           border: InputBorder.none,
//         ),
//         inputFormatters: [
//           FilteringTextInputFormatter.digitsOnly,
//         ],
//         onChanged: (value) => _onOtpChanged(value, index),
//       ),
//     );
//   }

//   Widget _buildSuccessView() {
//     return Column(
//       children: [
//         const SizedBox(height: 40),

//         // Success Animation
//         TweenAnimationBuilder<double>(
//           tween: Tween(begin: 0.0, end: 1.0),
//           duration: const Duration(milliseconds: 800),
//           builder: (context, value, child) {
//             return Transform.scale(
//               scale: value,
//               child: Container(
//                 width: 150,
//                 height: 150,
//                 decoration: BoxDecoration(
//                   gradient: LinearGradient(
//                     begin: Alignment.topLeft,
//                     end: Alignment.bottomRight,
//                     colors: [
//                       AppColors.green.withValues(alpha:0.2),
//                       AppColors.softGreen.withValues(alpha:0.3),
//                     ],
//                   ),
//                   shape: BoxShape.circle,
//                   boxShadow: [
//                     BoxShadow(
//                       color: AppColors.green.withValues(alpha:0.4),
//                       blurRadius: 40,
//                       offset: const Offset(0, 15),
//                     ),
//                   ],
//                 ),
//                 child: Icon(
//                   Icons.check_circle_rounded,
//                   size: 80,
//                   color: AppColors.green,
//                 ),
//               ),
//             );
//           },
//         ),
//         const SizedBox(height: 40),

//         // Title
//         Text(
//           AppLocalizations.of(context)!.verification_success,
//           style: getBoldStyle(
//             fontSize: FontSize.size24,
//             fontFamily: FontConstant.cairo,
//             color: AppColors.textPrimary,
//           ),
//         ),
//         const SizedBox(height: 12),
//         Text(
//           AppLocalizations.of(context)!.redirecting,
//           textAlign: TextAlign.center,
//           style: getRegularStyle(
//             fontSize: FontSize.size16,
//             fontFamily: FontConstant.cairo,
//             color: AppColors.textSecondary,
//           ),
//         ),
//         const SizedBox(height: 40),

//         // Loading Indicator
//         SizedBox(
//           width: 50,
//           height: 50,
//           child: CircularProgressIndicator(
//             strokeWidth: 4,
//             valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
//           ),
//         ),
//         const SizedBox(height: 40),
//       ],
//     );
//   }
// }
