import 'package:amtalek_new/core/utils/common/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import '../../../generated/app_localizations.dart';
import '../animations/custom_progress_indcator.dart';
import '../theme/app_colors.dart';
import '../constant/styles_manger.dart';
import '../constant/font_manger.dart';
import '../navigation/custom_page_route.dart';
import '../../../features/auth/presentation/pages/login_page.dart';

enum ContactType { whatsapp, phone, email }

enum DialogStep { choice, form, confirmation, success }

class LeadContactDialog extends StatefulWidget {
  final ContactType contactType;
  final String companyName;
  final VoidCallback? onCancel;
  final Function(String name, String countryCode, String mobile)? onSubmit;

  const LeadContactDialog({
    super.key,
    required this.contactType,
    required this.companyName,
    this.onCancel,
    this.onSubmit,
  });

  @override
  State<LeadContactDialog> createState() => _LeadContactDialogState();
}

class _LeadContactDialogState extends State<LeadContactDialog>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late AnimationController _pulseController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _pulseAnimation;

  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();

  String _selectedCountryCode = '+20';
  String _phoneNumber = '';
  bool _isLoading = false;
  DialogStep _currentStep = DialogStep.choice;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _pulseController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );
    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.08).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
    _animationController.forward();
    _pulseController.repeat(reverse: true);
  }

  @override
  void dispose() {
    _animationController.dispose();
    _pulseController.dispose();
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  IconData _getContactIcon() {
    switch (widget.contactType) {
      case ContactType.whatsapp:
        return FontAwesomeIcons.whatsapp;
      case ContactType.phone:
        return FontAwesomeIcons.phone;
      case ContactType.email:
        return FontAwesomeIcons.envelope;
    }
  }

  Color _getContactColor() {
    switch (widget.contactType) {
      case ContactType.whatsapp:
        return const Color(0xFF25D366);
      case ContactType.phone:
        return const Color(0xFFE53935);
      case ContactType.email:
        return const Color(0xFF2196F3);
    }
  }

  String _getContactTitle(AppLocalizations l10n) {
    switch (widget.contactType) {
      case ContactType.whatsapp:
        return l10n.contact_via_whatsapp;
      case ContactType.phone:
        return l10n.contact_via_phone;
      case ContactType.email:
        return l10n.contact_via_email;
    }
  }

  void _goToForm() => setState(() => _currentStep = DialogStep.form);
  void _goToConfirmation() {
    if (_formKey.currentState!.validate()) {
      setState(() => _currentStep = DialogStep.confirmation);
    }
  }

  void _goBackToForm() => setState(() => _currentStep = DialogStep.form);
  void _goToLogin() {
    Navigator.of(context).pop();
    Navigator.push(
      context,
      PageRoutes.slideAuto(page: const LoginPage(), context: context),
    );
  }

  void _confirmAndSend() {
    setState(() {
      _isLoading = true;
    });
    
    // Call onSubmit directly - dialog will be closed by parent
    // Success/error will be shown via snackbar from parent
    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
        
        widget.onSubmit?.call(
          _nameController.text.trim(),
          _selectedCountryCode,
          _phoneNumber,
        );
      }
    });
  }

  String _formatPhoneNumber(String countryCode, String number) {
    // Format phone number as: +20 1012345678 (LTR format)
    final formattedNumber = number.replaceAll(RegExp(r'[^\d]'), '');
    return '\u202A$countryCode $formattedNumber\u202C';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final contactColor = _getContactColor();
    return Stack(
      children: [
        AnimatedBuilder(
          animation: _fadeAnimation,
          builder: (context, child) => Opacity(
            opacity: _fadeAnimation.value,
            child: Dialog(
              backgroundColor: Colors.transparent,
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 400),
                transitionBuilder: (child, animation) => FadeTransition(
                  opacity: animation,
                  child: SlideTransition(
                    position:
                        Tween<Offset>(
                          begin: const Offset(0.1, 0),
                          end: Offset.zero,
                        ).animate(
                          CurvedAnimation(
                            parent: animation,
                            curve: Curves.easeOutCubic,
                          ),
                        ),
                    child: child,
                  ),
                ),
                child: _buildCurrentStep(l10n, contactColor),
              ),
            ),
          ),
        ),
        if (_isLoading)
          Positioned.fill(
            child: Container(
              color: Colors.black.withValues(alpha:0.5),
              child: const CustomProgressIndicator(size: 80),
            ),
          ),
      ],
    );
  }

  Widget _buildCurrentStep(AppLocalizations l10n, Color contactColor) {
    switch (_currentStep) {
      case DialogStep.choice:
        return _buildChoiceStep(l10n, contactColor);
      case DialogStep.form:
        return _buildFormStep(l10n, contactColor);
      case DialogStep.confirmation:
        return _buildConfirmationStep(l10n, contactColor);
      case DialogStep.success:
        return _buildSuccessStep(l10n, contactColor);
    }
  }

  Widget _buildChoiceStep(AppLocalizations l10n, Color contactColor) {
    return Container(
      key: const ValueKey('choice'),
      constraints: const BoxConstraints(maxWidth: 380),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: contactColor.withValues(alpha:0.25),
            blurRadius: 40,
            offset: const Offset(0, 20),
            spreadRadius: 5,
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [contactColor, contactColor.withValues(alpha:0.85)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(28),
                topRight: Radius.circular(28),
              ),
            ),
            child: Column(
              children: [
                AnimatedBuilder(
                  animation: _pulseAnimation,
                  builder: (context, child) => Transform.scale(
                    scale: _pulseAnimation.value,
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha:0.15),
                            blurRadius: 20,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: FaIcon(
                        _getContactIcon(),
                        color: contactColor,
                        size: 36,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  _getContactTitle(l10n),
                  style: getBoldStyle(
                    fontFamily: FontConstant.cairo,
                    fontSize: FontSize.size20,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha:0.2),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      FaIcon(
                        FontAwesomeIcons.building,
                        color: Colors.white,
                        size: 14,
                      ),
                      const SizedBox(width: 8),
                      Flexible(
                        child: Text(
                          widget.companyName,
                          style: getMediumStyle(
                            fontFamily: FontConstant.cairo,
                            fontSize: FontSize.size14,
                            color: Colors.white,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                _buildChoiceCard(
                  icon: FontAwesomeIcons.rightToBracket,
                  title: l10n.login_first_title,
                  subtitle: l10n.login_first_subtitle,
                  color: AppColors.primary,
                  onTap: _goToLogin,
                  isPrimary: true,
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: Divider(color: Colors.grey[300], thickness: 1),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          l10n.or_text,
                          style: getMediumStyle(
                            fontFamily: FontConstant.cairo,
                            fontSize: FontSize.size14,
                            color: Colors.grey[600],
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Divider(color: Colors.grey[300], thickness: 1),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                _buildChoiceCard(
                  icon: FontAwesomeIcons.userLarge,
                  title: l10n.contact_as_guest,
                  subtitle: l10n.continue_as_guest_subtitle,
                  color: contactColor,
                  onTap: _goToForm,
                  isPrimary: false,
                ),
                const SizedBox(height: 20),
                TextButton(
                  onPressed: widget.onCancel,
                  child: Text(
                    l10n.cancel,
                    style: getMediumStyle(
                      fontFamily: FontConstant.cairo,
                      fontSize: FontSize.size14,
                      color: Colors.grey[500],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChoiceCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
    required bool isPrimary,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isPrimary ? color : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: isPrimary
                ? null
                : Border.all(color: color.withValues(alpha:0.3), width: 2),
            boxShadow: isPrimary
                ? [
                    BoxShadow(
                      color: color.withValues(alpha:0.3),
                      blurRadius: 15,
                      offset: const Offset(0, 8),
                    ),
                  ]
                : null,
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: isPrimary
                      ? Colors.white.withValues(alpha:0.2)
                      : color.withValues(alpha:0.1),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: FaIcon(
                  icon,
                  color: isPrimary ? Colors.white : color,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: getBoldStyle(
                        fontFamily: FontConstant.cairo,
                        fontSize: FontSize.size15,
                        color: isPrimary ? Colors.white : AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: getRegularStyle(
                        fontFamily: FontConstant.cairo,
                        fontSize: FontSize.size12,
                        color: isPrimary
                            ? Colors.white.withValues(alpha:0.9)
                            : AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              
              Icon(
                Icons.arrow_forward_ios,
                color: isPrimary ? Colors.white : color,
                size: 16,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFormStep(AppLocalizations l10n, Color contactColor) {
    return Container(
      key: const ValueKey('form'),
      constraints: const BoxConstraints(maxWidth: 400),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha:0.15),
            blurRadius: 30,
            offset: const Offset(0, 15),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [contactColor, contactColor.withValues(alpha:0.85)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(24),
                topRight: Radius.circular(24),
              ),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    InkWell(
                      onTap: () =>
                          setState(() => _currentStep = DialogStep.choice),
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha:0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: FaIcon(
                          FontAwesomeIcons.arrowRight,
                          color: Colors.white,
                          size: 16,
                        ),
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha:0.1),
                            blurRadius: 10,
                          ),
                        ],
                      ),
                      child: FaIcon(
                        _getContactIcon(),
                        color: contactColor,
                        size: 20,
                      ),
                    ),
                    const Spacer(),
                    const SizedBox(width: 40),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  l10n.contact_form_subtitle,
                  style: getMediumStyle(
                    fontFamily: FontConstant.cairo,
                    fontSize: FontSize.size14,
                    color: Colors.white.withValues(alpha:0.95),
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  _buildAnimatedField(
                    delay: 0,
                    child: CustomTextField(
                      controller: _nameController,
                      label: l10n.full_name,
                       hint: l10n.nameExample,
                      validator: (value) =>
                          (value == null || value.trim().isEmpty)
                          ? l10n.name_required
                          : null,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildAnimatedField(
                    delay: 150,
                    child: IntlPhoneField(
                      controller: _phoneController,
                      decoration: InputDecoration(
                        labelText: l10n.mobile_number,
                        hintText: '1012345678',
                        hintStyle: getRegularStyle(
                          fontFamily: FontConstant.cairo,
                          fontSize: FontSize.size14,
                          color: Colors.grey[400],
                        ),
                        labelStyle: getRegularStyle(
                          fontFamily: FontConstant.cairo,
                          fontSize: FontSize.size14,
                          color: Colors.grey[600],
                        ),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 20,
                        ),
                        floatingLabelBehavior: FloatingLabelBehavior.auto,
                      ),
                      initialCountryCode: 'EG',
                      disableLengthCheck: false,
                      autovalidateMode: AutovalidateMode.disabled,
                      textAlign: TextAlign.left,
                      textAlignVertical: TextAlignVertical.center,
                      onChanged: (phone) {
                        _phoneNumber = phone.number;
                        _selectedCountryCode = phone.countryCode;
                      },
                      invalidNumberMessage: l10n.invalid_phone_number,
                      showCountryFlag: true,
                      showDropdownIcon: true,
                      flagsButtonPadding: const EdgeInsets.only(
                        left: 12,
                        right: 8,
                      ),
                      dropdownIconPosition: IconPosition.trailing,
                      dropdownTextStyle: getMediumStyle(
                        fontFamily: FontConstant.cairo,
                        fontSize: FontSize.size14,
                        color: AppColors.textPrimary,
                      ),
                      style: getMediumStyle(
                        fontFamily: FontConstant.cairo,
                        fontSize: FontSize.size14,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                  const SizedBox(height: 28),
                  Row(
                    children: [
                      Expanded(
                        child: TextButton(
                          onPressed: widget.onCancel,
                          style: TextButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                              side: BorderSide(color: Colors.grey[300]!),
                            ),
                          ),
                          child: Text(
                            l10n.cancel,
                            style: getMediumStyle(
                              fontFamily: FontConstant.cairo,
                              fontSize: FontSize.size14,
                              color: Colors.grey[600],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        flex: 2,
                        child: ElevatedButton(
                          onPressed: _goToConfirmation,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: contactColor,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                            elevation: 4,
                            shadowColor: contactColor.withValues(alpha:0.4),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                l10n.send,
                                style: getBoldStyle(
                                  fontFamily: FontConstant.cairo,
                                  fontSize: FontSize.size15,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(width: 8),
                              FaIcon(
                                FontAwesomeIcons.arrowLeft,
                                size: 14,
                                color: Colors.white,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildConfirmationStep(AppLocalizations l10n, Color contactColor) {
    return Container(
      key: const ValueKey('confirmation'),
      constraints: const BoxConstraints(maxWidth: 400),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha:0.2),
            blurRadius: 35,
            offset: const Offset(0, 18),
            spreadRadius: 5,
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.primary,
                  AppColors.primary.withValues(alpha:0.85),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(24),
                topRight: Radius.circular(24),
              ),
            ),
            child: Column(
              children: [
                TweenAnimationBuilder<double>(
                  duration: const Duration(milliseconds: 600),
                  tween: Tween<double>(begin: 0.0, end: 1.0),
                  curve: Curves.elasticOut,
                  builder: (context, value, child) => Transform.scale(
                    scale: value,
                    child: Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha:0.1),
                            blurRadius: 20,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: FaIcon(
                        FontAwesomeIcons.clipboardCheck,
                        color: AppColors.primary,
                        size: 32,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  l10n.confirm_your_data,
                  style: getBoldStyle(
                    fontFamily: FontConstant.cairo,
                    fontSize: FontSize.size20,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  l10n.confirm_data_subtitle,
                  style: getRegularStyle(
                    fontFamily: FontConstant.cairo,
                    fontSize: FontSize.size13,
                    color: Colors.white.withValues(alpha:0.9),
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                _buildDataCard(
                  icon: FontAwesomeIcons.user,
                  label: l10n.your_name,
                  value: _nameController.text.trim(),
                  color: AppColors.primarySecondary,
                  delay: 0,
                ),
                const SizedBox(height: 14),
                _buildDataCard(
                  icon: FontAwesomeIcons.phone,
                  label: l10n.your_phone,
                  value: _formatPhoneNumber(_selectedCountryCode, _phoneNumber),
                  color: const Color(0xFF10B981),
                  delay: 100,
                ),
                const SizedBox(height: 14),
                _buildDataCard(
                  icon: _getContactIcon(),
                  label: _getContactTitle(l10n),
                  value: widget.companyName,
                  color: _getContactColor(),
                  delay: 200,
                ),
                const SizedBox(height: 28),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _goBackToForm,
                        icon: FaIcon(
                          FontAwesomeIcons.penToSquare,
                          size: 14,
                          color: AppColors.textSecondary,
                        ),
                        label: Text(
                          l10n.edit_data,
                          style: getMediumStyle(
                            fontFamily: FontConstant.cairo,
                            fontSize: FontSize.size14,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          side: BorderSide(color: Colors.grey[300]!),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      flex: 2,
                      child: ElevatedButton(
                        onPressed: _confirmAndSend,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          elevation: 6,
                          shadowColor: AppColors.primary.withValues(alpha:0.4),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            FaIcon(
                              FontAwesomeIcons.circleCheck,
                              size: 16,
                              color: Colors.white,
                            ),
                            const SizedBox(width: 10),
                            Text(
                              l10n.confirm_and_send,
                              style: getBoldStyle(
                                fontFamily: FontConstant.cairo,
                                fontSize: FontSize.size14,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDataCard({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
    required int delay,
  }) {
    return TweenAnimationBuilder<double>(
      duration: Duration(milliseconds: 400 + delay),
      tween: Tween<double>(begin: 0.0, end: 1.0),
      curve: Curves.easeOutCubic,
      builder: (context, animValue, child) => Transform.translate(
        offset: Offset(0, (1 - animValue) * 20),
        child: Opacity(
          opacity: animValue,
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: color.withValues(alpha:0.06),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: color.withValues(alpha:0.15), width: 1.5),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha:0.12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: FaIcon(icon, color: color, size: 18),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        label,
                        style: getRegularStyle(
                          fontFamily: FontConstant.cairo,
                          fontSize: FontSize.size12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        value,
                        style: getBoldStyle(
                          fontFamily: FontConstant.cairo,
                          fontSize: FontSize.size15,
                          color: AppColors.textPrimary,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha:0.15),
                    shape: BoxShape.circle,
                  ),
                  child: FaIcon(FontAwesomeIcons.check, color: color, size: 12),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAnimatedField({required int delay, required Widget child}) {
    return TweenAnimationBuilder<double>(
      duration: Duration(milliseconds: 500 + delay),
      tween: Tween<double>(begin: 0.0, end: 1.0),
      curve: Curves.easeOutCubic,
      builder: (context, value, _) => Transform.translate(
        offset: Offset(0, (1 - value) * 25),
        child: Opacity(opacity: value, child: child),
      ),
    );
  }

  Widget _buildSuccessStep(AppLocalizations l10n, Color contactColor) {
    return Container(
      key: const ValueKey('success'),
      constraints: const BoxConstraints(maxWidth: 350),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF10B981).withValues(alpha:0.3),
            blurRadius: 40,
            offset: const Offset(0, 20),
            spreadRadius: 5,
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TweenAnimationBuilder<double>(
              duration: const Duration(milliseconds: 800),
              tween: Tween<double>(begin: 0.0, end: 1.0),
              curve: Curves.elasticOut,
              builder: (context, value, child) => Transform.scale(
                scale: value,
                child: Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        const Color(0xFF10B981),
                        const Color(0xFF059669),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF10B981).withValues(alpha:0.4),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: const FaIcon(
                    FontAwesomeIcons.check,
                    color: Colors.white,
                    size: 40,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            TweenAnimationBuilder<double>(
              duration: const Duration(milliseconds: 400),
              tween: Tween<double>(begin: 0.0, end: 1.0),
              curve: Curves.easeOut,
              builder: (context, value, child) => Opacity(
                opacity: value,
                child: Transform.translate(
                  offset: Offset(0, (1 - value) * 20),
                  child: child,
                ),
              ),
              child: Column(
                children: [
                  Text(
                    l10n.request_sent_successfully,
                    style: getBoldStyle(
                      fontFamily: FontConstant.cairo,
                      fontSize: FontSize.size20,
                      color: const Color(0xFF10B981),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.redirecting_now,
                    style: getRegularStyle(
                      fontFamily: FontConstant.cairo,
                      fontSize: FontSize.size14,
                      color: AppColors.textSecondary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                valueColor: AlwaysStoppedAnimation<Color>(contactColor),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
