// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:intl_phone_field/intl_phone_field.dart';
// import '../../../../core/utils/theme/app_colors.dart';
// import '../../../../core/utils/constant/styles_manger.dart';
// import '../../../../core/utils/constant/font_manger.dart';
// import '../../../../generated/app_localizations.dart';
// import '../widgets/auth_header_widget.dart';
// import '../widgets/auth_text_field.dart';
// import '../widgets/auth_button.dart';
// import 'otp_verification_page.dart';

// class RegisterPage extends StatefulWidget {
//   const RegisterPage({super.key});

//   @override
//   State<RegisterPage> createState() => _RegisterPageState();
// }

// class _RegisterPageState extends State<RegisterPage>
//     with SingleTickerProviderStateMixin {
//   final _formKey = GlobalKey<FormState>();
//   final _nameController = TextEditingController();
//   final _emailController = TextEditingController();
//   final _phoneController = TextEditingController();
//   final _passwordController = TextEditingController();
//   final _confirmPasswordController = TextEditingController();
//   final _companyNameController = TextEditingController();
  
//   bool _isLoading = false;
//   bool _agreeToTerms = false;
//   int _currentStep = 0;
  
//   // Account Type: 'individual' or 'company'
//   String _accountType = 'individual';
  
//   // Gender: 'male' or 'female'
//   String? _gender;
  
//   // Birth Date
//   DateTime? _birthDate;
  
//   // Company Type: 'developer' or 'broker'
//   String? _companyType;
  
//   // Company Logo (placeholder - will be implemented with image_picker)
//   String? _companyLogoPath;
  
//   // Country Selection
//   String? _selectedCountry;

//   late AnimationController _animationController;
//   late Animation<double> _fadeAnimation;
//   late Animation<Offset> _slideAnimation;

//   @override
//   void initState() {
//     super.initState();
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

//   @override
//   void dispose() {
//     _animationController.dispose();
//     _nameController.dispose();
//     _emailController.dispose();
//     _phoneController.dispose();
//     _passwordController.dispose();
//     _confirmPasswordController.dispose();
//     _companyNameController.dispose();
//     super.dispose();
//   }

//   void _handleRegister() async {
//     if (_formKey.currentState!.validate() && _agreeToTerms) {
//       setState(() => _isLoading = true);
//       await Future.delayed(const Duration(seconds: 2));
//       setState(() => _isLoading = false);

//       if (mounted) {
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (_) => OtpVerificationPage(
//               phoneNumber: _phoneController.text,
//             ),
//           ),
//         );
//       }
//     } else if (!_agreeToTerms) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text(
//             AppLocalizations.of(context)!.error_agree_terms,
//             style: getRegularStyle(
//               fontSize: FontSize.size14,
//               fontFamily: FontConstant.cairo,
//               color: Colors.white,
//             ),
//           ),
//           backgroundColor: AppColors.errorRed,
//           behavior: SnackBarBehavior.floating,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(12),
//           ),
//         ),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             // Header
//             AuthHeaderWidget(
//               subtitle: AppLocalizations.of(context)!.auth_subtitle_register,
//             ),

//             // Registration Form
//             FadeTransition(
//               opacity: _fadeAnimation,
//               child: SlideTransition(
//                 position: _slideAnimation,
//                 child: Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 24),
//                   child: Form(
//                     key: _formKey,
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         // Title
//                         Center(
//                           child: Text(
//                             AppLocalizations.of(context)!.register_title,
//                             style: getBoldStyle(
//                               fontSize: FontSize.size24,
//                               fontFamily: FontConstant.cairo,
//                               color: AppColors.textPrimary,
//                             ),
//                           ),
//                         ),
//                         const SizedBox(height: 8),
//                         Center(
//                           child: Text(
//                             AppLocalizations.of(context)!.register_subtitle,
//                             style: getRegularStyle(
//                               fontSize: FontSize.size14,
//                               fontFamily: FontConstant.cairo,
//                               color: AppColors.textSecondary,
//                             ),
//                           ),
//                         ),
//                         const SizedBox(height: 24),

//                         // Progress Steps
//                         _buildProgressSteps(),
//                         const SizedBox(height: 24),

//                         // Step Content
//                         AnimatedSwitcher(
//                           duration: const Duration(milliseconds: 300),
//                           child: _currentStep == 0
//                               ? _buildAccountTypeStep()
//                               : _currentStep == 1
//                                   ? _buildPersonalInfoStep()
//                                   : _buildSecurityStep(),
//                         ),

//                         const SizedBox(height: 24),

//                         // Navigation Buttons
//                         if (_currentStep < 2)
//                           Row(
//                             children: [
//                               if (_currentStep > 0)
//                                 Expanded(
//                                   child: AuthButton(
//                                     text: AppLocalizations.of(context)!.back_button,
//                                     isPrimary: false,
//                                     icon: Icons.arrow_back_rounded,
//                                     onPressed: () {
//                                       setState(() => _currentStep--);
//                                     },
//                                   ),
//                                 ),
//                               if (_currentStep > 0) const SizedBox(width: 16),
//                               Expanded(
//                                 child: AuthButton(
//                                   text: AppLocalizations.of(context)!.next_button,
//                                   icon: Icons.arrow_forward_rounded,
//                                   onPressed: _validateAndNext,
//                                 ),
//                               ),
//                             ],
//                           )
//                         else
//                           Column(
//                             children: [
//                               // Terms & Conditions
//                               _buildTermsCheckbox(),
//                               const SizedBox(height: 20),

//                               Row(
//                                 children: [
//                                   // Back Button
//                                   Expanded(
//                                     child: AuthButton(
//                                       text: AppLocalizations.of(context)!.back_button,
//                                       isPrimary: false,
//                                       icon: Icons.arrow_back_rounded,
//                                       onPressed: () {
//                                         setState(() => _currentStep = 1);
//                                       },
//                                     ),
//                                   ),
//                                   const SizedBox(width: 16),
//                                   // Register Button
//                                   Expanded(
//                                     child: AuthButton(
//                                       text: AppLocalizations.of(context)!.register_button,
//                                       onPressed: _handleRegister,
//                                       isLoading: _isLoading,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ],
//                           ),

//                         const SizedBox(height: 24),

//                         // Already have account
//                         Center(
//                           child: GestureDetector(
//                             onTap: () => Navigator.pop(context),
//                             child: RichText(
//                               text: TextSpan(
//                                 text: AppLocalizations.of(context)!.already_have_account,
//                                 style: getRegularStyle(
//                                   fontSize: FontSize.size14,
//                                   fontFamily: FontConstant.cairo,
//                                   color: AppColors.textSecondary,
//                                 ),
//                                 children: [
//                                   TextSpan(
//                                     text: AppLocalizations.of(context)!.login_link,
//                                     style: getMediumStyle(
//                                       fontSize: FontSize.size14,
//                                       fontFamily: FontConstant.cairo,
//                                       color: AppColors.primary,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ),
//                         const SizedBox(height: 32),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildProgressSteps() {
//     return Row(
//       children: [
//         _buildStepIndicator(0, AppLocalizations.of(context)!.account_type_step, Icons.account_circle_outlined),
//         Expanded(
//           child: Container(
//             height: 3,
//             margin: const EdgeInsets.symmetric(horizontal: 4),
//             decoration: BoxDecoration(
//               color: _currentStep >= 1 ? AppColors.primary : AppColors.lightGray,
//               borderRadius: BorderRadius.circular(2),
//             ),
//           ),
//         ),
//         _buildStepIndicator(1, AppLocalizations.of(context)!.personal_info_step, Icons.person_outline_rounded),
//         Expanded(
//           child: Container(
//             height: 3,
//             margin: const EdgeInsets.symmetric(horizontal: 4),
//             decoration: BoxDecoration(
//               color: _currentStep >= 2 ? AppColors.primary : AppColors.lightGray,
//               borderRadius: BorderRadius.circular(2),
//             ),
//           ),
//         ),
//         _buildStepIndicator(2, AppLocalizations.of(context)!.security_step, Icons.lock_outline_rounded),
//       ],
//     );
//   }

//   Widget _buildStepIndicator(int step, String label, IconData icon) {
//     final isActive = _currentStep >= step;
//     return Column(
//       children: [
//         AnimatedContainer(
//           duration: const Duration(milliseconds: 300),
//           width: 44,
//           height: 44,
//           decoration: BoxDecoration(
//             color: isActive ? AppColors.primary : Colors.white,
//             shape: BoxShape.circle,
//             border: Border.all(
//               color: isActive ? AppColors.primary : AppColors.lightGray,
//               width: 2,
//             ),
//             boxShadow: isActive
//                 ? [
//                     BoxShadow(
//                       color: AppColors.primary.withValues(alpha:0.3),
//                       blurRadius: 10,
//                       offset: const Offset(0, 4),
//                     ),
//                   ]
//                 : null,
//           ),
//           child: Icon(
//             icon,
//             color: isActive ? Colors.white : AppColors.textSecondary,
//             size: 20,
//           ),
//         ),
//         const SizedBox(height: 6),
//         Text(
//           label,
//           style: getMediumStyle(
//             fontSize: FontSize.size10,
//             fontFamily: FontConstant.cairo,
//             color: isActive ? AppColors.primary : AppColors.textSecondary,
//           ),
//         ),
//       ],
//     );
//   }

//   void _validateAndNext() {
//     if (_currentStep == 0) {
//       // Validate account type step
//       if (_accountType == 'company' && _companyType == null) {
//         _showError(AppLocalizations.of(context)!.error_select_company_type);
//         return;
//       }
//       setState(() => _currentStep = 1);
//     } else if (_currentStep == 1) {
//       // Validate personal info step
//       if (_nameController.text.isEmpty ||
//           _emailController.text.isEmpty ||
//           _phoneController.text.isEmpty) {
//         _showError(AppLocalizations.of(context)!.error_fill_all_fields);
//         return;
//       }
//       if (_selectedCountry == null) {
//         _showError(AppLocalizations.of(context)!.error_select_country);
//         return;
//       }
//       if (_gender == null) {
//         _showError(AppLocalizations.of(context)!.error_select_gender);
//         return;
//       }
//       if (_birthDate == null) {
//         _showError(AppLocalizations.of(context)!.error_select_birth_date);
//         return;
//       }
//       if (_accountType == 'company' && _companyNameController.text.isEmpty) {
//         _showError(AppLocalizations.of(context)!.error_enter_company_name);
//         return;
//       }
//       setState(() => _currentStep = 2);
//     }
//   }

//   void _showError(String message) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text(
//           message,
//           style: getRegularStyle(
//             fontSize: FontSize.size14,
//             fontFamily: FontConstant.cairo,
//             color: Colors.white,
//           ),
//         ),
//         backgroundColor: AppColors.errorRed,
//         behavior: SnackBarBehavior.floating,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(12),
//         ),
//       ),
//     );
//   }

//   Widget _buildAccountTypeStep() {
//     return Column(
//       key: const ValueKey('account_type'),
//       children: [
//         // Account Type Selection
//         _buildAccountTypeCard(
//           AppLocalizations.of(context)!.account_type_individual,
//           AppLocalizations.of(context)!.account_type_individual_desc,
//           Icons.person_outline_rounded,
//           'individual',
//         ),
//         const SizedBox(height: 16),
//         _buildAccountTypeCard(
//           AppLocalizations.of(context)!.account_type_company,
//           AppLocalizations.of(context)!.account_type_company_desc,
//           Icons.business_outlined,
//           'company',
//         ),
        
//         // Company Type Selection (if company is selected)
//         if (_accountType == 'company') ...[
//           const SizedBox(height: 24),
//           Text(
//             AppLocalizations.of(context)!.company_type_title,
//             style: getBoldStyle(
//               fontSize: FontSize.size16,
//               fontFamily: FontConstant.cairo,
//               color: AppColors.textPrimary,
//             ),
//           ),
//           const SizedBox(height: 12),
//           Row(
//             children: [
//               Expanded(
//                 child: _buildCompanyTypeCard(
//                   AppLocalizations.of(context)!.company_type_developer,
//                   Icons.apartment_outlined,
//                   'developer',
//                 ),
//               ),
//               const SizedBox(width: 12),
//               Expanded(
//                 child: _buildCompanyTypeCard(
//                   AppLocalizations.of(context)!.company_type_broker,
//                   Icons.handshake_outlined,
//                   'broker',
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ],
//     );
//   }

//   Widget _buildAccountTypeCard(
//     String title,
//     String subtitle,
//     IconData icon,
//     String type,
//   ) {
//     final isSelected = _accountType == type;
//     return GestureDetector(
//       onTap: () => setState(() => _accountType = type),
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 300),
//         padding: const EdgeInsets.all(20),
//         decoration: BoxDecoration(
//           color: isSelected ? AppColors.primary.withValues(alpha:0.1) : Colors.white,
//           borderRadius: BorderRadius.circular(16),
//           border: Border.all(
//             color: isSelected ? AppColors.primary : Colors.grey.shade300,
//             width: isSelected ? 2 : 1,
//           ),
//         ),
//         child: Row(
//           children: [
//             Container(
//               padding: const EdgeInsets.all(12),
//               decoration: BoxDecoration(
//                 color: isSelected
//                     ? AppColors.primary
//                     : Colors.grey.shade100,
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               child: Icon(
//                 icon,
//                 color: isSelected ? Colors.white : Colors.grey.shade600,
//                 size: 28,
//               ),
//             ),
//             const SizedBox(width: 16),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     title,
//                     style: getBoldStyle(
//                       fontSize: FontSize.size16,
//                       fontFamily: FontConstant.cairo,
//                       color: isSelected
//                           ? AppColors.primary
//                           : AppColors.textPrimary,
//                     ),
//                   ),
//                   const SizedBox(height: 4),
//                   Text(
//                     subtitle,
//                     style: getRegularStyle(
//                       fontSize: FontSize.size12,
//                       fontFamily: FontConstant.cairo,
//                       color: AppColors.textSecondary,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             if (isSelected)
//               Icon(
//                 Icons.check_circle,
//                 color: AppColors.primary,
//                 size: 24,
//               ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildCompanyTypeCard(
//     String title,
//     IconData icon,
//     String type,
//   ) {
//     final isSelected = _companyType == type;
//     return GestureDetector(
//       onTap: () => setState(() => _companyType = type),
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 300),
//         padding: const EdgeInsets.all(16),
//         decoration: BoxDecoration(
//           color: isSelected ? AppColors.primary.withValues(alpha:0.1) : Colors.white,
//           borderRadius: BorderRadius.circular(14),
//           border: Border.all(
//             color: isSelected ? AppColors.primary : Colors.grey.shade300,
//             width: isSelected ? 2 : 1,
//           ),
//         ),
//         child: Column(
//           children: [
//             Icon(
//               icon,
//               color: isSelected ? AppColors.primary : Colors.grey.shade600,
//               size: 32,
//             ),
//             const SizedBox(height: 8),
//             Text(
//               title,
//               textAlign: TextAlign.center,
//               style: getMediumStyle(
//                 fontSize: FontSize.size13,
//                 fontFamily: FontConstant.cairo,
//                 color: isSelected ? AppColors.primary : AppColors.textPrimary,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildPersonalInfoStep() {
//     return Column(
//       key: const ValueKey('personal'),
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         // Name
//         AuthTextField(
//           hintText: AppLocalizations.of(context)!.full_name_hint,
//           prefixIcon: Icons.person_outline_rounded,
//           controller: _nameController,
//         ),
//         const SizedBox(height: 16),
        
//         // Email
//         AuthTextField(
//           hintText: AppLocalizations.of(context)!.email_hint,
//           prefixIcon: Icons.email_outlined,
//           isEmail: true,
//           controller: _emailController,
//         ),
//         const SizedBox(height: 16),
        
//         // Country Selection
//         Container(
//           padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
//           decoration: BoxDecoration(
//             color: Colors.grey.shade50,
//             borderRadius: BorderRadius.circular(14),
//             border: Border.all(color: Colors.grey.shade300),
//           ),
//           child: DropdownButtonHideUnderline(
//             child: DropdownButton<String>(
//               value: _selectedCountry,
//               hint: Row(
//                 children: [
//                   Icon(Icons.location_on_outlined, color: Colors.grey.shade500, size: 22),
//                   const SizedBox(width: 12),
//                   Text(
//                     AppLocalizations.of(context)!.country_hint,
//                     style: TextStyle(
//                       fontSize: 15,
//                       fontWeight: FontWeight.w400,
//                       color: Colors.grey.shade500,
//                     ),
//                   ),
//                 ],
//               ),
//               isExpanded: true,
//               items: [
//                 DropdownMenuItem(
//                   value: 'EG',
//                   child: Row(
//                     children: [
//                       Text('🇪🇬', style: TextStyle(fontSize: 20)),
//                       SizedBox(width: 12),
//                       Text(AppLocalizations.of(context)!.country_egypt),
//                     ],
//                   ),
//                 ),
//                 DropdownMenuItem(
//                   value: 'SA',
//                   child: Row(
//                     children: [
//                       Text('🇸🇦', style: TextStyle(fontSize: 20)),
//                       SizedBox(width: 12),
//                       Text(AppLocalizations.of(context)!.country_saudi),
//                     ],
//                   ),
//                 ),
//                 DropdownMenuItem(
//                   value: 'AE',
//                   child: Row(
//                     children: [
//                       Text('🇦🇪', style: TextStyle(fontSize: 20)),
//                       SizedBox(width: 12),
//                       Text(AppLocalizations.of(context)!.country_uae),
//                     ],
//                   ),
//                 ),
//                 DropdownMenuItem(
//                   value: 'KW',
//                   child: Row(
//                     children: [
//                       Text('🇰🇼', style: TextStyle(fontSize: 20)),
//                       SizedBox(width: 12),
//                       Text(AppLocalizations.of(context)!.country_kuwait),
//                     ],
//                   ),
//                 ),
//                 DropdownMenuItem(
//                   value: 'OM',
//                   child: Row(
//                     children: [
//                       Text('🇴🇲', style: TextStyle(fontSize: 20)),
//                       SizedBox(width: 12),
//                       Text(AppLocalizations.of(context)!.country_oman),
//                     ],
//                   ),
//                 ),
//               ],
//               onChanged: (value) {
//                 setState(() => _selectedCountry = value);
//               },
//               style: const TextStyle(
//                 fontSize: 15,
//                 fontWeight: FontWeight.w500,
//                 color: Colors.black87,
//               ),
//               icon: Icon(Icons.arrow_drop_down, color: Colors.grey.shade600),
//             ),
//           ),
//         ),
//         const SizedBox(height: 16),
        
//         // Phone with Country Code
//         IntlPhoneField(
//           controller: _phoneController,
//           decoration: InputDecoration(
//             hintText: AppLocalizations.of(context)!.phone_hint,
//             hintStyle: TextStyle(
//               fontSize: 14,
//               fontWeight: FontWeight.w400,
//               color: Colors.grey.shade500,
//             ),
//             filled: true,
//             fillColor: Colors.grey.shade50,
//             contentPadding: const EdgeInsets.symmetric(
//               horizontal: 20,
//               vertical: 18,
//             ),
//             border: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(14),
//               borderSide: BorderSide(
//                 color: Colors.grey.shade300,
//                 width: 1,
//               ),
//             ),
//             enabledBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(14),
//               borderSide: BorderSide(
//                 color: Colors.grey.shade300,
//                 width: 1,
//               ),
//             ),
//             focusedBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(14),
//               borderSide: BorderSide(
//                 color: Theme.of(context).primaryColor,
//                 width: 1.5,
//               ),
//             ),
//           ),
//           initialCountryCode: 'EG',
//           dropdownTextStyle: const TextStyle(
//             fontSize: 15,
//             fontWeight: FontWeight.w500,
//             color: Colors.black87,
//           ),
//           style: const TextStyle(
//             fontSize: 15,
//             fontWeight: FontWeight.w500,
//             color: Colors.black87,
//           ),
//           onChanged: (phone) {
//             // Phone number changed
//           },
//         ),
        
//         // Gender and Birth Date for both types
//         const SizedBox(height: 16),
//         // Gender Selection
//         Text(
//           AppLocalizations.of(context)!.gender_label,
//           style: getMediumStyle(
//             fontSize: FontSize.size14,
//             fontFamily: FontConstant.cairo,
//             color: AppColors.textPrimary,
//           ),
//         ),
//         const SizedBox(height: 8),
//         Row(
//           children: [
//             Expanded(
//               child: _buildGenderCard(AppLocalizations.of(context)!.gender_male, Icons.male, 'male'),
//             ),
//             const SizedBox(width: 12),
//             Expanded(
//               child: _buildGenderCard(AppLocalizations.of(context)!.gender_female, Icons.female, 'female'),
//             ),
//           ],
//         ),
//         const SizedBox(height: 16),
        
//         // Birth Date
//         GestureDetector(
//           onTap: _selectBirthDate,
//           child: Container(
//             padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
//             decoration: BoxDecoration(
//               color: Colors.grey.shade50,
//               borderRadius: BorderRadius.circular(14),
//               border: Border.all(color: Colors.grey.shade300),
//             ),
//             child: Row(
//               children: [
//                 Icon(
//                   Icons.calendar_today_outlined,
//                   color: Colors.grey.shade500,
//                   size: 22,
//                 ),
//                 const SizedBox(width: 16),
//                 Text(
//                   _birthDate == null
//                       ? AppLocalizations.of(context)!.birth_date_hint
//                       : DateFormat('yyyy/MM/dd').format(_birthDate!),
//                   style: TextStyle(
//                     fontSize: 15,
//                     fontWeight: FontWeight.w500,
//                     color: _birthDate == null
//                         ? Colors.grey.shade500
//                         : Colors.black87,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
        
//         // Company-specific fields
//         if (_accountType == 'company') ...[
//           const SizedBox(height: 16),
//           // Company Name
//           AuthTextField(
//             hintText: AppLocalizations.of(context)!.company_name_hint,
//             prefixIcon: Icons.business_outlined,
//             controller: _companyNameController,
//           ),
//           const SizedBox(height: 16),
          
//           // Company Logo
//           GestureDetector(
//             onTap: _pickCompanyLogo,
//             child: Container(
//               width: double.infinity,
//               padding: const EdgeInsets.all(16),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(14),
//                 border: Border.all(
//                   color: _companyLogoPath == null
//                       ? AppColors.primary
//                       : AppColors.primary,
//                   width: 2,
//                 ),
//               ),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Container(
//                     width: 80,
//                     height: 80,
//                     decoration: BoxDecoration(
//                       color: _companyLogoPath == null
//                           ? Colors.white
//                           : AppColors.primary.withValues(alpha:0.1),
//                       shape: BoxShape.circle,
//                       border: Border.all(
//                         color: AppColors.primary,
//                         width: 2,
//                       ),
//                     ),
//                     child: Icon(
//                       _companyLogoPath == null
//                           ? Icons.add_photo_alternate_outlined
//                           : Icons.check_rounded,
//                       size: 36,
//                       color: AppColors.primary,
//                     ),
//                   ),
//                   const SizedBox(height: 12),
//                   Text(
//                     AppLocalizations.of(context)!.company_logo_title,
//                     style: getBoldStyle(
//                       fontSize: FontSize.size14,
//                       fontFamily: FontConstant.cairo,
//                       color: AppColors.primary,
//                     ),
//                   ),
//                   const SizedBox(height: 4),
//                   Text(
//                     _companyLogoPath == null
//                         ? AppLocalizations.of(context)!.company_logo_hint
//                         : AppLocalizations.of(context)!.company_logo_selected,
//                     style: getRegularStyle(
//                       fontSize: FontSize.size12,
//                       fontFamily: FontConstant.cairo,
//                       color: AppColors.primary,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ],
//     );
//   }

//   Widget _buildGenderCard(String title, IconData icon, String gender) {
//     final isSelected = _gender == gender;
//     return GestureDetector(
//       onTap: () => setState(() => _gender = gender),
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 300),
//         padding: const EdgeInsets.symmetric(vertical: 16),
//         decoration: BoxDecoration(
//           color: isSelected ? AppColors.primary.withValues(alpha:0.1) : Colors.white,
//           borderRadius: BorderRadius.circular(14),
//           border: Border.all(
//             color: isSelected ? AppColors.primary : Colors.grey.shade300,
//             width: isSelected ? 2 : 1,
//           ),
//         ),
//         child: Column(
//           children: [
//             Icon(
//               icon,
//               color: isSelected ? AppColors.primary : Colors.grey.shade600,
//               size: 32,
//             ),
//             const SizedBox(height: 8),
//             Text(
//               title,
//               style: getMediumStyle(
//                 fontSize: FontSize.size13,
//                 fontFamily: FontConstant.cairo,
//                 color: isSelected ? AppColors.primary : AppColors.textPrimary,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Future<void> _selectBirthDate() async {
//     final DateTime? picked = await showDatePicker(
//       context: context,
//       initialDate: DateTime.now().subtract(const Duration(days: 365 * 18)),
//       firstDate: DateTime(1950),
//       lastDate: DateTime.now(),
//       builder: (context, child) {
//         return Theme(
//           data: Theme.of(context).copyWith(
//             colorScheme: ColorScheme.light(
//               primary: AppColors.primary,
//             ),
//           ),
//           child: child!,
//         );
//       },
//     );
//     if (picked != null) {
//       setState(() => _birthDate = picked);
//     }
//   }

//   Future<void> _pickCompanyLogo() async {
//     // TODO: Implement image picker
//     // For now, just show a placeholder
//     setState(() => _companyLogoPath = 'placeholder');
    
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text(
//           AppLocalizations.of(context)!.company_logo_placeholder,
//           style: getRegularStyle(
//             fontSize: FontSize.size14,
//             fontFamily: FontConstant.cairo,
//             color: Colors.white,
//           ),
//         ),
//         backgroundColor: AppColors.primary,
//         behavior: SnackBarBehavior.floating,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(12),
//         ),
//       ),
//     );
//   }

//   Widget _buildSecurityStep() {
//     return Column(
//       key: const ValueKey('security'),
//       children: [
//         AuthTextField(
//           hintText: AppLocalizations.of(context)!.password_hint,
//           prefixIcon: Icons.lock_outline_rounded,
//           isPassword: true,
//           controller: _passwordController,
//           validator: (value) {
//             if (value == null || value.isEmpty) {
//               return AppLocalizations.of(context)!.validation_enter_password;
//             }
//             if (value.length < 8) {
//               return AppLocalizations.of(context)!.validation_password_length;
//             }
//             return null;
//           },
//         ),
//         const SizedBox(height: 16),
//         AuthTextField(
//           hintText: AppLocalizations.of(context)!.confirm_password_hint,
//           prefixIcon: Icons.lock_outline_rounded,
//           isPassword: true,
//           controller: _confirmPasswordController,
//           validator: (value) {
//             if (value == null || value.isEmpty) {
//               return AppLocalizations.of(context)!.validation_confirm_password;
//             }
//             if (value != _passwordController.text) {
//               return AppLocalizations.of(context)!.validation_password_mismatch;
//             }
//             return null;
//           },
//         ),
//         const SizedBox(height: 16),
//         // Password Strength Indicator
//         _buildPasswordStrength(),
//       ],
//     );
//   }

//   Widget _buildPasswordStrength() {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(color: AppColors.lightGray),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             AppLocalizations.of(context)!.password_requirements,
//             style: getMediumStyle(
//               fontSize: FontSize.size13,
//               fontFamily: FontConstant.cairo,
//               color: AppColors.textPrimary,
//             ),
//           ),
//           const SizedBox(height: 12),
//           _buildRequirement(AppLocalizations.of(context)!.password_req_length, _passwordController.text.length >= 8),
//           _buildRequirement(AppLocalizations.of(context)!.password_req_uppercase, _passwordController.text.contains(RegExp(r'[A-Z]'))),
//           _buildRequirement(AppLocalizations.of(context)!.password_req_number, _passwordController.text.contains(RegExp(r'[0-9]'))),
//           _buildRequirement(AppLocalizations.of(context)!.password_req_special, _passwordController.text.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))),
//         ],
//       ),
//     );
//   }

//   Widget _buildRequirement(String text, bool isMet) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4),
//       child: Row(
//         children: [
//           AnimatedContainer(
//             duration: const Duration(milliseconds: 200),
//             width: 20,
//             height: 20,
//             decoration: BoxDecoration(
//               color: isMet ? AppColors.green : Colors.transparent,
//               shape: BoxShape.circle,
//               border: Border.all(
//                 color: isMet ? AppColors.green : AppColors.textSecondary,
//                 width: 2,
//               ),
//             ),
//             child: isMet
//                 ? const Icon(Icons.check, size: 12, color: Colors.white)
//                 : null,
//           ),
//           const SizedBox(width: 10),
//           Text(
//             text,
//             style: getRegularStyle(
//               fontSize: FontSize.size12,
//               fontFamily: FontConstant.cairo,
//               color: isMet ? AppColors.green : AppColors.textSecondary,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildTermsCheckbox() {
//     return GestureDetector(
//       onTap: () => setState(() => _agreeToTerms = !_agreeToTerms),
//       child: Container(
//         padding: const EdgeInsets.all(16),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(16),
//           border: Border.all(
//             color: _agreeToTerms ? AppColors.primary : AppColors.lightGray,
//           ),
//         ),
//         child: Row(
//           children: [
//             AnimatedContainer(
//               duration: const Duration(milliseconds: 200),
//               width: 24,
//               height: 24,
//               decoration: BoxDecoration(
//                 color: _agreeToTerms ? AppColors.primary : Colors.white,
//                 borderRadius: BorderRadius.circular(6),
//                 border: Border.all(
//                   color: _agreeToTerms
//                       ? AppColors.primary
//                       : AppColors.textSecondary,
//                   width: 2,
//                 ),
//               ),
//               child: _agreeToTerms
//                   ? const Icon(Icons.check, size: 16, color: Colors.white)
//                   : null,
//             ),
//             const SizedBox(width: 12),
//             Expanded(
//               child: RichText(
//                 text: TextSpan(
//                   text: AppLocalizations.of(context)!.agree_to,
//                   style: getRegularStyle(
//                     fontSize: FontSize.size13,
//                     fontFamily: FontConstant.cairo,
//                     color: AppColors.textSecondary,
//                   ),
//                   children: [
//                     TextSpan(
//                       text: AppLocalizations.of(context)!.terms_and_conditions,
//                       style: getMediumStyle(
//                         fontSize: FontSize.size13,
//                         fontFamily: FontConstant.cairo,
//                         color: AppColors.primary,
//                       ),
//                     ),
//                     TextSpan(text: AppLocalizations.of(context)!.and),
//                     TextSpan(
//                       text: AppLocalizations.of(context)!.privacy_policy,
//                       style: getMediumStyle(
//                         fontSize: FontSize.size13,
//                         fontFamily: FontConstant.cairo,
//                         color: AppColors.primary,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
