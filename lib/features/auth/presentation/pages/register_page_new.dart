import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../../../generated/app_localizations.dart';
import '../../../../core/services/service_locator.dart';
import '../../../../core/utils/widgets/custom_snackbar.dart';
import '../../../../core/utils/animations/custom_progress_indcator.dart';
import '../../../locations_for_register/presentation/cubit/locations_cubit.dart';
import '../../../locations_for_register/data/models/country_model.dart';
import '../../../locations_for_register/data/models/city_model.dart';
import '../../data/models/register_request_model.dart';
import '../cubit/register_cubit.dart';
import '../widgets/auth_header_widget.dart';
import '../widgets/auth_text_field.dart';
import '../widgets/auth_button.dart';
import '../widgets/register_location_bottom_sheet.dart';
import 'otp_verification_page_new.dart';

class RegisterPageNew extends StatefulWidget {
  const RegisterPageNew({super.key});

  @override
  State<RegisterPageNew> createState() => _RegisterPageNewState();
}

class _RegisterPageNewState extends State<RegisterPageNew>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();

  // Basic Info Controllers
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  // Company Info Controllers
  final _companyNameEnController = TextEditingController();
  final _companyNameArController = TextEditingController();
  final _companyEmailController = TextEditingController();
  final _companyPhoneController = TextEditingController();
  final _companyBioEnController = TextEditingController();
  final _companyBioArController = TextEditingController();
  final _companyZipCodeController = TextEditingController();

  // State Variables
  bool _agreeToTerms = false;
  int _currentStep = 0;
  String _accountType = 'user'; // user | developer | broker
  String? _gender; // male | female
  DateTime? _birthDate;
  File? _profileImage;
  File? _companyLogo;

  // Location Data
  int? _selectedCountryId;
  int? _selectedCityId;
  List<CountryModel> _countries = [];
  List<CityModel> _cities = [];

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
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _companyNameEnController.dispose();
    _companyNameArController.dispose();
    _companyEmailController.dispose();
    _companyPhoneController.dispose();
    _companyBioEnController.dispose();
    _companyBioArController.dispose();
    _companyZipCodeController.dispose();
    super.dispose();
  }

  String _getPlatform() {
    if (Platform.isAndroid) return 'android';
    if (Platform.isIOS) return 'ios';
    return 'web';
  }

  String _getCurrentLanguage() {
    // Get current language from context
    final locale = Localizations.localeOf(context);
    return locale.languageCode;
  }

  String _getLocalizedTitle(String titleEn, String titleAr) {
    final language = _getCurrentLanguage();
    return language == 'ar' ? titleAr : titleEn;
  }

  String _getCountryCodeFromId(int? countryId) {
    if (countryId == null || _countries.isEmpty) return 'EG';

    // Map country IDs to ISO codes - you may need to adjust based on your API
    // This is a fallback, ideally the country model should have ISO code
    final country = _countries.firstWhere(
      (c) => c.id == countryId,
      orElse: () => _countries.first,
    );

    // Try to extract country code from titleEn or use a map
    // Common countries in MENA region
    final countryCodeMap = {
      'Egypt': 'EG',
      'Saudi Arabia': 'SA',
      'United Arab Emirates': 'AE',
      'Kuwait': 'KW',
      'Oman': 'OM',
      'Qatar': 'QA',
      'Bahrain': 'BH',
      'Jordan': 'JO',
      'Lebanon': 'LB',
    };

    for (var entry in countryCodeMap.entries) {
      if (country.titleEn.contains(entry.key)) {
        return entry.value;
      }
    }

    return 'EG'; // default
  }

  String _getCountryPhoneCode(int? countryId) {
    if (countryId == null || _countries.isEmpty) return '+20';

    final country = _countries.firstWhere(
      (c) => c.id == countryId,
      orElse: () => _countries.first,
    );

    // Map of country names to phone codes
    final phoneCodeMap = {
      'Egypt': '+20',
      'Saudi Arabia': '+966',
      'United Arab Emirates': '+971',
      'Kuwait': '+965',
      'Oman': '+968',
      'Qatar': '+974',
      'Bahrain': '+973',
      'Jordan': '+962',
      'Lebanon': '+961',
      'Palestine': '+970',
      'Iraq': '+964',
      'Syria': '+963',
      'Yemen': '+967',
      'Morocco': '+212',
      'Algeria': '+213',
      'Tunisia': '+216',
      'Libya': '+218',
    };

    for (var entry in phoneCodeMap.entries) {
      if (country.titleEn.contains(entry.key)) {
        return entry.value;
      }
    }

    return '+20'; // default
  }

  bool _isLastStep() {
    // For user accounts: last step is step 2 (Security)
    // For company accounts: last step is step 3 (Security after Company Info)
    if (_accountType == 'user') {
      return _currentStep == 2;
    } else {
      return _currentStep == 3;
    }
  }

  void _handleRegister(BuildContext context) {
    if (!_formKey.currentState!.validate()) {
      _showError(AppLocalizations.of(this.context)!.error_fill_all_fields);
      return;
    }

    if (!_agreeToTerms) {
      _showError(AppLocalizations.of(this.context)!.error_agree_terms);
      return;
    }

    // For company accounts, use company name as first/last name
    final firstName = _accountType == 'user'
        ? _firstNameController.text.trim()
        : _companyNameEnController.text.trim();
    final lastName = _accountType == 'user'
        ? _lastNameController.text.trim()
        : _companyNameArController.text.trim();

    final request = RegisterRequestModel(
      firstName: firstName,
      lastName: lastName,
      email: _emailController.text.trim(),
      phone: _phoneController.text.trim(),
      password: _passwordController.text,
      passwordConfirmation: _confirmPasswordController.text,
      birthday: DateFormat('yyyy-MM-dd').format(_birthDate!),
      gender: _gender!,
      type: _accountType,
      createdFrom: _getPlatform(),
      lang: _getCurrentLanguage(),
      countryId: _selectedCountryId!,
      cityId: _selectedCityId,
      profileImage: _profileImage,
      zipCode: _getCountryPhoneCode(_selectedCountryId),
      // Company fields
      companyNameEn: _accountType != 'user'
          ? _companyNameEnController.text
          : null,
      companyNameAr: _accountType != 'user'
          ? _companyNameArController.text
          : null,
      companyEmail: _accountType != 'user'
          ? _companyEmailController.text
          : null,
      companyPhone: _accountType != 'user'
          ? _companyPhoneController.text
          : null,
      companyBioEn: _accountType != 'user'
          ? _companyBioEnController.text
          : null,
      companyBioAr: _accountType != 'user'
          ? _companyBioArController.text
          : null,
      logo: _companyLogo,
      companyZipCode:
          _accountType != 'user' && _companyZipCodeController.text.isNotEmpty
          ? _companyZipCodeController.text
          : null,
    );

    context.read<RegisterCubit>().register(request);
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => getIt<RegisterCubit>()),
        BlocProvider(create: (_) => getIt<LocationsCubit>()..getCountries()),
      ],
      child: Builder(
        builder: (context) => Scaffold(
          body: BlocBuilder<RegisterCubit, RegisterState>(
            builder: (context, state) {
              return BlocListener<RegisterCubit, RegisterState>(
                listener: (context, state) {
                  if (state is RegisterSuccess) {
                    CustomSnackbar.showSuccess(
                      context: context,
                      message: state.response.message,
                    );

                    // Navigate to OTP verification with email
                    Future.delayed(const Duration(milliseconds: 500), () {
                      if (mounted) {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => OtpVerificationPageNew(
                              email: _emailController.text.trim(),
                              type: 'verify_code',
                            ),
                          ),
                        );
                      }
                    });
                  } else if (state is RegisterError) {
                    CustomSnackbar.showError(
                      context: context,
                      message: state.message,
                    );
                  }
                },
                child: Stack(
                  children: [
                    SingleChildScrollView(
                      child: Column(
                        children: [
                          // Header
                          AuthHeaderWidget(
                            subtitle: AppLocalizations.of(
                              context,
                            )!.auth_subtitle_register,
                          ),

                          // Registration Form
                          FadeTransition(
                            opacity: _fadeAnimation,
                            child: SlideTransition(
                              position: _slideAnimation,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 24,
                                ),
                                child: Form(
                                  key: _formKey,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      // Title
                                      Center(
                                        child: Text(
                                          AppLocalizations.of(
                                            context,
                                          )!.register_title,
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
                                          )!.register_subtitle,
                                          style: getRegularStyle(
                                            fontSize: FontSize.size14,
                                            fontFamily: FontConstant.cairo,
                                            color: AppColors.textSecondary,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 24),

                                      // Progress Steps
                                      _buildProgressSteps(),
                                      const SizedBox(height: 24),

                                      // Step Content
                                      AnimatedSwitcher(
                                        duration: const Duration(
                                          milliseconds: 300,
                                        ),
                                        child: _currentStep == 0
                                            ? _buildAccountTypeStep()
                                            : _currentStep == 1
                                            ? _buildPersonalInfoStep()
                                            : (_currentStep == 2 &&
                                                  _accountType != 'user')
                                            ? _buildCompanyInfoStep()
                                            : _buildSecurityStep(),
                                      ),

                                      const SizedBox(height: 24),

                                      // Navigation Buttons
                                      _buildNavigationButtons(context),

                                      const SizedBox(height: 24),

                                      // Already have account
                                      Center(
                                        child: GestureDetector(
                                          onTap: () => Navigator.pop(context),
                                          child: RichText(
                                            text: TextSpan(
                                              text: AppLocalizations.of(
                                                context,
                                              )!.already_have_account,
                                              style: getRegularStyle(
                                                fontSize: FontSize.size14,
                                                fontFamily: FontConstant.cairo,
                                                color: AppColors.textSecondary,
                                              ),
                                              children: [
                                                TextSpan(
                                                  text: AppLocalizations.of(
                                                    context,
                                                  )!.login_link,
                                                  style: getMediumStyle(
                                                    fontSize: FontSize.size14,
                                                    fontFamily:
                                                        FontConstant.cairo,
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
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Loading Indicator Overlay
                    if (state is RegisterLoading)
                      Container(
                        color: Colors.black.withValues(alpha:0.3),
                        child: const CustomProgressIndicator(size: 80),
                      ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildProgressSteps() {
    return Row(
      children: [
        _buildStepIndicator(
          0,
          AppLocalizations.of(context)!.account_type_step,
          Icons.account_circle_outlined,
        ),
        Expanded(child: _buildStepLine(0)),
        _buildStepIndicator(
          1,
          AppLocalizations.of(context)!.personal_info_step,
          Icons.person_outline_rounded,
        ),
        if (_accountType != 'user') ...[
          Expanded(child: _buildStepLine(1)),
          _buildStepIndicator(
            2,
            AppLocalizations.of(context)!.register_company_info,
            Icons.business_outlined,
          ),
        ],
        Expanded(child: _buildStepLine(_accountType == 'user' ? 1 : 2)),
        _buildStepIndicator(
          _accountType == 'user' ? 2 : 3,
          AppLocalizations.of(context)!.security_step,
          Icons.lock_outline_rounded,
        ),
      ],
    );
  }

  Widget _buildStepLine(int step) {
    return Container(
      height: 3,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: _currentStep > step ? AppColors.primary : AppColors.lightGray,
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }

  Widget _buildStepIndicator(int step, String label, IconData icon) {
    final isActive = _currentStep >= step;
    return Column(
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: isActive ? AppColors.primary : Colors.white,
            shape: BoxShape.circle,
            border: Border.all(
              color: isActive ? AppColors.primary : AppColors.lightGray,
              width: 2,
            ),
            boxShadow: isActive
                ? [
                    BoxShadow(
                      color: AppColors.primary.withValues(alpha:0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : null,
          ),
          child: Icon(
            icon,
            color: isActive ? Colors.white : AppColors.textSecondary,
            size: 20,
          ),
        ),
        const SizedBox(height: 6),
        SizedBox(
          width: 70,
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: getMediumStyle(
              fontSize: FontSize.size10,
              fontFamily: FontConstant.cairo,
              color: isActive ? AppColors.primary : AppColors.textSecondary,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildNavigationButtons(BuildContext context) {
    final maxSteps = _accountType == 'user' ? 3 : 4;
    final isLastStep = _currentStep == maxSteps - 1;

    if (isLastStep) {
      return Column(
        children: [
          _buildTermsCheckbox(),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: AuthButton(
                  text: AppLocalizations.of(context)!.back_button,
                  isPrimary: false,
                  icon: Icons.arrow_back_rounded,
                  onPressed: () => setState(() => _currentStep--),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: AuthButton(
                  text: AppLocalizations.of(context)!.register_button,
                  onPressedWithContext: _handleRegister,
                ),
              ),
            ],
          ),
        ],
      );
    }

    return Row(
      children: [
        if (_currentStep > 0)
          Expanded(
            child: AuthButton(
              text: AppLocalizations.of(context)!.back_button,
              isPrimary: false,
              icon: Icons.arrow_back_rounded,
              onPressed: () => setState(() => _currentStep--),
            ),
          ),
        if (_currentStep > 0) const SizedBox(width: 16),
        Expanded(
          child: AuthButton(
            text: _isLastStep()
                ? AppLocalizations.of(context)!.register_now_button
                : AppLocalizations.of(context)!.next_button,
            icon: _isLastStep()
                ? Icons.check_circle_outline_rounded
                : Icons.arrow_forward_rounded,
            onPressedWithContext: _isLastStep() ? _handleRegister : null,
            onPressed: !_isLastStep() ? _validateAndNext : null,
          ),
        ),
      ],
    );
  }

  void _validateAndNext() {
    if (_currentStep == 0) {
      setState(() => _currentStep = 1);
    } else if (_currentStep == 1) {
      // Validate based on account type
      if (_accountType == 'user') {
        if (_firstNameController.text.isEmpty ||
            _lastNameController.text.isEmpty ||
            _emailController.text.isEmpty ||
            _phoneController.text.isEmpty) {
          _showError(AppLocalizations.of(context)!.error_fill_all_fields);
          return;
        }
      } else {
        // For company accounts, only email and phone required here
        if (_emailController.text.isEmpty || _phoneController.text.isEmpty) {
          _showError(AppLocalizations.of(context)!.error_fill_all_fields);
          return;
        }
      }
      if (_selectedCountryId == null) {
        _showError(AppLocalizations.of(context)!.error_select_country);
        return;
      }
      if (_gender == null) {
        _showError(AppLocalizations.of(context)!.error_select_gender);
        return;
      }
      if (_birthDate == null) {
        _showError(AppLocalizations.of(context)!.error_select_birth_date);
        return;
      }

      if (_accountType != 'user') {
        setState(() => _currentStep = 2);
      } else {
        setState(() => _currentStep = 2);
      }
    } else if (_currentStep == 2 && _accountType != 'user') {
      if (_companyNameEnController.text.isEmpty ||
          _companyNameArController.text.isEmpty) {
        _showError(
          AppLocalizations.of(context)!.register_enter_company_name_both_langs,
        );
        return;
      }
      setState(() => _currentStep = 3);
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: getRegularStyle(
            fontSize: FontSize.size14,
            fontFamily: FontConstant.cairo,
            color: Colors.white,
          ),
        ),
        backgroundColor: AppColors.errorRed,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  Widget _buildAccountTypeStep() {
    return Column(
      key: const ValueKey('account_type'),
      children: [
        _buildAccountTypeCard(
          AppLocalizations.of(context)!.register_individual_user,
          AppLocalizations.of(context)!.register_individual_user_desc,
          Icons.person_outline_rounded,
          'user',
        ),
        const SizedBox(height: 16),
        _buildAccountTypeCard(
          AppLocalizations.of(context)!.register_real_estate_developer,
          AppLocalizations.of(context)!.register_developer_desc,
          Icons.apartment_outlined,
          'developer',
        ),
        const SizedBox(height: 16),
        _buildAccountTypeCard(
          AppLocalizations.of(context)!.register_real_estate_broker,
          AppLocalizations.of(context)!.register_broker_desc,
          Icons.handshake_outlined,
          'broker',
        ),
      ],
    );
  }

  Widget _buildAccountTypeCard(
    String title,
    String subtitle,
    IconData icon,
    String type,
  ) {
    final isSelected = _accountType == type;
    return GestureDetector(
      onTap: () => setState(() {
        _accountType = type;
        // Reset current step if switching between user and company types
        if ((_accountType == 'user' && type != 'user') ||
            (_accountType != 'user' && type == 'user')) {
          _currentStep = 0;
        }
      }),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary.withValues(alpha:0.1) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? AppColors.primary : Colors.grey.shade300,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary : Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: isSelected ? Colors.white : Colors.grey.shade600,
                size: 28,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: getBoldStyle(
                      fontSize: FontSize.size16,
                      fontFamily: FontConstant.cairo,
                      color: isSelected
                          ? AppColors.primary
                          : AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: getRegularStyle(
                      fontSize: FontSize.size12,
                      fontFamily: FontConstant.cairo,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            if (isSelected)
              Icon(Icons.check_circle, color: AppColors.primary, size: 24),
          ],
        ),
      ),
    );
  }

  // Continue in next message due to length...
  Widget _buildPersonalInfoStep() {
    return BlocBuilder<LocationsCubit, LocationsState>(
      builder: (context, state) {
        if (state is CountriesLoaded) {
          _countries = state.countries;
        }
        if (state is CitiesLoaded) {
          _cities = state.cities;
        }

        return Column(
          key: const ValueKey('personal'),
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // For user accounts: First Name & Last Name
            // For company accounts: Skip this (company name will be in company info step)
            if (_accountType == 'user') ...[
              Row(
                children: [
                  Expanded(
                    child: AuthTextField(
                      hintText: AppLocalizations.of(
                        context,
                      )!.register_first_name,
                      prefixIcon: Icons.person_outline_rounded,
                      controller: _firstNameController,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: AuthTextField(
                      hintText: AppLocalizations.of(
                        context,
                      )!.register_last_name,
                      prefixIcon: Icons.person_outline_rounded,
                      controller: _lastNameController,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
            ],

            // For company accounts: Show note
            if (_accountType != 'user') ...[
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha:0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.primary.withValues(alpha:0.3)),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.info_outline,
                      color: AppColors.primary,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        AppLocalizations.of(
                          context,
                        )!.register_company_name_note,
                        style: getRegularStyle(
                          fontSize: FontSize.size12,
                          fontFamily: FontConstant.cairo,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
            ],

            // Email
            AuthTextField(
              hintText: AppLocalizations.of(context)!.email_hint_register,
              prefixIcon: Icons.email_outlined,
              isEmail: true,
              controller: _emailController,
            ),
            const SizedBox(height: 16),

            // Country Selection (before phone so user selects country first)
            if (_countries.isNotEmpty)
              GestureDetector(
                onTap: () async {
                  final selectedCountry = await RegisterLocationBottomSheet.showCountryPicker(
                    context,
                    countries: _countries,
                    selectedCountryId: _selectedCountryId,
                  );
                  if (selectedCountry != null && mounted) {
                    setState(() {
                      _selectedCountryId = selectedCountry.id;
                      _selectedCityId = null;
                      _cities = [];
                    });
                    // Load cities for the selected country
                    if (context.mounted) {
                      context.read<LocationsCubit>().getCities(countryId: selectedCountry.id);
                    }
                  }
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade50,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: Row(
                    children: [
                      // Flag Image or Icon
                      if (_selectedCountryId != null)
                        Container(
                          width: 36,
                          height: 26,
                          margin: const EdgeInsetsDirectional.only(end: 12),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(color: AppColors.primary.withValues(alpha: 0.3)),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(5),
                            child: CachedNetworkImage(
                              imageUrl: _countries.firstWhere((c) => c.id == _selectedCountryId).image,
                              fit: BoxFit.cover,
                              placeholder: (context, url) => Container(color: Colors.grey[200]),
                              errorWidget: (context, url, error) => const Icon(Icons.flag, size: 16),
                            ),
                          ),
                        )
                      else
                        Icon(Icons.location_on_outlined, color: Colors.grey.shade500, size: 22),
                      if (_selectedCountryId == null) const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          _selectedCountryId != null
                              ? _getLocalizedTitle(
                                  _countries.firstWhere((c) => c.id == _selectedCountryId).titleEn,
                                  _countries.firstWhere((c) => c.id == _selectedCountryId).titleAr,
                                )
                              : AppLocalizations.of(context)!.country_hint,
                          style: TextStyle(
                            fontSize: 15,
                            color: _selectedCountryId != null ? AppColors.textPrimary : Colors.grey.shade500,
                            fontWeight: _selectedCountryId != null ? FontWeight.w500 : FontWeight.normal,
                          ),
                        ),
                      ),
                      Icon(Icons.keyboard_arrow_down_rounded, color: Colors.grey.shade500),
                    ],
                  ),
                ),
              ),
            const SizedBox(height: 16),

            // Phone with auto country code from selected country
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.grey.shade300, width: 1),
              ),
              child: IntlPhoneField(
                key: ValueKey(
                  'phone_${_getCountryCodeFromId(_selectedCountryId)}',
                ), // Force rebuild when country changes
                controller: _phoneController,
                decoration: InputDecoration(
                  hintText: AppLocalizations.of(context)!.phone_hint,
                  hintStyle: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: Colors.grey.shade500,
                  ),
                  filled: true,
                  fillColor: Colors.grey.shade50,
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 16,
                  ),
                ),
                initialCountryCode: _getCountryCodeFromId(_selectedCountryId),
                onChanged: (phone) {
                  // Update phone controller with the number only
                  if (phone.number.isNotEmpty) {
                    _phoneController.text = phone.number;
                  }
                },
                validator: (phone) {
                  if (phone == null || phone.number.isEmpty) {
                    return AppLocalizations.of(context)!.pleaseEnterPhone;
                  }
                  return null;
                },
                showCountryFlag: true,
                showDropdownIcon: true,
                flagsButtonPadding: const EdgeInsets.symmetric(horizontal: 8),
                dropdownIconPosition: IconPosition.trailing,
              ),
            ),
            const SizedBox(height: 16),

            // City Selection
            if (_selectedCountryId != null)
              GestureDetector(
                onTap: () async {
                  final selectedCity = await RegisterLocationBottomSheet.showCityPicker(
                    context,
                    countryId: _selectedCountryId!,
                    selectedCityId: _selectedCityId,
                  );
                  if (selectedCity != null && mounted) {
                    setState(() {
                      _selectedCityId = selectedCity.id;
                      // Add to local cities list if not exists
                      if (!_cities.any((c) => c.id == selectedCity.id)) {
                        _cities.add(selectedCity);
                      }
                    });
                  }
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade50,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: Row(
                    children: [
                      // City Image or Icon
                      if (_selectedCityId != null && _cities.any((c) => c.id == _selectedCityId))
                        Container(
                          width: 36,
                          height: 26,
                          margin: const EdgeInsetsDirectional.only(end: 12),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(color: AppColors.primary.withValues(alpha: 0.3)),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(5),
                            child: CachedNetworkImage(
                              imageUrl: _cities.firstWhere((c) => c.id == _selectedCityId).mobileImage.isNotEmpty
                                  ? _cities.firstWhere((c) => c.id == _selectedCityId).mobileImage
                                  : _cities.firstWhere((c) => c.id == _selectedCityId).webImage,
                              fit: BoxFit.cover,
                              placeholder: (context, url) => Container(color: Colors.grey[200]),
                              errorWidget: (context, url, error) => const Icon(Icons.location_city, size: 16),
                            ),
                          ),
                        )
                      else
                        Icon(Icons.location_city_outlined, color: Colors.grey.shade500, size: 22),
                      if (_selectedCityId == null || !_cities.any((c) => c.id == _selectedCityId)) const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          _selectedCityId != null && _cities.any((c) => c.id == _selectedCityId)
                              ? _getLocalizedTitle(
                                  _cities.firstWhere((c) => c.id == _selectedCityId).titleEn,
                                  _cities.firstWhere((c) => c.id == _selectedCityId).titleAr,
                                )
                              : AppLocalizations.of(context)!.register_city,
                          style: TextStyle(
                            fontSize: 15,
                            color: _selectedCityId != null ? AppColors.textPrimary : Colors.grey.shade500,
                            fontWeight: _selectedCityId != null ? FontWeight.w500 : FontWeight.normal,
                          ),
                        ),
                      ),
                      Icon(Icons.keyboard_arrow_down_rounded, color: Colors.grey.shade500),
                    ],
                  ),
                ),
              ),
            const SizedBox(height: 16),

            // Gender
            Text(
              AppLocalizations.of(context)!.gender_label,
              style: getMediumStyle(
                fontSize: FontSize.size14,
                fontFamily: FontConstant.cairo,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: _buildGenderCard(
                    AppLocalizations.of(context)!.gender_male,
                    Icons.male,
                    'male',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildGenderCard(
                    AppLocalizations.of(context)!.gender_female,
                    Icons.female,
                    'female',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Birth Date
            GestureDetector(
              onTap: _selectBirthDate,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 18,
                ),
                decoration: BoxDecoration(
                  color: Colors.grey.shade50,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.calendar_today_outlined,
                      color: Colors.grey.shade500,
                      size: 22,
                    ),
                    const SizedBox(width: 16),
                    Text(
                      _birthDate == null
                          ? AppLocalizations.of(context)!.birth_date_hint
                          : DateFormat('yyyy/MM/dd').format(_birthDate!),
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: _birthDate == null
                            ? Colors.grey.shade500
                            : Colors.black87,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Profile Image (Optional) - Only for user accounts
            if (_accountType == 'user')
              _buildImagePicker(
                AppLocalizations.of(context)!.register_profile_image,
                AppLocalizations.of(context)!.register_choose_profile_image,
                _profileImage,
                (file) => setState(() => _profileImage = file),
              ),
          ],
        );
      },
    );
  }

  Widget _buildCompanyInfoStep() {
    return Column(
      key: const ValueKey('company'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Company Name (English)
        AuthTextField(
          hintText: AppLocalizations.of(context)!.register_company_name_english,
          prefixIcon: Icons.business_outlined,
          controller: _companyNameEnController,
        ),
        const SizedBox(height: 16),

        // Company Name (Arabic)
        AuthTextField(
          hintText: AppLocalizations.of(context)!.register_company_name_arabic,
          prefixIcon: Icons.business_outlined,
          controller: _companyNameArController,
        ),
        const SizedBox(height: 16),

        // Company Email
        AuthTextField(
          hintText: AppLocalizations.of(context)!.register_company_email,
          prefixIcon: Icons.email_outlined,
          isEmail: true,
          controller: _companyEmailController,
        ),
        const SizedBox(height: 16),

        // Company Phone
        AuthTextField(
          hintText: AppLocalizations.of(context)!.register_company_phone,
          prefixIcon: Icons.phone_outlined,
          controller: _companyPhoneController,
        ),

        // Company Zip Code
        // AuthTextField(
        //   hintText: 'الرمز البريدي للشركة (اختياري)',
        //   prefixIcon: Icons.markunread_mailbox_outlined,
        //   controller: _companyZipCodeController,
        // ),
        const SizedBox(height: 16),

        // Company Bio (English)
        AuthTextField(
          hintText: AppLocalizations.of(context)!.register_company_bio_english,
          prefixIcon: Icons.description_outlined,
          maxLines: 4,
          controller: _companyBioEnController,
        ),
        const SizedBox(height: 16),

        // Company Bio (Arabic)
        AuthTextField(
          hintText: AppLocalizations.of(context)!.register_company_bio_arabic,
          prefixIcon: Icons.description_outlined,
          maxLines: 4,
          controller: _companyBioArController,
        ),
        const SizedBox(height: 16),

        // Company Logo
        _buildImagePicker(
          AppLocalizations.of(context)!.register_company_logo,
          AppLocalizations.of(context)!.register_choose_company_logo,
          _companyLogo,
          (file) => setState(() => _companyLogo = file),
        ),
      ],
    );
  }

  Widget _buildSecurityStep() {
    return Column(
      key: const ValueKey('security'),
      children: [
        AuthTextField(
          hintText: AppLocalizations.of(context)!.password_hint,
          prefixIcon: Icons.lock_outline_rounded,
          isPassword: true,
          controller: _passwordController,
          onChanged: (_) => setState(() {}),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return AppLocalizations.of(context)!.validation_enter_password;
            }
            if (value.length < 8) {
              return AppLocalizations.of(context)!.validation_password_length;
            }
            return null;
          },
        ),
        const SizedBox(height: 16),
        AuthTextField(
          hintText: AppLocalizations.of(context)!.confirm_password_hint,
          prefixIcon: Icons.lock_outline_rounded,
          isPassword: true,
          controller: _confirmPasswordController,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return AppLocalizations.of(context)!.validation_confirm_password;
            }
            if (value != _passwordController.text) {
              return AppLocalizations.of(context)!.validation_password_mismatch;
            }
            return null;
          },
        ),
        const SizedBox(height: 16),
        _buildPasswordStrength(),
      ],
    );
  }

  Widget _buildPasswordStrength() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.lightGray),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppLocalizations.of(context)!.password_requirements,
            style: getMediumStyle(
              fontSize: FontSize.size13,
              fontFamily: FontConstant.cairo,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          _buildRequirement(
            AppLocalizations.of(context)!.password_req_length,
            _passwordController.text.length >= 8,
          ),
          _buildRequirement(
            AppLocalizations.of(context)!.password_req_uppercase,
            _passwordController.text.contains(RegExp(r'[A-Z]')),
          ),
          _buildRequirement(
            AppLocalizations.of(context)!.password_req_number,
            _passwordController.text.contains(RegExp(r'[0-9]')),
          ),
          _buildRequirement(
            AppLocalizations.of(context)!.password_req_special,
            _passwordController.text.contains(
              RegExp(r'[!@#$%^&*(),.?":{}|<>]'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRequirement(String text, bool isMet) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              color: isMet ? AppColors.green : Colors.transparent,
              shape: BoxShape.circle,
              border: Border.all(
                color: isMet ? AppColors.green : AppColors.textSecondary,
                width: 2,
              ),
            ),
            child: isMet
                ? const Icon(Icons.check, size: 12, color: Colors.white)
                : null,
          ),
          const SizedBox(width: 10),
          Text(
            text,
            style: getRegularStyle(
              fontSize: FontSize.size12,
              fontFamily: FontConstant.cairo,
              color: isMet ? AppColors.green : AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGenderCard(String title, IconData icon, String gender) {
    final isSelected = _gender == gender;
    return GestureDetector(
      onTap: () => setState(() => _gender = gender),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary.withValues(alpha:0.1) : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected ? AppColors.primary : Colors.grey.shade300,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: isSelected ? AppColors.primary : Colors.grey.shade600,
              size: 32,
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: getMediumStyle(
                fontSize: FontSize.size13,
                fontFamily: FontConstant.cairo,
                color: isSelected ? AppColors.primary : AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImagePicker(
    String title,
    String hint,
    File? image,
    Function(File?) onImagePicked,
  ) {
    return GestureDetector(
      onTap: () async {
        try {
          final ImagePicker picker = ImagePicker();
          final XFile? pickedFile = await picker.pickImage(
            source: ImageSource.gallery,
            maxWidth: 1024, // Limit width to 1024px
            maxHeight: 1024, // Limit height to 1024px
            imageQuality: 85, // Compress to 85% quality
          );
          if (pickedFile != null) {
            onImagePicked(File(pickedFile.path));
          }
        } catch (e) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  AppLocalizations.of(context)!.register_image_picker_error,
                  style: getRegularStyle(
                    fontSize: FontSize.size14,
                    fontFamily: FontConstant.cairo,
                    color: Colors.white,
                  ),
                ),
                backgroundColor: AppColors.errorRed,
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            );
          }
        }
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: image == null ? Colors.grey.shade300 : AppColors.primary,
            width: image == null ? 1 : 2,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (image != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.file(
                  image,
                  height: 100,
                  width: 100,
                  fit: BoxFit.cover,
                ),
              )
            else
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.grey.shade300, width: 2),
                ),
                child: Icon(
                  Icons.add_photo_alternate_outlined,
                  size: 36,
                  color: Colors.grey.shade600,
                ),
              ),
            const SizedBox(height: 12),
            Text(
              title,
              style: getBoldStyle(
                fontSize: FontSize.size14,
                fontFamily: FontConstant.cairo,
                color: image == null
                    ? AppColors.textSecondary
                    : AppColors.primary,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              image == null
                  ? hint
                  : AppLocalizations.of(context)!.register_image_selected,
              style: getRegularStyle(
                fontSize: FontSize.size12,
                fontFamily: FontConstant.cairo,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _selectBirthDate() async {
    // User must be at least 18 years old
    final maxDate = DateTime.now().subtract(const Duration(days: 365 * 18));
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: maxDate,
      firstDate: DateTime(1950),
      lastDate: maxDate,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(primary: AppColors.primary),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() => _birthDate = picked);
    }
  }

  Widget _buildTermsCheckbox() {
    return GestureDetector(
      onTap: () => setState(() => _agreeToTerms = !_agreeToTerms),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _agreeToTerms ? AppColors.primary : AppColors.lightGray,
          ),
        ),
        child: Row(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: _agreeToTerms ? AppColors.primary : Colors.white,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(
                  color: _agreeToTerms
                      ? AppColors.primary
                      : AppColors.textSecondary,
                  width: 2,
                ),
              ),
              child: _agreeToTerms
                  ? const Icon(Icons.check, size: 16, color: Colors.white)
                  : null,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: RichText(
                text: TextSpan(
                  text: AppLocalizations.of(context)!.agree_to,
                  style: getRegularStyle(
                    fontSize: FontSize.size13,
                    fontFamily: FontConstant.cairo,
                    color: AppColors.textSecondary,
                  ),
                  children: [
                    TextSpan(
                      text: AppLocalizations.of(context)!.terms_and_conditions,
                      style: getMediumStyle(
                        fontSize: FontSize.size13,
                        fontFamily: FontConstant.cairo,
                        color: AppColors.primary,
                      ),
                    ),
                    TextSpan(text: AppLocalizations.of(context)!.and),
                    TextSpan(
                      text: AppLocalizations.of(context)!.privacy_policy,
                      style: getMediumStyle(
                        fontSize: FontSize.size13,
                        fontFamily: FontConstant.cairo,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
