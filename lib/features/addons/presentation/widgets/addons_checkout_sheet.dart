import 'package:amtalek_new/core/utils/common/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../../../core/utils/animations/custom_progress_indcator.dart';
import '../../../../generated/app_localizations.dart';
import '../cubit/addons_cubit.dart';
import '../cubit/addons_state.dart';

class AddonsCheckoutSheet extends StatefulWidget {
  const AddonsCheckoutSheet({super.key});

  @override
  State<AddonsCheckoutSheet> createState() => _AddonsCheckoutSheetState();
}

class _AddonsCheckoutSheetState extends State<AddonsCheckoutSheet> {
  String _selectedPaymentType = 'cash';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return BlocBuilder<AddonsCubit, AddonsState>(
      builder: (context, state) {
        if (state is! AddonsLoaded &&
            state is! AddonsCheckoutLoading &&
            state is! AddonsCheckoutError) {
          return const SizedBox.shrink();
        }

        final addons = state is AddonsLoaded
            ? state.addons
            : state is AddonsCheckoutLoading
            ? state.addons
            : (state as AddonsCheckoutError).addons;
        final cart = state is AddonsLoaded
            ? state.cart
            : state is AddonsCheckoutLoading
            ? state.cart
            : (state as AddonsCheckoutError).cart;

        double totalPrice = 0;
        for (final entry in cart.entries) {
          final addon = addons.firstWhere((a) => a.id == entry.key);
          totalPrice += addon.priceDouble * entry.value;
        }

        final isLoading = state is AddonsCheckoutLoading;

        return Stack(
          children: [
            Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Handle
                  Container(
                    margin: const EdgeInsets.only(top: 12),
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  // Title
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withValues(alpha:0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.receipt_long_rounded,
                            color: AppColors.primary,
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          l10n.order_summary,
                          style: getBoldStyle(
                            fontSize: FontSize.size18,
                            fontFamily: FontConstant.cairo,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Divider(height: 1),
                  // Cart Items
                  Flexible(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Items List
                          ...cart.entries.map((entry) {
                            final addon = addons.firstWhere(
                              (a) => a.id == entry.key,
                            );
                            final itemTotal = addon.priceDouble * entry.value;
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: Row(
                                children: [
                                  Container(
                                    width: 44,
                                    height: 44,
                                    decoration: BoxDecoration(
                                      color: AppColors.primary.withValues(alpha:0.2),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Center(
                                      child: Text(
                                        '${entry.value}x',
                                        style: getBoldStyle(
                                          fontSize: FontSize.size17,
                                          fontFamily: FontConstant.cairo,
                                          color: AppColors.primary,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      addon.name,
                                      style: getMediumStyle(
                                        fontSize: FontSize.size14,
                                        fontFamily: FontConstant.cairo,
                                        color: AppColors.textPrimary,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    '${itemTotal.toStringAsFixed(0)} ${l10n.currency_egp}',
                                    style: getBoldStyle(
                                      fontSize: FontSize.size14,
                                      fontFamily: FontConstant.cairo,
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }),
                          const SizedBox(height: 16),
                          // Total
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: AppColors.primary.withValues(alpha:0.05),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: AppColors.primary.withValues(alpha:0.1),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  l10n.total,
                                  style: getMediumStyle(
                                    fontSize: FontSize.size16,
                                    fontFamily: FontConstant.cairo,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                                Text(
                                  '${totalPrice.toStringAsFixed(0)} ${l10n.currency_egp}',
                                  style: getBoldStyle(
                                    fontSize: FontSize.size20,
                                    fontFamily: FontConstant.cairo,
                                    color: AppColors.primary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 24),
                          // Payment Method
                          Text(
                            l10n.payment_method,
                            style: getBoldStyle(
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
                                  icon: Icons.payments_rounded,
                                  label: l10n.cash,
                                  value: 'cash',
                                  enabled: !isLoading,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: _buildPaymentOption(
                                  icon: Icons.credit_card_rounded,
                                  label: l10n.visa,
                                  value: 'visa',
                                  enabled: !isLoading,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  // Checkout Button
                  SafeArea(
                    top: false,
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: SizedBox(
                        width: double.infinity,
                        child: CustomButton(
                          prefix: const Icon(Icons.check_circle_rounded, size: 22, color: AppColors.white),
                          onPressed: isLoading
                              ? null
                              : () => context.read<AddonsCubit>().checkout(
                                    _selectedPaymentType,
                                  ),
                          text: l10n.confirm_purchase,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Loading Overlay
            if (isLoading)
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha:0.8),
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                  ),
                  child: const CustomProgressIndicator(size: 80),
                ),
              ),
          ],
        );
      },
    );
  }

  Widget _buildPaymentOption({
    required IconData icon,
    required String label,
    required String value,
    bool enabled = true,
  }) {
    final isSelected = _selectedPaymentType == value;

    return GestureDetector(
      onTap: enabled ? () => setState(() => _selectedPaymentType = value) : null,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary.withValues(alpha:0.1) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.borderColor,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: isSelected ? AppColors.primary : AppColors.textSecondary,
              size: 24,
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: getMediumStyle(
                fontSize: FontSize.size14,
                fontFamily: FontConstant.cairo,
                color: isSelected ? AppColors.primary : AppColors.textPrimary,
              ),
            ),
            if (isSelected) ...[
              const SizedBox(width: 8),
              const Icon(
                Icons.check_circle,
                color: AppColors.primary,
                size: 18,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
