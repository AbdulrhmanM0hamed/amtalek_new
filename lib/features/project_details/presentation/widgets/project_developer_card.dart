import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../generated/app_localizations.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/utils/navigation/custom_page_route.dart';
import '../../../../core/utils/widgets/custom_snackbar.dart';
import '../../../../core/utils/widgets/lead_contact_dialog.dart';
import '../../../../core/network/app_state_service.dart';
import '../../../../core/services/service_locator.dart';
import '../../../../core/services/lead_management_service.dart';
import '../../../agent_details/presentation/pages/developer_details_page.dart';
import '../../data/models/project_model.dart';

class ProjectDeveloperCard extends StatefulWidget {
  final ProjectDeveloper developer;

  const ProjectDeveloperCard({
    super.key,
    required this.developer,
  });

  @override
  State<ProjectDeveloperCard> createState() => _ProjectDeveloperCardState();
}

class _ProjectDeveloperCardState extends State<ProjectDeveloperCard> {
  ProjectDeveloper get developer => widget.developer;

  int get _developerId => int.tryParse(developer.id) ?? 0;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.primary, width: 3),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha:0.15),
            blurRadius: 20,
            offset: const Offset(0, 8),
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        children: [
          // Header section - Avatar + Name/Role
          Row(
            children: [
              // Logo
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [
                      AppColors.primary,
                      AppColors.primary.withValues(alpha:0.6),
                    ],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withValues(alpha:0.3),
                      blurRadius: 12,
                      spreadRadius: 1,
                    ),
                  ],
                ),
                child: Container(
                  margin: const EdgeInsets.all(3),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                  ),
                  child: ClipOval(
                    child: CachedNetworkImage(
                      imageUrl: developer.logo,
                      fit: BoxFit.cover,
                      errorWidget: (context, url, error) => Container(
                        color: AppColors.primary.withValues(alpha:0.1),
                        child: Icon(
                          Icons.business,
                          size: 30,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 12),

              // Name and Role
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      developer.name,
                      style: getBoldStyle(
                        fontFamily: FontConstant.cairo,
                        fontSize: FontSize.size16,
                        color: AppColors.textPrimary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            AppColors.primary.withValues(alpha:0.15),
                            AppColors.primary.withValues(alpha:0.05),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.verified,
                            size: 14,
                            color: AppColors.primary,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            l10n?.profile_developer ?? 'مطور عقاري',
                            style: getMediumStyle(
                              fontFamily: FontConstant.cairo,
                              fontSize: FontSize.size12,
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // View Profile Button
          InkWell(
            onTap: () {
              if (_developerId > 0) {
                Navigator.push(
                  context,
                  PageRoutes.slideAuto(
                    page: DeveloperDetailsPage(developerId: _developerId),
                    context: context,
                  ),
                );
              }
            },
            borderRadius: BorderRadius.circular(25),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.primary,
                    AppColors.primary.withValues(alpha:0.8),
                  ],
                ),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha:0.4),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    l10n?.viewProfile ?? 'عرض الملف الشخصي',
                    style: getBoldStyle(
                      fontFamily: FontConstant.cairo,
                      fontSize: FontSize.size14,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(
                    Icons.arrow_forward,
                    color: Colors.white,
                    size: 18,
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Divider - Hidden for developer/broker
          if (!getIt<AppStateService>().isDeveloperOrBroker())
            Container(
              height: 2,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.transparent,
                    AppColors.primary.withValues(alpha:0.2),
                    Colors.transparent,
                  ],
                ),
                borderRadius: BorderRadius.circular(1),
              ),
            ),

          // Contact buttons - Hidden for developer/broker
          if (!getIt<AppStateService>().isDeveloperOrBroker())
            const SizedBox(height: 12),

          if (!getIt<AppStateService>().isDeveloperOrBroker())
            Row(
              children: [
                Expanded(
                  child: _buildContactButton(
                    icon: FontAwesomeIcons.phone,
                    label: l10n?.call ?? 'اتصال',
                    color: const Color(0xFFE53935),
                    onTap: () => _handleContact(ContactType.phone),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _buildContactButton(
                    icon: FontAwesomeIcons.whatsapp,
                    label: l10n?.whatsapp ?? 'واتساب',
                    color: const Color(0xFF25D366),
                    onTap: () => _handleContact(ContactType.whatsapp),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _buildContactButton(
                    icon: Icons.email_outlined,
                    label: l10n?.email ?? 'بريد',
                    color: const Color(0xFF2196F3),
                    onTap: () => _handleContact(ContactType.email),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }

  Future<void> _handleContact(ContactType contactType) async {
    final appStateService = getIt<AppStateService>();
    final leadService = getIt<LeadManagementService>();
    final l10n = AppLocalizations.of(context);

    // Check if lead was already sent
    final hasAlreadySent = await leadService.hasUserSentLeadToCompany(_developerId);
    
    if (hasAlreadySent) {
      // Show "already sent" message and don't redirect
      if (!mounted) return;
      CustomSnackbar.showInfo(
        context: context,
        message: l10n?.lead_already_sent ?? 'تم الإرسال من قبل',
      );
      return;
    }

    final isLoggedIn = appStateService.isLoggedIn();
    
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
        companyName: developer.name,
        onCancel: () => Navigator.of(dialogContext).pop(),
        onSubmit: (name, countryCode, mobile) async {
          Navigator.of(dialogContext).pop();
          await _submitLeadAndContact(contactType, name, countryCode, mobile);
        },
      ),
    );
  }

  Future<void> _sendLeadAndContact(ContactType contactType) async {
    if (!mounted) return;

    final leadService = getIt<LeadManagementService>();
    final l10n = AppLocalizations.of(context)!;

    try {
      final result = await leadService.sendLeadToCompany(
        vendorId: _developerId,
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
            message: l10n.lead_sent_success,
          );
          return;
        }
        
        // Contact info available - show success and redirect using API response data
        CustomSnackbar.showSuccess(
          context: context,
          message: l10n.lead_sent_success,
        );
        await Future.delayed(const Duration(milliseconds: 500));
        if (!mounted) return;
        _performContactActionWithData(contactType, responsePhone, responseEmail);
      } else {
        CustomSnackbar.showError(
          context: context,
          message: result.error?.message ?? l10n.lead_sent_error,
        );
      }
    } catch (e) {
      if (!mounted) return;
      CustomSnackbar.showError(context: context, message: l10n.lead_sent_error);
    }
  }

  Future<void> _submitLeadAndContact(
    ContactType contactType,
    String name,
    String countryCode,
    String mobile,
  ) async {
    if (!mounted) return;

    final leadService = getIt<LeadManagementService>();
    final l10n = AppLocalizations.of(context)!;

    try {
      final result = await leadService.sendLeadToCompany(
        vendorId: _developerId,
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
            message: l10n.lead_sent_success,
          );
          return;
        }
        
        // Contact info available - show success and redirect using API response data
        CustomSnackbar.showSuccess(
          context: context,
          message: l10n.lead_sent_success,
        );
        await Future.delayed(const Duration(milliseconds: 500));
        if (!mounted) return;
        _performContactActionWithData(contactType, responsePhone, responseEmail);
      } else {
        CustomSnackbar.showError(
          context: context,
          message: result.error?.message ?? l10n.lead_sent_error,
        );
      }
    } catch (e) {
      if (!mounted) return;
      CustomSnackbar.showError(context: context, message: l10n.lead_sent_error);
    }
  }

  /// Perform contact action using data from API response
  Future<void> _performContactActionWithData(ContactType contactType, String phone, String email) async {
    final l10n = AppLocalizations.of(context)!;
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
        message: l10n.contact_open_error,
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
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF2196F3), Color(0xFF1976D2)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF2196F3).withValues(alpha:0.3),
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
              Text(
                l10n?.email_dialog_title ?? 'البريد الإلكتروني',
                style: getBoldStyle(
                  fontFamily: FontConstant.cairo,
                  fontSize: FontSize.size20,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                l10n?.email_dialog_subtitle ??
                    'يمكنك التواصل عبر البريد الإلكتروني التالي',
                textAlign: TextAlign.center,
                style: getRegularStyle(
                  fontFamily: FontConstant.cairo,
                  fontSize: FontSize.size14,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 20),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha:0.08),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: AppColors.primary.withValues(alpha:0.2),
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
                    Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () {
                          Clipboard.setData(ClipboardData(text: emailAddress));
                          Navigator.of(dialogContext).pop();
                          CustomSnackbar.showSuccess(
                            context: context,
                            message:
                                l10n?.email_copied ??
                                'تم نسخ البريد الإلكتروني',
                          );
                        },
                        borderRadius: BorderRadius.circular(10),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 10,
                          ),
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
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: color.withValues(alpha:0.1),
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withValues(alpha:0.15),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 18),
            ),
            const SizedBox(height: 6),
            Text(
              label,
              style: getBoldStyle(
                fontFamily: FontConstant.cairo,
                fontSize: FontSize.size12,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
