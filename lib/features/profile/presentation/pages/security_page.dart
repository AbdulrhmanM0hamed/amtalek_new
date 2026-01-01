import 'package:amtalek_new/core/utils/common/custom_app_bar.dart';
import 'package:amtalek_new/core/utils/common/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/services/service_locator.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../../../core/utils/animations/custom_progress_indcator.dart';
import '../../../../core/utils/widgets/custom_snackbar.dart';
import '../../../../generated/app_localizations.dart';
import '../cubit/profile_cubit.dart';
import '../cubit/profile_state.dart';

class SecurityPage extends StatefulWidget {
  const SecurityPage({super.key});

  @override
  State<SecurityPage> createState() => _SecurityPageState();
}

class _SecurityPageState extends State<SecurityPage> {
  late TextEditingController _oldPasswordController;
  late TextEditingController _passwordController;
  late TextEditingController _passwordConfirmationController;
  bool _obscureOldPassword = true;
  bool _obscureNewPassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void initState() {
    super.initState();
    _oldPasswordController = TextEditingController();
    _passwordController = TextEditingController();
    _passwordConfirmationController = TextEditingController();
  }

  @override
  void dispose() {
    _oldPasswordController.dispose();
    _passwordController.dispose();
    _passwordConfirmationController.dispose();
    super.dispose();
  }

  void _handleChangePassword(ProfileCubit cubit, AppLocalizations l10n) {
    // Validate passwords
    if (_oldPasswordController.text.isEmpty) {
      CustomSnackbar.showError(
        context: context,
        message: l10n.security_error_current_password,
      );
      return;
    }
    if (_passwordController.text.isEmpty) {
      CustomSnackbar.showError(
        context: context,
        message: l10n.security_error_new_password,
      );
      return;
    }
    if (_passwordConfirmationController.text.isEmpty) {
      CustomSnackbar.showError(
        context: context,
        message: l10n.security_error_confirm_password,
      );
      return;
    }
    if (_passwordController.text != _passwordConfirmationController.text) {
      CustomSnackbar.showError(
        context: context,
        message: l10n.security_error_password_mismatch,
      );
      return;
    }
    if (_passwordController.text.length < 8) {
      CustomSnackbar.showError(
        context: context,
        message: l10n.security_error_password_length,
      );
      return;
    }

    final updateData = <String, dynamic>{
      'old_password': _oldPasswordController.text,
      'password': _passwordController.text,
      'password_confirmation': _passwordConfirmationController.text,
    };

    cubit.updateProfile(updateData);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return BlocProvider(
      create: (context) => getIt<ProfileCubit>(),
      child: Scaffold(
        appBar: CustomAppBar(title: l10n.security_title),
        body: BlocConsumer<ProfileCubit, ProfileState>(
          listener: (context, state) {
            if (state is ProfileSuccess) {
              CustomSnackbar.showSuccess(
                context: context,
                message: l10n.security_success,
              );
              // Clear password fields
              _oldPasswordController.clear();
              _passwordController.clear();
              _passwordConfirmationController.clear();
            } else if (state is ProfileError) {
              CustomSnackbar.showError(
                context: context,
                message: state.message,
              );
            }
          },
          builder: (context, state) {
            final isLoading = state is ProfileLoading;

            return Stack(
              children: [
                // Main content
                SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Security Info Card
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withValues(alpha:0.1),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: AppColors.primary.withValues(alpha:0.3),
                          ),
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: AppColors.primary.withValues(alpha:0.2),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.shield_outlined,
                                color: AppColors.primary,
                                size: 24,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    l10n.security_info_title,
                                    style: getBoldStyle(
                                      fontSize: FontSize.size14,
                                      fontFamily: FontConstant.cairo,
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    l10n.security_info_subtitle,
                                    style: getRegularStyle(
                                      fontSize: FontSize.size12,
                                      fontFamily: FontConstant.cairo,
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Old Password
                      _buildPasswordField(
                        controller: _oldPasswordController,
                        label: l10n.security_old_password,
                        obscure: _obscureOldPassword,
                        onToggleObscure: () {
                          setState(() => _obscureOldPassword = !_obscureOldPassword);
                        },
                      ),
                      const SizedBox(height: 12),

                      // New Password
                      _buildPasswordField(
                        controller: _passwordController,
                        label: l10n.security_new_password,
                        obscure: _obscureNewPassword,
                        onToggleObscure: () {
                          setState(() => _obscureNewPassword = !_obscureNewPassword);
                        },
                      ),
                      const SizedBox(height: 12),

                      // Confirm Password
                      _buildPasswordField(
                        controller: _passwordConfirmationController,
                        label: l10n.security_confirm_password,
                        obscure: _obscureConfirmPassword,
                        onToggleObscure: () {
                          setState(() => _obscureConfirmPassword = !_obscureConfirmPassword);
                        },
                      ),
                      const SizedBox(height: 24),

                      // Password Requirements
                      _buildPasswordRequirements(l10n),
                      const SizedBox(height: 32),

                      // Change Password Button
                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: CustomButton(
                          onPressed: isLoading
                              ? null
                              : () => _handleChangePassword(
                                    context.read<ProfileCubit>(),
                                    l10n,
                                  ),
                          text: l10n.security_change_button,
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),

                // Loading indicator in center
                if (isLoading)
                  Container(
                    color: Colors.black.withValues(alpha:0.3),
                    child: Center(child: CustomProgressIndicator(size: 80)),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildPasswordField({
    required TextEditingController controller,
    required String label,
    required bool obscure,
    required VoidCallback onToggleObscure,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(Icons.lock_outline, color: AppColors.primary),
        suffixIcon: IconButton(
          icon: Icon(
            obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined,
            color: AppColors.primary,
          ),
          onPressed: onToggleObscure,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey[300]!),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey[300]!),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
    );
  }

  Widget _buildPasswordRequirements(AppLocalizations l10n) {
    final requirements = [
      l10n.security_req_length,
      l10n.security_req_case,
      l10n.security_req_number,
      l10n.security_req_special,
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.security_req_title,
          style: getBoldStyle(
            fontSize: FontSize.size14,
            fontFamily: FontConstant.cairo,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 12),
        ...requirements.map((req) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              children: [
                Icon(
                  Icons.check_circle_outline,
                  size: 18,
                  color: AppColors.primary,
                ),
                const SizedBox(width: 8),
                Text(
                  req,
                  style: getRegularStyle(
                    fontSize: FontSize.size12,
                    fontFamily: FontConstant.cairo,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }
}
