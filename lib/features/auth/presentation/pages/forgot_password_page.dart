import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../../../core/utils/widgets/custom_snackbar.dart';
import '../../../../core/utils/animations/custom_progress_indcator.dart'; // Added Import
import '../../../../core/services/service_locator.dart';
import '../../../../generated/app_localizations.dart';
import '../widgets/auth_header_widget.dart';
import '../widgets/auth_text_field.dart';
import '../widgets/auth_button.dart';
import '../cubit/forgot_password_cubit.dart';
import '../cubit/forgot_password_state.dart';
import 'forgot_password_otp_page.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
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

  @override
  void dispose() {
    _animationController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<ForgotPasswordCubit>(),
      child: Builder(
        // Added Builder just in case, though handled by BlocConsumer context usually
        builder: (context) {
          return Scaffold(
            body: BlocConsumer<ForgotPasswordCubit, ForgotPasswordState>(
              listener: (context, state) {
                if (state is ForgotPasswordEmailSent) {
                  CustomSnackbar.showSuccess(
                    context: context,
                    message: state.message,
                  );
                  // Navigate to OTP page
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          ForgotPasswordOtpPage(email: state.email),
                    ),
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
                            subtitle: AppLocalizations.of(
                              context,
                            )!.auth_subtitle_forgot_password,
                          ),

                          // Form
                          FadeTransition(
                            opacity: _fadeAnimation,
                            child: SlideTransition(
                              position: _slideAnimation,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 24,
                                ),
                                child: _buildResetForm(context, isLoading),
                              ),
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

  Widget _buildResetForm(BuildContext context, bool isLoading) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Back Button
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha:0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Icon(
                Icons.arrow_back_rounded,
                color: AppColors.primary,
              ),
            ),
          ),
          const SizedBox(height: 24),

          // Title
          Center(
            child: Text(
              AppLocalizations.of(context)!.forgot_password_title,
              style: getBoldStyle(
                fontSize: FontSize.size24,
                fontFamily: FontConstant.cairo,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Center(
            child: Text(
              AppLocalizations.of(context)!.forgot_password_subtitle,
              textAlign: TextAlign.center,
              style: getRegularStyle(
                fontSize: FontSize.size14,
                fontFamily: FontConstant.cairo,
                color: AppColors.textSecondary,
              ),
            ),
          ),
          const SizedBox(height: 40),

          // Illustration
          Center(
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppColors.primary.withValues(alpha:0.1),
                    AppColors.primarySecondary.withValues(alpha:0.1),
                  ],
                ),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.lock_reset_rounded,
                size: 60,
                color: AppColors.primary,
              ),
            ),
          ),
          const SizedBox(height: 40),

          // Email Field
          AuthTextField(
            hintText: AppLocalizations.of(context)!.email_hint,
            prefixIcon: Icons.email_outlined,
            isEmail: true,
            controller: _emailController,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return AppLocalizations.of(context)!.validation_enter_email;
              }
              if (!value.contains('@')) {
                return AppLocalizations.of(context)!.validation_invalid_email;
              }
              return null;
            },
          ),
          const SizedBox(height: 32),

          // Send Button
          AuthButton(
            text: AppLocalizations.of(context)!.send_reset_link,
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                context.read<ForgotPasswordCubit>().sendVerificationEmail(
                  _emailController.text.trim(),
                );
              }
            },
            isLoading: false, // Disabled button loading
            icon: Icons.send_rounded,
          ),
          const SizedBox(height: 24),

          // Back to Login
          Center(
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: RichText(
                text: TextSpan(
                  text: AppLocalizations.of(context)!.no_account,
                  style: getRegularStyle(
                    fontSize: FontSize.size14,
                    fontFamily: FontConstant.cairo,
                    color: AppColors.textSecondary,
                  ),
                  children: [
                    TextSpan(
                      text: AppLocalizations.of(context)!.back_to_login,
                      style: getMediumStyle(
                        fontSize: FontSize.size14,
                        fontFamily: FontConstant.cairo,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}
