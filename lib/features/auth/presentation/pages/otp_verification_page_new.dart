import 'dart:async';
import 'package:amtalek_new/core/utils/common/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pinput/pinput.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../../../core/services/service_locator.dart';
import '../../../../core/utils/widgets/custom_snackbar.dart';
import '../../../../generated/app_localizations.dart';
import '../cubit/otp_cubit.dart';
import '../cubit/otp_state.dart';
import '../widgets/auth_header_widget.dart';

class OtpVerificationPageNew extends StatefulWidget {
  final String email;
  final String type; // 'verify_code' or 'forget_password'

  const OtpVerificationPageNew({
    super.key,
    required this.email,
    this.type = 'verify_code',
  });

  @override
  State<OtpVerificationPageNew> createState() => _OtpVerificationPageNewState();
}

class _OtpVerificationPageNewState extends State<OtpVerificationPageNew>
    with SingleTickerProviderStateMixin {
  final _otpController = TextEditingController();
  final _focusNode = FocusNode();
  Timer? _timer;
  int _resendTimer = 60;

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _startTimer();

    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
      ),
    );

    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _animationController,
            curve: const Interval(0.2, 1.0, curve: Curves.easeOutCubic),
          ),
        );

    _animationController.forward();
  }

  void _startTimer() {
    _timer?.cancel();
    setState(() => _resendTimer = 60);
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_resendTimer > 0) {
        setState(() => _resendTimer--);
      } else {
        timer.cancel();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _otpController.dispose();
    _focusNode.dispose();
    _animationController.dispose();
    super.dispose();
  }

  void _verifyOtp(BuildContext context) {
    if (_otpController.text.length == 6) {
      context.read<OtpCubit>().verifyOtp(
        email: widget.email,
        otp: _otpController.text,
        type: widget.type,
      );
    } else {
      CustomSnackbar.showError(
        context: context,
        message: AppLocalizations.of(context)!.otp_error_invalid_code,
      );
    }
  }

  void _showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => ScaleTransition(
        scale: CurvedAnimation(
          parent: _animationController,
          curve: Curves.elasticOut,
        ),
        child: Dialog(
          backgroundColor: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(32),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha:0.2),
                  blurRadius: 30,
                  spreadRadius: 5,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Animated success icon with pulse effect
                TweenAnimationBuilder<double>(
                  duration: const Duration(milliseconds: 600),
                  tween: Tween(begin: 0.0, end: 1.0),
                  builder: (context, value, child) {
                    return Transform.scale(
                      scale: value,
                      child: Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              AppColors.green,
                              AppColors.green.withValues(alpha:0.7),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.green.withValues(alpha:0.4),
                              blurRadius: 20,
                              spreadRadius: 5,
                            ),
                          ],
                        ),
                        child: Icon(
                          Icons.check_circle_rounded,
                          color: Colors.white,
                          size: 60,
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 32),

                // Success title with fade-in
                TweenAnimationBuilder<double>(
                  duration: const Duration(milliseconds: 800),
                  tween: Tween(begin: 0.0, end: 1.0),
                  builder: (context, value, child) {
                    return Opacity(
                      opacity: value,
                      child: Text(
                        AppLocalizations.of(
                          context,
                        )!.otp_verification_success_title,
                        style: getBoldStyle(
                          fontSize: FontSize.size24,
                          fontFamily: FontConstant.cairo,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 16),

                // Success message
                Text(
                  AppLocalizations.of(
                    context,
                  )!.otp_verification_success_message,
                  textAlign: TextAlign.center,
                  style: getRegularStyle(
                    fontSize: FontSize.size16,
                    fontFamily: FontConstant.cairo,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 32),

                // Decorative separator
                Container(
                  height: 1,
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.transparent,
                        AppColors.primary.withValues(alpha:0.3),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 32),

                // Action button with gradient
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                      Navigator.of(
                        context,
                      ).pushNamedAndRemoveUntil('/home', (_) => false);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      padding: EdgeInsets.zero,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 0,
                      shadowColor: Colors.transparent,
                    ),
                    child: Ink(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            AppColors.primary,
                            AppColors.primary.withValues(alpha:0.8),
                          ],
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                        ),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Container(
                        alignment: Alignment.center,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              AppLocalizations.of(context)!.otp_go_to_home,
                              style: getBoldStyle(
                                fontSize: FontSize.size16,
                                fontFamily: FontConstant.cairo,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Icon(
                              Icons.arrow_forward_rounded,
                              color: Colors.white,
                              size: 20,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<OtpCubit>(),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: BlocConsumer<OtpCubit, OtpState>(
          listener: (context, state) {
            if (state is OtpSuccess) {
              _showSuccessDialog(context);
            } else if (state is OtpError) {
              CustomSnackbar.showError(
                context: context,
                message: state.message,
              );
            }
          },
          builder: (context, state) {
            final isLoading = state is OtpLoading;
            return _buildBody(context, isLoading);
          },
        ),
      ),
    );
  }

  Widget _buildBody(BuildContext context, bool isLoading) {
    final defaultPinTheme = PinTheme(
      width: 56,
      height: 60,
      textStyle: getBoldStyle(
        fontSize: FontSize.size24,
        fontFamily: FontConstant.cairo,
        color: AppColors.textPrimary,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.lightGray, width: 1.5),
      ),
    );

    final focusedPinTheme = defaultPinTheme.copyWith(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.primary, width: 2),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha:0.2),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
    );

    final submittedPinTheme = defaultPinTheme.copyWith(
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha:0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.primary, width: 1.5),
      ),
    );

    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          children: [
            // Header
            AuthHeaderWidget(
              subtitle: AppLocalizations.of(context)!.otp_verify_email,
            ),

            // OTP Form
            Padding(
              padding: const EdgeInsets.all(24),
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: SlideTransition(
                  position: _slideAnimation,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Icon
                      Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          color: AppColors.primary.withValues(alpha:0.1),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.email_outlined,
                          size: 60,
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(height: 32),

                      // Title
                      Text(
                        AppLocalizations.of(context)!.otp_email_verification,
                        textAlign: TextAlign.center,
                        style: getBoldStyle(
                          fontSize: FontSize.size24,
                          fontFamily: FontConstant.cairo,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Subtitle
                      Text(
                        AppLocalizations.of(context)!.otp_code_sent_to,
                        textAlign: TextAlign.center,
                        style: getRegularStyle(
                          fontSize: FontSize.size15,
                          fontFamily: FontConstant.cairo,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        widget.email,
                        textAlign: TextAlign.center,
                        style: getMediumStyle(
                          fontSize: FontSize.size16,
                          fontFamily: FontConstant.cairo,
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(height: 48),

                      // OTP Input
                      Directionality(
                        textDirection: TextDirection.ltr,
                        child: Pinput(
                          controller: _otpController,
                          focusNode: _focusNode,
                          length: 6,
                          defaultPinTheme: defaultPinTheme,
                          focusedPinTheme: focusedPinTheme,
                          submittedPinTheme: submittedPinTheme,
                          enabled: !isLoading,
                          onCompleted: (pin) {
                            if (!isLoading) {
                              _verifyOtp(context);
                            }
                          },
                          autofocus: true,
                          keyboardType: TextInputType.number,
                        ),
                      ),
                      const SizedBox(height: 32),

                      // Resend Timer
                      _resendTimer > 0
                          ? Text(
                              '${AppLocalizations.of(context)!.otp_resend_after} $_resendTimer ${AppLocalizations.of(context)!.otp_second}',
                              textAlign: TextAlign.center,
                              style: getRegularStyle(
                                fontSize: FontSize.size14,
                                fontFamily: FontConstant.cairo,
                                color: AppColors.textSecondary,
                              ),
                            )
                          : TextButton(
                              onPressed: isLoading
                                  ? null
                                  : () {
                                      _startTimer();
                                      CustomSnackbar.showSuccess(
                                        context: context,
                                        message: AppLocalizations.of(
                                          context,
                                        )!.otp_code_resent,
                                      );
                                    },
                              child: Text(
                                AppLocalizations.of(context)!.otp_resend_code,
                                style: getMediumStyle(
                                  fontSize: FontSize.size15,
                                  fontFamily: FontConstant.cairo,
                                  color: AppColors.primary,
                                ),
                              ),
                            ),
                      const SizedBox(height: 32),

                      // Verify Button
                      SizedBox(
                        width: double.infinity,
                        child: CustomButton(
                          onPressed: isLoading
                              ? null
                              : () => _verifyOtp(context),
                          text: AppLocalizations.of(context)!.otp_verify,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
