import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'dart:async';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../../../core/utils/widgets/custom_snackbar.dart';
import '../../../../core/utils/animations/custom_progress_indcator.dart';
import '../../../../core/services/service_locator.dart';
import '../../../../generated/app_localizations.dart';
import '../cubit/forgot_password_cubit.dart';
import '../cubit/forgot_password_state.dart';
import '../widgets/auth_header_widget.dart';
import '../widgets/auth_button.dart';
import 'reset_password_page.dart';

class ForgotPasswordOtpPage extends StatefulWidget {
  final String email;

  const ForgotPasswordOtpPage({super.key, required this.email});

  @override
  State<ForgotPasswordOtpPage> createState() => _ForgotPasswordOtpPageState();
}

class _ForgotPasswordOtpPageState extends State<ForgotPasswordOtpPage> {
  final List<TextEditingController> _otpControllers = List.generate(
    6,
    (_) => TextEditingController(),
  );
  final List<FocusNode> _focusNodes = List.generate(6, (_) => FocusNode());

  int _resendTimer = 60;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    for (var controller in _otpControllers) {
      controller.dispose();
    }
    for (var node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  void _startTimer() {
    _resendTimer = 60;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_resendTimer > 0) {
        setState(() => _resendTimer--);
      } else {
        timer.cancel();
      }
    });
  }

  String _getOtpCode() {
    return _otpControllers.map((c) => c.text).join();
  }

  void _handleVerify(BuildContext context) {
    final otp = _getOtpCode();
    if (otp.length != 6) {
      CustomSnackbar.showError(
        context: context,
        message: AppLocalizations.of(context)!.otp_error_invalid_code,
      );
      return;
    }

    context.read<ForgotPasswordCubit>().verifyOtp(widget.email, otp);
  }

  void _handleResend(BuildContext context) {
    if (_resendTimer > 0) return;

    context.read<ForgotPasswordCubit>().sendVerificationEmail(widget.email);
    _startTimer();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<ForgotPasswordCubit>(),
      child: Builder(
        builder: (context) {
          return Scaffold(
            body: BlocConsumer<ForgotPasswordCubit, ForgotPasswordState>(
              listener: (context, state) {
                if (state is ForgotPasswordOtpVerified) {
                  CustomSnackbar.showSuccess(
                    context: context,
                    message: state.message,
                  );
                  // Navigate to reset password page
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          ResetPasswordPage(email: state.email),
                    ),
                  );
                } else if (state is ForgotPasswordEmailSent) {
                  CustomSnackbar.showSuccess(
                    context: context,
                    message: state.message,
                  );
                } else if (state is ForgotPasswordError) {
                  CustomSnackbar.showError(
                    context: context,
                    message: state.message,
                  );
                }
              },
              builder: (context, state) {
                final isLoading = state is ForgotPasswordLoading;

                return Stack(
                  children: [
                    SingleChildScrollView(
                      child: Column(
                        children: [
                          // Header
                          AuthHeaderWidget(
                            subtitle: AppLocalizations.of(context)!.otp_email_verification,
                          ),

                          Padding(
                            padding: const EdgeInsets.all(24),
                            child: Column(
                              children: [
                                // Title
                                Text(
                                  AppLocalizations.of(context)!.otp_title,
                                  style: getBoldStyle(
                                    fontSize: FontSize.size24,
                                    fontFamily: FontConstant.cairo,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  AppLocalizations.of(context)!.otp_code_sent_to,
                                  textAlign: TextAlign.center,
                                  style: getRegularStyle(
                                    fontSize: FontSize.size14,
                                    fontFamily: FontConstant.cairo,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  widget.email,
                                  style: getMediumStyle(
                                    fontSize: FontSize.size16,
                                    fontFamily: FontConstant.cairo,
                                    color: AppColors.primary,
                                  ),
                                ),
                                const SizedBox(height: 40),

                                // OTP Input
                                Directionality(
                                  textDirection: TextDirection.ltr,
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: List.generate(
                                      6,
                                      (index) => _buildOtpBox(index),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 32),

                                // Verify Button
                                AuthButton(
                                  text: AppLocalizations.of(context)!.otp_verify,
                                  onPressed: isLoading
                                      ? null
                                      : () => _handleVerify(context),
                                  isLoading:
                                      false, // Set to false to prevent button loading
                                  icon: Icons.check_circle_outline,
                                ),
                                const SizedBox(height: 24),

                                // Resend
                                if (_resendTimer > 0)
                                  Text(
                                    '${AppLocalizations.of(context)!.otp_resend_after} $_resendTimer ${AppLocalizations.of(context)!.otp_second}',
                                    style: getRegularStyle(
                                      fontSize: FontSize.size14,
                                      fontFamily: FontConstant.cairo,
                                      color: AppColors.textSecondary,
                                    ),
                                  )
                                else
                                  TextButton(
                                    onPressed: () => _handleResend(context),
                                    child: Text(
                                      AppLocalizations.of(context)!.otp_resend_code,
                                      style: getMediumStyle(
                                        fontSize: FontSize.size14,
                                        fontFamily: FontConstant.cairo,
                                        color: AppColors.primary,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (isLoading)
                      Container(
                        color: Colors.black.withValues(alpha:0.3),
                        child: const CustomProgressIndicator(),
                      ),
                  ],
                );
              },
            ),
          );
        },
      ),
    );
  }

  Widget _buildOtpBox(int index) {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: _otpControllers[index].text.isEmpty
              ? AppColors.lightGray
              : AppColors.primary,
          width: 2,
        ),
      ),
      child: TextField(
        controller: _otpControllers[index],
        focusNode: _focusNodes[index],
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        obscureText: false,
        enableSuggestions: false,
        autocorrect: false,
        style: getBoldStyle(
          fontSize: FontSize.size20,
          fontFamily: FontConstant.cairo,
          color: AppColors.textPrimary,
        ),
        decoration: const InputDecoration(
          counterText: '',
          border: InputBorder.none,
          contentPadding: EdgeInsets.zero,
        ),
        onChanged: (value) {
          if (value.isNotEmpty && index < 5) {
            _focusNodes[index + 1].requestFocus();
          } else if (value.isEmpty && index > 0) {
            _focusNodes[index - 1].requestFocus();
          }
        },
      ),
    );
  }
}
