import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/utils/formatters/price_formatter.dart';
import '../../../../../core/utils/theme/app_colors.dart';
import '../../../../../core/utils/constant/styles_manger.dart';
import '../../../../../core/utils/constant/font_manger.dart';
import '../../../../../generated/app_localizations.dart';
import '../../../../profile/presentation/my_package/cubit/my_package_cubit.dart';
import '../../../../profile/presentation/my_package/cubit/my_package_state.dart';
import '../../../data/models/property_settings_models.dart';
import '../../../data/models/submit_property_form_data.dart';
import '../../cubit/submit_property_cubit.dart';

class PricingStep extends StatefulWidget {
  final List<PropertyCurrency> currencies;
  final SubmitPropertyFormData formData;

  const PricingStep({
    super.key,
    required this.currencies,
    required this.formData,
  });

  @override
  State<PricingStep> createState() => _PricingStepState();
}

class _PricingStepState extends State<PricingStep> {
  late TextEditingController _salePriceController;
  late TextEditingController _rentPriceController;

  @override
  void initState() {
    super.initState();
    _salePriceController = TextEditingController(
      text: widget.formData.salePrice != null 
          ? _formatInitialPrice(widget.formData.salePrice!) 
          : '',
    );
    _rentPriceController = TextEditingController(
      text: widget.formData.rentPrice != null 
          ? _formatInitialPrice(widget.formData.rentPrice!) 
          : '',
    );
  }

  String _formatInitialPrice(double price) {
    if (price == 0) return '';
    // Format without decimals for cleaner display
    return PriceFormatter.formatPrice(price).replaceAll('.00', '');
  }

  @override
  void dispose() {
    _salePriceController.dispose();
    _rentPriceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).languageCode;
    final cubit = context.read<SubmitPropertyCubit>();
    
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.pricing,
            style: getBoldStyle(
              fontSize: FontSize.size18,
              fontFamily: FontConstant.cairo,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.pricing_desc,
            style: getRegularStyle(
              fontSize: FontSize.size14,
              fontFamily: FontConstant.cairo,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 24),
          
          // For What (Sale/Rent/Both)
          Text(
            l10n.for_what,
            style: getMediumStyle(
              fontSize: FontSize.size14,
              fontFamily: FontConstant.cairo,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _ForWhatOption(
                label: l10n.for_sale,
                value: 'for_sale',
                isSelected: widget.formData.forWhat == 'for_sale',
                onTap: () => cubit.updatePricing(forWhat: 'for_sale'),
              ),
              const SizedBox(width: 12),
              _ForWhatOption(
                label: l10n.for_rent,
                value: 'for_rent',
                isSelected: widget.formData.forWhat == 'for_rent',
                onTap: () => cubit.updatePricing(forWhat: 'for_rent'),
              ),
              const SizedBox(width: 12),
              _ForWhatOption(
                label: l10n.for_both,
                value: 'for_both',
                isSelected: widget.formData.forWhat == 'for_both',
                onTap: () => cubit.updatePricing(forWhat: 'for_both'),
              ),
            ],
          ),
          const SizedBox(height: 24),
          
          // Currency
          Text(
            l10n.currency,
            style: getMediumStyle(
              fontSize: FontSize.size14,
              fontFamily: FontConstant.cairo,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.borderColor),
            ),
            child: DropdownButtonFormField<PropertyCurrency>(
              initialValue: widget.formData.currency,
              hint: Text(
                l10n.select_currency,
                style: getRegularStyle(
                  fontSize: FontSize.size14,
                  fontFamily: FontConstant.cairo,
                  color: AppColors.textSecondary,
                ),
              ),
              decoration: const InputDecoration(
                contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                border: InputBorder.none,
              ),
              isExpanded: true,
              items: widget.currencies.map((currency) {
                return DropdownMenuItem<PropertyCurrency>(
                  value: currency,
                  child: Text(
                    currency.getLocalizedName(locale),
                    style: getRegularStyle(
                      fontSize: FontSize.size14,
                      fontFamily: FontConstant.cairo,
                      color: AppColors.textPrimary,
                    ),
                  ),
                );
              }).toList(),
              onChanged: (currency) {
                if (currency != null) cubit.updatePricing(currency: currency);
              },
            ),
          ),
          const SizedBox(height: 24),
          
          // Sale Price
          if (widget.formData.forWhat == 'for_sale' || widget.formData.forWhat == 'for_both') ...[
            _buildPriceField(
              label: l10n.sale_price,
              controller: _salePriceController,
              onChanged: (val) {
                cubit.updatePricing(salePrice: double.tryParse(val));
              },
            ),
            const SizedBox(height: 16),
          ],
          
          // Rent Price & Duration
          if (widget.formData.forWhat == 'for_rent' || widget.formData.forWhat == 'for_both') ...[
            _buildPriceField(
              label: l10n.rent_price,
              controller: _rentPriceController,
              onChanged: (val) {
                cubit.updatePricing(rentPrice: double.tryParse(val));
              },
            ),
            const SizedBox(height: 16),
            
            Text(
              l10n.rent_duration,
              style: getMediumStyle(
                fontSize: FontSize.size14,
                fontFamily: FontConstant.cairo,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _RentDurationOption(
                  label: l10n.daily,
                  value: 'daily',
                  isSelected: widget.formData.rentDuration == 'daily',
                  onTap: () => cubit.updatePricing(rentDuration: 'daily'),
                ),
                _RentDurationOption(
                  label: l10n.monthly,
                  value: 'monthly',
                  isSelected: widget.formData.rentDuration == 'monthly',
                  onTap: () => cubit.updatePricing(rentDuration: 'monthly'),
                ),
                _RentDurationOption(
                  label: l10n.monthly3Months,
                  value: '3_months',
                  isSelected: widget.formData.rentDuration == '3_months',
                  onTap: () => cubit.updatePricing(rentDuration: '3_months'),
                ),
                _RentDurationOption(
                  label: l10n.monthly6Months,
                  value: '6_months',
                  isSelected: widget.formData.rentDuration == '6_months',
                  onTap: () => cubit.updatePricing(rentDuration: '6_months'),
                ),
                _RentDurationOption(
                  label: l10n.monthly9Months,
                  value: '9_months',
                  isSelected: widget.formData.rentDuration == '9_months',
                  onTap: () => cubit.updatePricing(rentDuration: '9_months'),
                ),
                _RentDurationOption(
                  label: l10n.yearly,
                  value: 'yearly',
                  isSelected: widget.formData.rentDuration == 'yearly',
                  onTap: () => cubit.updatePricing(rentDuration: 'yearly'),
                ),
              ],
            ),
            const SizedBox(height: 24),
          ],
          
          // Priority
          Text(
            l10n.priority,
            style: getMediumStyle(
              fontSize: FontSize.size14,
              fontFamily: FontConstant.cairo,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          BlocBuilder<MyPackageCubit, MyPackageState>(
            builder: (context, packageState) {
              int normalRemaining = 0;
              int featuredRemaining = 0;
              
              if (packageState is MyPackageSuccess) {
                final usageDetails = packageState.package.packageUsageDetails;
                for (final detail in usageDetails) {
                  final titleLower = detail.titleEn.toLowerCase();
                  if (titleLower.contains('normal') || titleLower.contains('عادي')) {
                    normalRemaining = detail.remaining;
                  } else if (titleLower.contains('featured') || titleLower.contains('مميز')) {
                    featuredRemaining = detail.remaining;
                  }
                }
              }
              
              return Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  _PriorityOption(
                    label: l10n.normal,
                    value: 'normal',
                    isSelected: widget.formData.priority == 'normal',
                    isAvailable: normalRemaining > 0,
                    remaining: normalRemaining,
                    onTap: normalRemaining > 0 
                        ? () => cubit.updatePricing(priority: 'normal')
                        : null,
                  ),
                  _PriorityOption(
                    label: l10n.featured,
                    value: 'featured',
                    isSelected: widget.formData.priority == 'featured',
                    isAvailable: featuredRemaining > 0,
                    remaining: featuredRemaining,
                    onTap: featuredRemaining > 0 
                        ? () => cubit.updatePricing(priority: 'featured')
                        : null,
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildPriceField({
    required String label,
    required TextEditingController controller,
    required void Function(String) onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: getMediumStyle(
            fontSize: FontSize.size14,
            fontFamily: FontConstant.cairo,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          keyboardType: TextInputType.number,
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
            _PriceInputFormatter(),
          ],
          onChanged: (val) {
            // Parse the formatted value back to number
            final numericValue = val.replaceAll(',', '');
            onChanged(numericValue);
          },
          decoration: InputDecoration(
            hintText: '0',
            hintStyle: getRegularStyle(
              fontSize: FontSize.size14,
              fontFamily: FontConstant.cairo,
              color: AppColors.textSecondary,
            ),
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.all(16),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.borderColor),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.borderColor),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.primary, width: 2),
            ),
          ),
        ),
      ],
    );
  }
}

class _ForWhatOption extends StatelessWidget {
  final String label;
  final String value;
  final bool isSelected;
  final VoidCallback onTap;

  const _ForWhatOption({
    required this.label,
    required this.value,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary : Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: isSelected ? AppColors.primary : AppColors.borderColor,
            ),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: getMediumStyle(
              fontSize: FontSize.size12,
              fontFamily: FontConstant.cairo,
              color: isSelected ? Colors.white : AppColors.textPrimary,
            ),
          ),
        ),
      ),
    );
  }
}

class _RentDurationOption extends StatelessWidget {
  final String label;
  final String value;
  final bool isSelected;
  final VoidCallback onTap;

  const _RentDurationOption({
    required this.label,
    required this.value,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.borderColor,
          ),
        ),
        child: Text(
          label,
          style: getMediumStyle(
            fontSize: FontSize.size12,
            fontFamily: FontConstant.cairo,
            color: isSelected ? Colors.white : AppColors.textPrimary,
          ),
        ),
      ),
    );
  }
}

class _PriorityOption extends StatelessWidget {
  final String label;
  final String value;
  final bool isSelected;
  final bool isAvailable;
  final int remaining;
  final VoidCallback? onTap;

  const _PriorityOption({
    required this.label,
    required this.value,
    required this.isSelected,
    this.isAvailable = true,
    this.remaining = 0,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final remainingText = '${l10n.remaining_count}: $remaining';
    final unavailableText = l10n.unavailable;
    
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          color: !isAvailable 
              ? Colors.grey.shade100
              : isSelected 
                  ? AppColors.primary 
                  : Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: !isAvailable 
                ? Colors.grey.shade300
                : isSelected 
                    ? AppColors.primary 
                    : AppColors.borderColor,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (value == 'featured') ...[
                  Icon(
                    Icons.star,
                    size: 16,
                    color: !isAvailable 
                        ? Colors.grey 
                        : isSelected 
                            ? Colors.white 
                            : Colors.amber,
                  ),
                  const SizedBox(width: 4),
                ],
                Text(
                  label,
                  style: getMediumStyle(
                    fontSize: FontSize.size14,
                    fontFamily: FontConstant.cairo,
                    color: !isAvailable 
                        ? Colors.grey 
                        : isSelected 
                            ? Colors.white 
                            : AppColors.textPrimary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              isAvailable ? remainingText : unavailableText,
              style: getRegularStyle(
                fontSize: FontSize.size10,
                fontFamily: FontConstant.cairo,
                color: !isAvailable 
                    ? Colors.red.shade400 
                    : isSelected 
                        ? Colors.white.withValues(alpha:0.8) 
                        : AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}


/// Custom TextInputFormatter for price formatting with thousand separators
class _PriceInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.text.isEmpty) {
      return newValue;
    }

    // Remove all non-digit characters
    final digitsOnly = newValue.text.replaceAll(RegExp(r'[^\d]'), '');
    
    if (digitsOnly.isEmpty) {
      return const TextEditingValue(
        text: '',
        selection: TextSelection.collapsed(offset: 0),
      );
    }

    // Format with thousand separators
    final number = int.parse(digitsOnly);
    final formatted = _formatWithCommas(number);

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }

  String _formatWithCommas(int number) {
    final str = number.toString();
    final result = StringBuffer();
    final length = str.length;
    
    for (int i = 0; i < length; i++) {
      if (i > 0 && (length - i) % 3 == 0) {
        result.write(',');
      }
      result.write(str[i]);
    }
    
    return result.toString();
  }
}
