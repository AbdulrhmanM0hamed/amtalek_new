import 'package:flutter/material.dart';
import '../../../../generated/app_localizations.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../../../core/utils/common/custom_button.dart';
import '../../../../core/utils/widgets/custom_snackbar.dart';
import '../../data/models/package_model.dart';
import 'package_checkout_sheet.dart';

class PackageCard extends StatelessWidget {
  final PackageModel package;
  final bool isYearly;
  final VoidCallback? onSubscribe;

  const PackageCard({
    super.key,
    required this.package,
    required this.isYearly,
    this.onSubscribe,
  });

  Color _getPackageAccentColor() {
    final name = package.name.toLowerCase();

    if (package.isFree || name.contains('free') || name.contains('مجانا') || name.contains('مجاني')) {
      return const Color(0xFF2EAD5A);
    }

    if (name.contains('gold') || name.contains('ذهبي')) {
      return const Color(0xFFF4B400);
    }

    if (package.isFeatured || name.contains('featured') || name.contains('مميز') || name.contains('مميزة')) {
      return const Color(0xFF7B3FE4);
    }

    if (package.isPro || name.contains('pro') || name.contains('محترف')) {
      return const Color(0xFF1E88E5);
    }

    if (package.isBasic || name.contains('basic') || name.contains('أساسي') || name.contains('normal') || name.contains('عادي')) {
      return const Color(0xFFE44B3A);
    }

    return AppColors.primary;
  }

  void _handleSubscribe(BuildContext context) async {
    final result = await PackageCheckoutSheet.show(
      context,
      package: package,
      isYearly: isYearly,
    );
    
    // If result is a String, it's an error message
    if (result is String && result.isNotEmpty && context.mounted) {
      CustomSnackbar.showError(
        context: context,
        message: result,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final price = isYearly ? package.yearlyPrice : package.monthlyPrice;
    final accentColor = _getPackageAccentColor();
    const headerHeight = 130.0;
    const badgeSize = 100.0;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: accentColor.withValues(alpha: 0.18),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Stack(
            alignment: Alignment.topCenter,
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Header
                  _buildHeader(context, accentColor, loc, headerHeight),
                  const SizedBox(height: badgeSize / 3 + 14),
                  // Addons List
                  _buildAddonsList(context),
                  // Subscribe Button
                  _buildSubscribeButton(context, accentColor, loc),
                ],
              ),
              // Price Badge
              Positioned(
                top: headerHeight - (badgeSize / 2),
                left: 0,
                right: 0,
                child: Center(
                  child: _buildPriceSection(
                    context,
                    price,
                    accentColor,
                    loc,
                    badgeSize,
                  ),
                ),
              ),
              // Featured Badge (Most Popular)
              if (package.isFeatured)
                Positioned(
                  top: 0,
                  right: 0,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.amber,
                      borderRadius: const BorderRadius.only(
                        topRight: Radius.circular(20),
                        bottomLeft: Radius.circular(12),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.amber.withValues(alpha: 0.4),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.star_rounded, size: 14),
                        const SizedBox(width: 4),
                        Text(
                          loc.package_most_popular,
                          style: getBoldStyle(
                            fontSize: FontSize.size12,
                            fontFamily: FontConstant.cairo,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(
    BuildContext context,
    Color accentColor,
    AppLocalizations loc,
    double headerHeight,
  ) {
    return Container(
      height: headerHeight,
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 50),
      color: accentColor,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          // Package Name
          Text(
            package.name,
            style: getBoldStyle(
              fontSize: FontSize.size22,
              fontFamily: FontConstant.cairo,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 6),
          // Subtitle
          Text(
            package.subTitle,
            style: getRegularStyle(
              fontSize: FontSize.size12,
              fontFamily: FontConstant.cairo,
              color: Colors.white.withValues(alpha: 0.9),
            ),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildPriceSection(
    BuildContext context,
    double price,
    Color accentColor,
    AppLocalizations loc,
    double badgeSize,
  ) {
    final displayPrice = price.toStringAsFixed(1);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: badgeSize,
          height: badgeSize,
          decoration: BoxDecoration(
            color: accentColor,
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 6),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.12),
                blurRadius: 14,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  displayPrice,
                  style: getBoldStyle(
                    fontSize: FontSize.size18,
                    fontFamily: FontConstant.cairo,
                    color: Colors.white,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  '${loc.currency_egp}/${isYearly ? loc.package_year : loc.package_month}',
                  style: getRegularStyle(
                    fontSize: FontSize.size10,
                    fontFamily: FontConstant.cairo,
                    color: Colors.white.withValues(alpha: 0.9),
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
        // Savings Badge for yearly
        if (isYearly && package.yearlySavingsPercent > 0)
          Container(
            margin: const EdgeInsets.only(top: 8),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
            decoration: BoxDecoration(
              color: Colors.green.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: Colors.green.withValues(alpha: 0.35),
              ),
            ),
            child: Text(
              '${loc.package_save} ${package.yearlySavingsPercent.toStringAsFixed(0)}%',
              style: getSemiBoldStyle(
                fontSize: FontSize.size11,
                fontFamily: FontConstant.cairo,
                color: Colors.green.shade700,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildAddonsList(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
      child: Column(
        children: List.generate(package.addons.length, (index) {
          final addon = package.addons[index];
          final isAvailable = addon.hasQuantity;
          final qtyText = addon.isUnlimited ? '∞' : addon.quantity;

          return Container(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: index.isOdd ? Colors.grey.shade100 : Colors.transparent,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    '${addon.title} : $qtyText',
                    style: getRegularStyle(
                      fontSize: FontSize.size14,
                      fontFamily: FontConstant.cairo,
                      color: AppColors.textPrimary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 10),
                Icon(
                  isAvailable ? Icons.check_circle_rounded : Icons.cancel_rounded,
                  size: 20,
                  color: isAvailable ? const Color(0xFF2EAD5A) : const Color(0xFFE44B3A),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _buildSubscribeButton(
      BuildContext context, Color accentColor, AppLocalizations loc) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: CustomButton(
        text: package.isFree ? loc.package_get_started : loc.package_subscribe_now,
        onPressed: () => _handleSubscribe(context),
        backgroundColor: accentColor,
        textColor: Colors.white,
        height: 50,
      ),
    );
  }
}
