import 'package:amtalek_new/features/auth/presentation/pages/register_page_new.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../../../core/utils/widgets/custom_snackbar.dart';
import '../../../../core/utils/animations/custom_progress_indcator.dart';
import '../../../../core/services/service_locator.dart';
import '../../../../core/network/app_state_service.dart';
import '../../../../generated/app_localizations.dart';
import '../cubit/login_cubit.dart';
import '../cubit/login_state.dart';
import '../widgets/auth_header_widget.dart';
import '../widgets/auth_text_field.dart';
import '../widgets/auth_button.dart';
import 'forgot_password_page.dart';
import 'otp_verification_page_new.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _rememberMe = false;
  late AppStateService _appStateService;

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _appStateService = getIt<AppStateService>();
    _loadSavedCredentials();
    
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

  /// Load saved credentials if remember me was enabled
  void _loadSavedCredentials() {
    final rememberMe = _appStateService.getRememberMe();
    if (rememberMe) {
      final savedEmail = _appStateService.getSavedEmail();
      final savedPassword = _appStateService.getSavedPassword();
      
      if (savedEmail != null && savedEmail.isNotEmpty) {
        _emailController.text = savedEmail;
      }
      if (savedPassword != null && savedPassword.isNotEmpty) {
        _passwordController.text = savedPassword;
      }
      setState(() {
        _rememberMe = true;
      });
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleLogin(BuildContext context) {
    if (_formKey.currentState!.validate()) {
      context.read<LoginCubit>().login(
        email: _emailController.text,
        password: _passwordController.text,
        deviceType: 'android',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<LoginCubit>(),
      child: BlocConsumer<LoginCubit, LoginState>(
        listener: (context, state) {
          if (state is LoginSuccess) {
            // Save credentials if remember me is enabled
            _appStateService.handleSuccessfulLogin(
              rememberMe: _rememberMe,
              email: _emailController.text,
              password: _passwordController.text,
            );
            
            final loc = AppLocalizations.of(context)!;
            CustomSnackbar.showSuccess(
              context: context,
              message: loc.login_success_message,
            );
            // Navigate to home
            Navigator.pushReplacementNamed(context, '/home');
          } else if (state is LoginEmailNotVerified) {
            // Navigate to OTP verification page
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => OtpVerificationPageNew(
                  email: state.email,
                  type: 'verify_code',
                ),
              ),
            );
          } else if (state is LoginError) {
            CustomSnackbar.showError(context: context, message: state.message);
          }
        },
        builder: (context, state) {
          final isLoading = state is LoginLoading;
          return Stack(
            children: [
              Scaffold(
                body: SingleChildScrollView(
                  child: Column(
                    children: [
                      // Header with Logo
                      AuthHeaderWidget(
                        subtitle: AppLocalizations.of(
                          context,
                        )!.auth_subtitle_login,
                      ),

                      // Login Form
                      FadeTransition(
                        opacity: _fadeAnimation,
                        child: SlideTransition(
                          position: _slideAnimation,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 24),
                            child: Form(
                              key: _formKey,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Title
                                  Center(
                                    child: Text(
                                      AppLocalizations.of(context)!.login_title,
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
                                      AppLocalizations.of(
                                        context,
                                      )!.login_subtitle,
                                      style: getRegularStyle(
                                        fontSize: FontSize.size14,
                                        fontFamily: FontConstant.cairo,
                                        color: AppColors.textSecondary,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 32),

                                  // Email Field
                                  AuthTextField(
                                    hintText: AppLocalizations.of(
                                      context,
                                    )!.email_hint,
                                    prefixIcon: Icons.email_outlined,
                                    isEmail: true,
                                    controller: _emailController,
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return AppLocalizations.of(
                                          context,
                                        )!.validation_enter_email;
                                      }
                                      if (!value.contains('@')) {
                                        return AppLocalizations.of(
                                          context,
                                        )!.validation_invalid_email;
                                      }
                                      return null;
                                    },
                                  ),
                                  const SizedBox(height: 20),

                                  // Password Field
                                  AuthTextField(
                                    hintText: AppLocalizations.of(
                                      context,
                                    )!.password_hint,
                                    prefixIcon: Icons.lock_outline_rounded,
                                    isPassword: true,
                                    controller: _passwordController,
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return AppLocalizations.of(
                                          context,
                                        )!.validation_enter_password;
                                      }
                                      if (value.length < 6) {
                                        return AppLocalizations.of(
                                          context,
                                        )!.validation_password_length;
                                      }
                                      return null;
                                    },
                                  ),
                                  const SizedBox(height: 16),

                                  // Remember Me & Forgot Password
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      // Remember Me
                                      GestureDetector(
                                        onTap: () {
                                          setState(() {
                                            _rememberMe = !_rememberMe;
                                          });
                                        },
                                        child: Row(
                                          children: [
                                            AnimatedContainer(
                                              duration: const Duration(
                                                milliseconds: 200,
                                              ),
                                              width: 22,
                                              height: 22,
                                              decoration: BoxDecoration(
                                                color: _rememberMe
                                                    ? AppColors.primary
                                                    : Colors.white,
                                                borderRadius:
                                                    BorderRadius.circular(6),
                                                border: Border.all(
                                                  color: _rememberMe
                                                      ? AppColors.primary
                                                      : AppColors.textSecondary,
                                                  width: 2,
                                                ),
                                              ),
                                              child: _rememberMe
                                                  ? const Icon(
                                                      Icons.check,
                                                      size: 16,
                                                      color: Colors.white,
                                                    )
                                                  : null,
                                            ),
                                            const SizedBox(width: 8),
                                            Text(
                                              AppLocalizations.of(
                                                context,
                                              )!.remember_me,
                                              style: getRegularStyle(
                                                fontSize: FontSize.size13,
                                                fontFamily: FontConstant.cairo,
                                                color: AppColors.textSecondary,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),

                                      // Forgot Password
                                      GestureDetector(
                                        onTap: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (_) =>
                                                  const ForgotPasswordPage(),
                                            ),
                                          );
                                        },
                                        child: Text(
                                          AppLocalizations.of(
                                            context,
                                          )!.forgot_password,
                                          style: getMediumStyle(
                                            fontSize: FontSize.size13,
                                            fontFamily: FontConstant.cairo,
                                            color: AppColors.primary,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 32),

                                  // Buttons
                                  AuthButtonRow(
                                    primaryText: AppLocalizations.of(
                                      context,
                                    )!.login_button,
                                    secondaryText: AppLocalizations.of(
                                      context,
                                    )!.register_now,
                                    onPrimaryPressed: () =>
                                        _handleLogin(context),
                                    onSecondaryPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) =>
                                              const RegisterPageNew(),
                                        ),
                                      );
                                    },
                                    isPrimaryLoading: false,
                                  ),
                                  const SizedBox(height: 32),

                                  // Social Login
                                  //     _buildSocialLogin(),
                                  const SizedBox(height: 24),

                                  // Security Badge
                                  //  _buildSecurityBadge(),
                                  const SizedBox(height: 32),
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
              // Loading Overlay
              if (isLoading)
                Container(
                  color: Colors.black.withValues(alpha:0.5),
                  child: const Center(child: CustomProgressIndicator()),
                ),
            ],
          );
        },
      ),
    );
  }
}
