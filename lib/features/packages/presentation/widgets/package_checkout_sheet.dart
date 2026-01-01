import 'package:amtalek_new/core/utils/common/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../generated/app_localizations.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../../../core/utils/animations/custom_progress_indcator.dart';
import '../../../../core/services/service_locator.dart';
import '../../data/models/package_model.dart';
import '../../data/models/checkout_response.dart';
import '../cubit/checkout_cubit.dart';
import '../cubit/checkout_state.dart';

class PackageCheckoutSheet extends StatefulWidget {
  final PackageModel package;
  final bool isYearly;
  final Color accentColor;

  const PackageCheckoutSheet({
    super.key,
    required this.package,
    required this.isYearly,
    required this.accentColor,
  });

  static Color _getPackageAccentColor(PackageModel package) {
    final name = package.name.toLowerCase();

    if (package.isFree ||
        name.contains('free') ||
        name.contains('مجانا') ||
        name.contains('مجاني')) {
      return const Color(0xFF2EAD5A);
    }

    if (name.contains('gold') || name.contains('ذهبي')) {
      return const Color(0xFFF4B400);
    }

    if (package.isFeatured ||
        name.contains('featured') ||
        name.contains('مميز') ||
        name.contains('مميزة')) {
      return const Color(0xFF7B3FE4);
    }

    if (package.isPro || name.contains('pro') || name.contains('محترف')) {
      return const Color(0xFF1E88E5);
    }

    if (package.isBasic ||
        name.contains('basic') ||
        name.contains('أساسي') ||
        name.contains('normal') ||
        name.contains('عادي')) {
      return const Color(0xFFE44B3A);
    }

    return AppColors.primary;
  }

  static Future<dynamic> show(
    BuildContext context, {
    required PackageModel package,
    required bool isYearly,
  }) {
    final accentColor = _getPackageAccentColor(package);
    return showModalBottomSheet<dynamic>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => BlocProvider(
        create: (_) => getIt<CheckoutCubit>(),
        child: PackageCheckoutSheet(
          package: package,
          isYearly: isYearly,
          accentColor: accentColor,
        ),
      ),
    );
  }

  @override
  State<PackageCheckoutSheet> createState() => _PackageCheckoutSheetState();
}

class _PackageCheckoutSheetState extends State<PackageCheckoutSheet>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  String _selectedPaymentType = 'cash';
  final _promoController = TextEditingController();
  double _discount = 0;
  bool _showSuccess = false;
  bool _promoApplied = false;
  String? _promoError;
  PromoCodeData? _appliedPromoData;

  double get _price => widget.isYearly
      ? widget.package.yearlyPrice
      : widget.package.monthlyPrice;

  double get _finalPrice => (_price - _discount).clamp(0, double.infinity);

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _scaleAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.elasticOut,
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    _promoController.dispose();
    super.dispose();
  }

  void _handleCheckout() {
    context.read<CheckoutCubit>().checkout(
      packageId: widget.package.id,
      packageName: widget.package.name,
      packageType: widget.isYearly ? 'yearly' : 'monthly',
      paymentType: widget.package.isFree ? 'cash' : _selectedPaymentType,
      actualPayment: widget.package.isFree ? 0 : _finalPrice,
      promocode: _promoController.text.isNotEmpty
          ? _promoController.text
          : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return BlocConsumer<CheckoutCubit, CheckoutState>(
      listener: (context, state) {
        if (state is CheckoutSuccess) {
          setState(() => _showSuccess = true);
          _animationController.forward();
        } else if (state is CheckoutError) {
          // Close bottom sheet and return error message
          Navigator.pop(context, state.exception.message);
        } else if (state is PromoCodeValid) {
          setState(() {
            _promoApplied = true;
            _promoError = null;
            _discount = state.discount;
            _appliedPromoData = state.promoData;
          });
        } else if (state is PromoCodeInvalid) {
          setState(() {
            _promoApplied = false;
            _promoError = state.message;
            _discount = 0;
            _appliedPromoData = null;
          });
        } else if (state is PromoCodeCleared) {
          setState(() {
            _promoApplied = false;
            _promoError = null;
            _discount = 0;
            _appliedPromoData = null;
          });
        }
      },
      builder: (context, state) {
        return Container(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.9,
          ),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          ),
          child: _showSuccess
              ? _buildSuccessView(loc)
              : _buildCheckoutView(context, state, loc),
        );
      },
    );
  }

  Widget _buildCheckoutView(
    BuildContext context,
    CheckoutState state,
    AppLocalizations loc,
  ) {
    final isLoading = state is CheckoutLoading;

    return Stack(
      children: [
        SingleChildScrollView(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom + 24,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildHandle(),
              _buildHeader(loc),
              _buildPackageInfo(loc),
              if (!widget.package.isFree) ...[
                _buildBillingPeriod(loc),
                _buildPaymentMethods(loc),
                _buildPromoCode(loc, state),
              ],
              _buildOrderSummary(loc),
              _buildSecurityBadge(loc),
              _buildConfirmButton(loc, isLoading),
              const SizedBox(height: 16),
            ],
          ),
        ),
        if (isLoading)
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha:0.8),
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(28),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const CustomProgressIndicator(),
                  const SizedBox(height: 16),
                  Text(
                    loc.checkout_processing,
                    style: getMediumStyle(
                      fontSize: FontSize.size16,
                      fontFamily: FontConstant.cairo,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildHandle() {
    return Container(
      margin: const EdgeInsets.only(top: 12),
      width: 40,
      height: 4,
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }

  Widget _buildHeader(AppLocalizations loc) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 8),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  widget.accentColor,
                  widget.accentColor.withValues(alpha:0.8),
                ],
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              Icons.shopping_cart_checkout_rounded,
              color: Colors.white,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  loc.checkout_title,
                  style: getBoldStyle(
                    fontSize: FontSize.size20,
                    fontFamily: FontConstant.cairo,
                    color: AppColors.textPrimary,
                  ),
                ),
                Text(
                  widget.package.isFree
                      ? loc.checkout_free_package
                      : loc.checkout_package_details,
                  style: getRegularStyle(
                    fontSize: FontSize.size14,
                    fontFamily: FontConstant.cairo,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.close, size: 20),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPackageInfo(AppLocalizations loc) {
    return Container(
      margin: const EdgeInsets.fromLTRB(24, 16, 24, 8),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            widget.accentColor.withValues(alpha:0.08),
            widget.accentColor.withValues(alpha:0.03),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: widget.accentColor.withValues(alpha:0.15)),
      ),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: widget.accentColor,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: widget.accentColor.withValues(alpha:0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: const Icon(
              Icons.workspace_premium_rounded,
              color: Colors.white,
              size: 32,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.package.name,
                  style: getBoldStyle(
                    fontSize: FontSize.size18,
                    fontFamily: FontConstant.cairo,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  widget.package.subTitle,
                  style: getRegularStyle(
                    fontSize: FontSize.size13,
                    fontFamily: FontConstant.cairo,
                    color: AppColors.textSecondary,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                widget.package.isFree
                    ? loc.package_free
                    : '${_price.toStringAsFixed(0)} ${loc.currency_egp}',
                style: getBoldStyle(
                  fontSize: FontSize.size18,
                  fontFamily: FontConstant.cairo,
                  color: widget.accentColor,
                ),
              ),
              if (!widget.package.isFree)
                Text(
                  '/${widget.isYearly ? loc.package_year : loc.package_month}',
                  style: getRegularStyle(
                    fontSize: FontSize.size12,
                    fontFamily: FontConstant.cairo,
                    color: AppColors.textSecondary,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBillingPeriod(AppLocalizations loc) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            loc.checkout_billing_period,
            style: getSemiBoldStyle(
              fontSize: FontSize.size16,
              fontFamily: FontConstant.cairo,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Expanded(
                  child: _buildPeriodOption(
                    label: loc.checkout_monthly,
                    isSelected: !widget.isYearly,
                    onTap: () {},
                  ),
                ),
                Expanded(
                  child: _buildPeriodOption(
                    label: loc.checkout_yearly,
                    isSelected: widget.isYearly,
                    badge: widget.package.yearlySavingsPercent > 0
                        ? '${loc.package_save} ${widget.package.yearlySavingsPercent.toStringAsFixed(0)}%'
                        : null,
                    onTap: () {},
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPeriodOption({
    required String label,
    required bool isSelected,
    String? badge,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(
              label,
              style: getMediumStyle(
                fontSize: FontSize.size14,
                fontFamily: FontConstant.cairo,
                color: isSelected ? Colors.white : AppColors.textSecondary,
              ),
            ),
            if (badge != null && isSelected) ...[
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  badge,
                  style: getBoldStyle(
                    fontSize: FontSize.size10,
                    fontFamily: FontConstant.cairo,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentMethods(AppLocalizations loc) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            loc.checkout_payment_method,
            style: getSemiBoldStyle(
              fontSize: FontSize.size16,
              fontFamily: FontConstant.cairo,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildPaymentOption(
                  type: 'visa',
                  label: loc.checkout_visa,
                  icon: Icons.credit_card_rounded,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildPaymentOption(
                  type: 'cash',
                  label: loc.checkout_cash,
                  icon: Icons.payments_rounded,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentOption({
    required String type,
    required String label,
    required IconData icon,
  }) {
    final isSelected = _selectedPaymentType == type;

    return GestureDetector(
      onTap: () => setState(() => _selectedPaymentType = type),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected
              ? widget.accentColor.withValues(alpha:0.1)
              : Colors.grey.shade50,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? AppColors.primary : Colors.grey.shade200,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              size: 32,
              color: isSelected ? AppColors.primary  : AppColors.textSecondary,
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: getMediumStyle(
                fontSize: FontSize.size14,
                fontFamily: FontConstant.cairo,
                color: isSelected
                    ? AppColors.primary 
                    : AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 6),
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected ?AppColors.primary : Colors.transparent,
                border: Border.all(
                  color: isSelected
                      ? AppColors.primary 
                      : AppColors.textSecondary,
                  width: 2,
                ),
              ),
              child: isSelected
                  ? const Icon(Icons.check, size: 14, color: Colors.white)
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPromoCode(AppLocalizations loc, CheckoutState state) {
    final isValidating = state is PromoCodeValidating;
    
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            loc.checkout_promo_code,
            style: getSemiBoldStyle(
              fontSize: FontSize.size16,
              fontFamily: FontConstant.cairo,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            decoration: BoxDecoration(
              color: Colors.grey.shade50,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: _promoApplied 
                    ? Colors.green.shade300 
                    : _promoError != null 
                        ? Colors.red.shade300 
                        : Colors.grey.shade200,
                width: _promoApplied || _promoError != null ? 2 : 1,
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _promoController,
                    enabled: !_promoApplied,
                    decoration: InputDecoration(
                      hintText: loc.checkout_promo_placeholder,
                      hintStyle: getRegularStyle(
                        fontSize: FontSize.size14,
                        fontFamily: FontConstant.cairo,
                      ),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                      prefixIcon: _promoApplied
                          ? Icon(Icons.check_circle, color: Colors.green.shade600, size: 20)
                          : null,
                    ),
                    style: getMediumStyle(
                      fontSize: FontSize.size14,
                      fontFamily: FontConstant.cairo,
                      color: _promoApplied ? Colors.green.shade700 : AppColors.textPrimary,
                    ),
                  ),
                ),
                Container(
                  margin: const EdgeInsets.all(6),
                  child: _promoApplied
                      ? IconButton(
                          onPressed: _clearPromoCode,
                          icon: Icon(Icons.close, color: Colors.red.shade400),
                          style: IconButton.styleFrom(
                            backgroundColor: Colors.red.shade50,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        )
                      : ElevatedButton(
                          onPressed: isValidating ? null : _validatePromoCode,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 12,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: isValidating
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                  ),
                                )
                              : Text(
                                  loc.checkout_apply,
                                  style: getMediumStyle(
                                    fontSize: FontSize.size14,
                                    fontFamily: FontConstant.cairo,
                                    color: Colors.white,
                                  ),
                                ),
                        ),
                ),
              ],
            ),
          ),
          // Success message
          if (_promoApplied && _appliedPromoData != null) ...[
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.local_offer, size: 16, color: Colors.green.shade600),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    _appliedPromoData!.isPercentage
                        ? 'خصم ${_appliedPromoData!.value.toStringAsFixed(0)}% تم تطبيقه'
                        : 'خصم ${_appliedPromoData!.value.toStringAsFixed(0)} ${loc.currency_egp} تم تطبيقه',
                    style: getRegularStyle(
                      fontSize: FontSize.size12,
                      fontFamily: FontConstant.cairo,
                      color: Colors.green.shade600,
                    ),
                  ),
                ),
              ],
            ),
          ],
          // Error message
          if (_promoError != null) ...[
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.error_outline, size: 16, color: Colors.red.shade600),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    _promoError!,
                    style: getRegularStyle(
                      fontSize: FontSize.size12,
                      fontFamily: FontConstant.cairo,
                      color: Colors.red.shade600,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  void _validatePromoCode() {
    if (_promoController.text.trim().isEmpty) return;
    
    context.read<CheckoutCubit>().validatePromoCode(
      promoCode: _promoController.text.trim(),
      packageId: widget.package.id,
      packageDuration: widget.isYearly ? 'yearly' : 'monthly',
      originalPrice: _price,
    );
  }

  void _clearPromoCode() {
    _promoController.clear();
    context.read<CheckoutCubit>().clearPromoCode();
  }

  Widget _buildOrderSummary(AppLocalizations loc) {
    return Container(
      margin: const EdgeInsets.fromLTRB(24, 24, 24, 0),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            loc.checkout_order_summary,
            style: getSemiBoldStyle(
              fontSize: FontSize.size16,
              fontFamily: FontConstant.cairo,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 16),
          _buildSummaryRow(
            loc.checkout_subtotal,
            widget.package.isFree
                ? loc.package_free
                : '${_price.toStringAsFixed(0)} ${loc.currency_egp}',
          ),
          if (_discount > 0) ...[
            const SizedBox(height: 8),
            _buildSummaryRow(
              loc.checkout_discount,
              '-${_discount.toStringAsFixed(0)} ${loc.currency_egp}',
              valueColor: Colors.green,
            ),
          ],
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Divider(),
          ),
          _buildSummaryRow(
            loc.checkout_total,
            widget.package.isFree
                ? loc.package_free
                : '${_finalPrice.toStringAsFixed(0)} ${loc.currency_egp}',
            isBold: true,
            valueColor: AppColors.primary,
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(
    String label,
    String value, {
    bool isBold = false,
    Color? valueColor,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: isBold
              ? getSemiBoldStyle(
                  fontSize: FontSize.size16,
                  fontFamily: FontConstant.cairo,
                  color: AppColors.textPrimary,
                )
              : getRegularStyle(
                  fontSize: FontSize.size14,
                  fontFamily: FontConstant.cairo,
                  color: AppColors.textSecondary,
                ),
        ),
        Text(
          value,
          style: isBold
              ? getBoldStyle(
                  fontSize: FontSize.size18,
                  fontFamily: FontConstant.cairo,
                  color: valueColor ?? AppColors.textPrimary,
                )
              : getMediumStyle(
                  fontSize: FontSize.size14,
                  fontFamily: FontConstant.cairo,
                  color: valueColor ?? AppColors.textPrimary,
                ),
        ),
      ],
    );
  }

  Widget _buildSecurityBadge(AppLocalizations loc) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.lock_rounded, size: 16, color: Colors.green.shade600),
          const SizedBox(width: 6),
          Text(
            loc.checkout_secure_payment,
            style: getRegularStyle(
              fontSize: FontSize.size12,
              fontFamily: FontConstant.cairo,
              color: Colors.green.shade600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildConfirmButton(AppLocalizations loc, bool isLoading) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
      child: SizedBox(
        width: double.infinity,
        height: 56,
        child: CustomButton(
          onPressed: isLoading ? null : _handleCheckout,
          prefix: Icon(
            Icons.check_circle_outline_sharp,
            color: AppColors.white,
          ),
          text: loc.checkout_confirm,
        ),
      ),
    );
  }

  Widget _buildSuccessView(AppLocalizations loc) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 24),
          ScaleTransition(
            scale: _scaleAnimation,
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.green.shade400, Colors.green.shade600],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.green.withValues(alpha:0.3),
                    blurRadius: 24,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: const Icon(
                Icons.check_rounded,
                color: Colors.white,
                size: 64,
              ),
            ),
          ),
          const SizedBox(height: 32),
          Text(
            loc.checkout_success_title,
            style: getBoldStyle(
              fontSize: FontSize.size24,
              fontFamily: FontConstant.cairo,
              color: AppColors.textPrimary,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          Text(
            loc.checkout_success_message,
            style: getRegularStyle(
              fontSize: FontSize.size16,
              fontFamily: FontConstant.cairo,
              color: AppColors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context, true),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.primary,
                    side: const BorderSide(color: AppColors.primary),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    loc.checkout_go_home,
                    style: getMediumStyle(
                      fontSize: FontSize.size14,
                      fontFamily: FontConstant.cairo,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context, true);
                    // Navigate to my package page
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    loc.checkout_view_package,
                    style: getMediumStyle(
                      fontSize: FontSize.size14,
                      fontFamily: FontConstant.cairo,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
