import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/app_colors.dart';
import '../constant/styles_manger.dart';
import '../constant/font_manger.dart';
import '../../../generated/app_localizations.dart';
import '../../network/app_state_service.dart';
import '../../services/service_locator.dart';
import '../../services/lead_management_service.dart';
import 'lead_contact_dialog.dart';
import 'custom_snackbar.dart';

enum LeadType { vendor, property }

class PremiumContactBar extends StatefulWidget {
  final String phone;
  final String email;
  final String whatsapp;
  final String title;
  final int? vendorId;
  final int? propertyId;
  final int? ownerId;
  final String companyName;
  final LeadType leadType;

  const PremiumContactBar({
    super.key,
    required this.phone,
    required this.email,
    required this.whatsapp,
    this.vendorId,
    this.propertyId,
    this.ownerId,
    required this.companyName,
    required this.title ,
    this.leadType = LeadType.vendor,
  });

  @override
  State<PremiumContactBar> createState() => _PremiumContactBarState();
}

class _PremiumContactBarState extends State<PremiumContactBar>
    with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late AnimationController _shimmerController;
  late Animation<double> _pulseAnimation;
  late Animation<double> _shimmerAnimation;

  @override
  void initState() {
    super.initState();
    
    _pulseController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
    _pulseAnimation = Tween<double>(
      begin: 1.0,
      end: 1.02,
    ).animate(CurvedAnimation(
      parent: _pulseController,
      curve: Curves.easeInOut,
    ));
    
    _shimmerController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    );
    _shimmerAnimation = Tween<double>(
      begin: -1.0,
      end: 2.0,
    ).animate(CurvedAnimation(
      parent: _shimmerController,
      curve: Curves.easeInOut,
    ));
    
    _pulseController.repeat(reverse: true);
    _shimmerController.repeat();
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _shimmerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final appStateService = getIt<AppStateService>();
    
    // Hide the contact bar if the owner is the current user
    if (widget.ownerId != null && appStateService.isCurrentUser(widget.ownerId!)) {
      return const SizedBox.shrink();
    }
    
    return AnimatedBuilder(
      animation: _pulseAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: _pulseAnimation.value,
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: AppColors.primary,
                width: 3,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.15),
                  blurRadius: 20,
                  offset: const Offset(0, -8),
                  spreadRadius: 2,
                ),
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 30,
                  offset: const Offset(0, -12),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Premium Header
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppColors.primary.withValues(alpha: 0.1),
                        AppColors.primary.withValues(alpha: 0.05),
                        AppColors.primary.withValues(alpha: 0.1),
                      ],
                    ),
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20),
                    ),
                  ),
                  child: Stack(
                    children: [
                      // Shimmer Effect
                      AnimatedBuilder(
                        animation: _shimmerAnimation,
                        builder: (context, child) {
                          return Positioned.fill(
                            child: Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment(_shimmerAnimation.value - 1, 0),
                                  end: Alignment(_shimmerAnimation.value, 0),
                                  colors: [
                                    Colors.transparent,
                                    Colors.white.withValues(alpha: 0.3),
                                    Colors.transparent,
                                  ],
                                ),
                                borderRadius: const BorderRadius.only(
                                  topLeft: Radius.circular(20),
                                  topRight: Radius.circular(20),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                      // Header Content
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.primary.withValues(alpha: 0.3),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.support_agent,
                              color: AppColors.primary,
                              size: 20,
                            ),
                          ),
                            const SizedBox(width: 12),
                            Text(
                              widget.title.isNotEmpty ? widget.title : (l10n?.contactUs ?? 'تواصل معنا'),
                              style: getBoldStyle(
                                fontFamily: FontConstant.cairo,
                                fontSize: FontSize.size18,
                                color: AppColors.primary,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  
                  // Contact Buttons
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        // Call Button
                        Expanded(
                          child: _buildContactButton(
                            icon: FontAwesomeIcons.phone,
                            label: l10n?.call ?? 'اتصال',
                            gradientColors: [
                              const Color(0xFFE53935),
                              const Color(0xFFC62828),
                            ],
                            onTap: () => _handleContact(ContactType.phone),
                          ),
                        ),
                        
                        const SizedBox(width: 10),
                        
                        // WhatsApp Button
                        Expanded(
                          child: _buildContactButton(
                            icon: FontAwesomeIcons.whatsapp,
                            label: l10n?.whatsapp ?? 'واتساب',
                            gradientColors: [
                              const Color(0xFF4CAF50),
                              const Color(0xFF2E7D32),
                            ],
                            onTap: () => _handleContact(ContactType.whatsapp),
                          ),
                        ),
                        
                        const SizedBox(width: 10),
                        
                        // Email Button
                        Expanded(
                          child: _buildContactButton(
                            icon: FontAwesomeIcons.envelope,
                            label: l10n?.email ?? 'بريد',
                            gradientColors: [
                              const Color(0xFF2196F3),
                              const Color(0xFF1976D2),
                            ],
                            onTap: () => _handleContact(ContactType.email),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      );
    }


  Future<bool> _hasAlreadySentLead(LeadManagementService leadService) async {
    if (widget.leadType == LeadType.property) {
      return await leadService.hasUserSentPropertyLead(widget.propertyId!);
    } else {
      return await leadService.hasUserSentLeadToCompany(widget.vendorId!);
    }
  }

  Future<void> _handleContact(ContactType contactType) async {
    final appStateService = getIt<AppStateService>();
    final leadService = getIt<LeadManagementService>();
    final l10n = AppLocalizations.of(context);
    
    // Check if user is logged in
    final isLoggedIn = appStateService.isLoggedIn();
    
    // Check if lead was already sent
    final hasAlreadySent = await _hasAlreadySentLead(leadService);
    
    if (hasAlreadySent) {
      // Show "already sent" message and don't redirect
      if (!mounted) return;
      CustomSnackbar.showInfo(
        context: context,
        message: l10n?.lead_already_sent ?? 'تم الإرسال من قبل',
      );
      return;
    }
    
    if (isLoggedIn) {
      await _sendLeadAndContact(contactType);
    } else {
      _showLeadDialog(contactType);
    }
  }

  void _showLeadDialog(ContactType contactType) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => LeadContactDialog(
        contactType: contactType,
        companyName: widget.companyName,
        onCancel: () => Navigator.of(dialogContext).pop(),
        onSubmit: (name, countryCode, mobile) async {
          // Close dialog immediately before API call
          Navigator.of(dialogContext).pop();
          // Then submit lead
          await _submitLeadAndContact(contactType, name, countryCode, mobile);
        },
      ),
    );
  }

  Future<void> _sendLeadAndContact(ContactType contactType) async {
    final leadService = getIt<LeadManagementService>();
    final l10n = AppLocalizations.of(context);
    
    try {
      final result = widget.leadType == LeadType.property
          ? await leadService.sendPropertyLeadToCompany(
              propertyId: widget.propertyId!,
              context: context,
            )
          : await leadService.sendLeadToCompany(
              vendorId: widget.vendorId!,
              context: context,
            );
      
      if (!mounted) return;
      
      if (result.isSuccess) {
        final data = result.data;
        final responseEmail = data?['data']?['email']?.toString() ?? '';
        final responsePhone = data?['data']?['phone']?.toString() ?? '';
        
        // Check if contact info is empty - just show success, no redirect
        if (responseEmail.isEmpty && responsePhone.isEmpty) {
          CustomSnackbar.showSuccess(
            context: context,
            message: l10n?.lead_sent_success ?? 'تم إرسال البيانات بنجاح',
          );
          return;
        }
        
        // Contact info available - show success and redirect using API response data
        CustomSnackbar.showSuccess(
          context: context,
          message: l10n?.lead_sent_success ?? 'تم إرسال البيانات بنجاح',
        );
        await Future.delayed(const Duration(milliseconds: 500));
        if (!mounted) return;
        _performContactActionWithData(contactType, responsePhone, responseEmail);
      } else {
        CustomSnackbar.showError(
          context: context,
          message: result.error?.message ?? l10n?.lead_send_error ?? 'حدث خطأ أثناء إرسال طلب التواصل',
        );
      }
    } catch (e) {
      if (!mounted) return;
      CustomSnackbar.showError(
        context: context,
        message: l10n?.lead_send_error ?? 'حدث خطأ أثناء إرسال طلب التواصل',
      );
    }
  }

  Future<void> _submitLeadAndContact(ContactType contactType, String name, String countryCode, String mobile) async {
    final leadService = getIt<LeadManagementService>();
    final l10n = AppLocalizations.of(context);
    
    try {
      final result = widget.leadType == LeadType.property
          ? await leadService.sendPropertyLeadToCompany(
              propertyId: widget.propertyId!,
              context: context,
              name: name,
              countryCode: countryCode,
              mobile: mobile,
            )
          : await leadService.sendLeadToCompany(
              vendorId: widget.vendorId!,
              context: context,
              name: name,
              countryCode: countryCode,
              mobile: mobile,
            );
      
      if (!mounted) return;
      
      if (result.isSuccess) {
        final data = result.data;
        final responseEmail = data?['data']?['email']?.toString() ?? '';
        final responsePhone = data?['data']?['phone']?.toString() ?? '';
        
        // Check if contact info is empty - just show success, no redirect
        if (responseEmail.isEmpty && responsePhone.isEmpty) {
          CustomSnackbar.showSuccess(
            context: context,
            message: l10n?.lead_sent_success ?? 'تم إرسال البيانات بنجاح',
          );
          return;
        }
        
        // Contact info available - show success and redirect using API response data
        CustomSnackbar.showSuccess(
          context: context,
          message: l10n?.lead_sent_success ?? 'تم إرسال البيانات بنجاح',
        );
        await Future.delayed(const Duration(milliseconds: 500));
        if (!mounted) return;
        _performContactActionWithData(contactType, responsePhone, responseEmail);
      } else {
        CustomSnackbar.showError(
          context: context,
          message: result.error?.message ?? l10n?.lead_send_error ?? 'حدث خطأ أثناء إرسال طلب التواصل',
        );
      }
    } catch (e) {
      if (!mounted) return;
      CustomSnackbar.showError(
        context: context,
        message: l10n?.lead_send_error ?? 'حدث خطأ أثناء إرسال طلب التواصل',
      );
    }
  }

  /// Perform contact action using data from API response
  Future<void> _performContactActionWithData(ContactType contactType, String phone, String email) async {
    final l10n = AppLocalizations.of(context);
    
    try {
      switch (contactType) {
        case ContactType.whatsapp:
          if (phone.isEmpty) return;
          final whatsappUrl = 'https://wa.me/$phone';
          await launchUrl(Uri.parse(whatsappUrl), mode: LaunchMode.externalApplication);
          break;
        case ContactType.phone:
          if (phone.isEmpty) return;
          final phoneUrl = 'tel:$phone';
          await launchUrl(Uri.parse(phoneUrl));
          break;
        case ContactType.email:
          if (email.isEmpty) return;
          final emailUrl = 'mailto:$email';
          if (await canLaunchUrl(Uri.parse(emailUrl))) {
            await launchUrl(Uri.parse(emailUrl));
          } else {
            if (!mounted) return;
            _showEmailInfoDialogWithEmail(email);
          }
          break;
      }
    } catch (e) {
      if (!mounted) return;
      CustomSnackbar.showError(
        context: context,
        message: l10n?.contact_open_error ?? 'حدث خطأ أثناء فتح التطبيق',
      );
    }
  }

  void _showEmailInfoDialogWithEmail(String emailAddress) {
    final l10n = AppLocalizations.of(context);
    showDialog(
      context: context,
      builder: (dialogContext) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        elevation: 8,
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Email Icon with gradient background
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      const Color(0xFF2196F3),
                      const Color(0xFF1976D2),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF2196F3).withValues(alpha: 0.3),
                      blurRadius: 16,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.email_rounded,
                  color: Colors.white,
                  size: 36,
                ),
              ),
              const SizedBox(height: 20),
              
              // Title
              Text(
                l10n?.email_dialog_title ?? 'البريد الإلكتروني',
                style: getBoldStyle(
                  fontFamily: FontConstant.cairo,
                  fontSize: FontSize.size20,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              
              // Subtitle
              Text(
                l10n?.email_dialog_subtitle ?? 'يمكنك التواصل عبر البريد الإلكتروني التالي',
                textAlign: TextAlign.center,
                style: getRegularStyle(
                  fontFamily: FontConstant.cairo,
                  fontSize: FontSize.size14,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 20),
              
              // Email Container
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: AppColors.primary.withValues(alpha: 0.2),
                    width: 1.5,
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.alternate_email_rounded,
                          color: AppColors.primary,
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            emailAddress,
                            style: getMediumStyle(
                              fontFamily: FontConstant.cairo,
                              fontSize: FontSize.size15,
                              color: AppColors.primary,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    // Copy Button
                    Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () {
                          Clipboard.setData(ClipboardData(text: emailAddress));
                          Navigator.of(dialogContext).pop();
                          CustomSnackbar.showSuccess(
                            context: context,
                            message: l10n?.email_copied ?? 'تم نسخ البريد الإلكتروني',
                          );
                        },
                        borderRadius: BorderRadius.circular(10),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.copy_rounded,
                                color: Colors.white,
                                size: 18,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                l10n?.copy_email ?? 'نسخ',
                                style: getMediumStyle(
                                  fontFamily: FontConstant.cairo,
                                  fontSize: FontSize.size14,
                                  color: Colors.white,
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
              const SizedBox(height: 24),
              
              // OK Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.of(dialogContext).pop(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    l10n?.ok ?? 'حسناً',
                    style: getBoldStyle(
                      fontFamily: FontConstant.cairo,
                      fontSize: FontSize.size16,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContactButton({
    required IconData icon,
    required String label,
    required List<Color> gradientColors,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: gradientColors,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: gradientColors[0].withValues(alpha: 0.3),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            children: [
              FaIcon(
                icon,
                color: Colors.white,
                size: 20,
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: getBoldStyle(
                  fontFamily: FontConstant.cairo,
                  fontSize: FontSize.size12,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
