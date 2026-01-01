import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
import '../widgets/auth_text_field.dart';
import '../widgets/auth_button.dart';
import 'login_page.dart';

class ResetPasswordPage extends StatefulWidget {
  final String email;

  const ResetPasswordPage({super.key, required this.email});

  @override
  State<ResetPasswordPage> createState() => _ResetPasswordPageState();
}

class _ResetPasswordPageState extends State<ResetPasswordPage> {
  final _formKey = GlobalKey<FormState>();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  // CHANGED: Added context parameter
  void _handleResetPassword(BuildContext context) {
    if (!_formKey.currentState!.validate()) return;

    final l10n = AppLocalizations.of(context)!;
    
    if (_passwordController.text != _confirmPasswordController.text) {
      CustomSnackbar.showError(
        context: context,
        message: l10n.security_error_password_mismatch,
      );
      return;
    }

    context.read<ForgotPasswordCubit>().resetPassword(
      email: widget.email,
      password: _passwordController.text,
      passwordConfirmation: _confirmPasswordController.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<ForgotPasswordCubit>(),
      child: Builder(
        // ADDED: Builder to provide correct context
        builder: (context) {
          return Scaffold(
            body: BlocConsumer<ForgotPasswordCubit, ForgotPasswordState>(
              listener: (context, state) {
                if (state is ForgotPasswordSuccess) {
                  CustomSnackbar.showSuccess(
                    context: context,
                    message: state.message,
                  );

                  // Navigate to login
                  Future.delayed(const Duration(seconds: 1), () {
                    Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(builder: (_) => const LoginPage()),
                      (route) => false,
                    );
                  });
                } else if (state is ForgotPasswordError) {
                  CustomSnackbar.showError(
                    context: context,
                    message: state.message,
                  );
                }
              },
              builder: (context, state) {
                final isLoading =
                    state is ForgotPasswordLoading; // Check loading state

                // ADDED: Stack for Overlay Loading
                return Stack(
                  children: [
                    SingleChildScrollView(
                      child: Column(
                        children: [
                          // Header
                          AuthHeaderWidget(subtitle: AppLocalizations.of(context)!.auth_subtitle_reset_password),

                          Padding(
                            padding: const EdgeInsets.all(24),
                            child: Form(
                              key: _formKey,
                              child: Column(
                                children: [
                                  // Title
                                  Text(
                                    AppLocalizations.of(context)!.reset_password_title,
                                    style: getBoldStyle(
                                      fontSize: FontSize.size24,
                                      fontFamily: FontConstant.cairo,
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  Text(
                                    AppLocalizations.of(context)!.reset_password_subtitle,
                                    textAlign: TextAlign.center,
                                    style: getRegularStyle(
                                      fontSize: FontSize.size14,
                                      fontFamily: FontConstant.cairo,
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                  const SizedBox(height: 40),

                                  // Icon
                                  Container(
                                    width: 100,
                                    height: 100,
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                        colors: [
                                          AppColors.primary.withValues(alpha:0.1),
                                          AppColors.primarySecondary
                                              .withValues(alpha:0.1),
                                        ],
                                      ),
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(
                                      Icons.lock_reset_rounded,
                                      size: 50,
                                      color: AppColors.primary,
                                    ),
                                  ),
                                  const SizedBox(height: 40),

                                  // Password
                                  AuthTextField(
                                    hintText: AppLocalizations.of(context)!.new_password_hint,
                                    prefixIcon: Icons.lock_outline,
                                    isPassword: true,
                                    controller: _passwordController,
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return AppLocalizations.of(context)!.validation_enter_password;
                                      }
                                      if (value.length < 6) {
                                        return AppLocalizations.of(context)!.validation_password_length;
                                      }
                                      return null;
                                    },
                                  ),
                                  const SizedBox(height: 16),

                                  // Confirm Password
                                  AuthTextField(
                                    hintText: AppLocalizations.of(context)!.confirm_new_password_hint,
                                    prefixIcon: Icons.lock_outline,
                                    isPassword: true,
                                    controller: _confirmPasswordController,
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return AppLocalizations.of(context)!.validation_confirm_password;
                                      }
                                      return null;
                                    },
                                  ),
                                  const SizedBox(height: 32),

                                  // Reset Button
                                  AuthButton(
                                    text: AppLocalizations.of(context)!.reset_password_button,
                                    // CHANGED: Passing context
                                    onPressed: isLoading
                                        ? null
                                        : () => _handleResetPassword(context),
                                    isLoading:
                                        false, // Set false because we use overlay
                                    icon: Icons.check_circle_outline,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // ADDED: Loading Overlay
                    if (isLoading)
                      Container(
                        color: Colors.black.withValues(alpha:0.3),
                        child: const CustomProgressIndicator(
                          size: 70, // Using size as requested
                        ),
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
}
