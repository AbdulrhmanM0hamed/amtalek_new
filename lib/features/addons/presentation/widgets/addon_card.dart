import 'package:flutter/material.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../../../generated/app_localizations.dart';
import '../../data/models/addon_model.dart';

class AddonCard extends StatelessWidget {
  final AddonModel addon;
  final int quantity;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  const AddonCard({
    super.key,
    required this.addon,
    required this.quantity,
    required this.onIncrement,
    required this.onDecrement,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isSelected = quantity > 0;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isSelected ? AppColors.primary : AppColors.borderColor,
          width: isSelected ? 2 : 1,
        ),
        boxShadow: isSelected
            ? [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha:0.15),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ]
            : [
                BoxShadow(
                  color: Colors.black.withValues(alpha:0.04),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
      ),
      child: Row(
        children: [
          // Icon
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: isSelected 
                  ? AppColors.primary.withValues(alpha:0.2) 
                  : AppColors.primarySecondary.withValues(alpha:0.1) ,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              _getIconForAddon(addon.name),
              color: isSelected ? AppColors.primary : AppColors.textSecondary,
              size: 28,
            ),
          ),
          const SizedBox(width: 14),
          // Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  addon.name,
                  style: getBoldStyle(
                    fontSize: FontSize.size15,
                    fontFamily: FontConstant.cairo,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(
                      '${addon.price} ${l10n.currency_egp}',
                      style: getBoldStyle(
                        fontSize: FontSize.size16,
                        fontFamily: FontConstant.cairo,
                        color: AppColors.primary,
                      ),
                    ),
                    Text(
                      ' / ${l10n.per_unit}',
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
          ),
          // Quantity Controls
          Container(
            decoration: BoxDecoration(
              color: AppColors.lightGrey,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Decrement
                _buildQuantityButton(
                  icon: Icons.remove,
                  onTap: quantity > 0 ? onDecrement : null,
                  isEnabled: quantity > 0,
                ),
                // Quantity
                Container(
                  constraints: const BoxConstraints(minWidth: 40),
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Text(
                    quantity.toString(),
                    textAlign: TextAlign.center,
                    style: getBoldStyle(
                      fontSize: FontSize.size16,
                      fontFamily: FontConstant.cairo,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
                // Increment
                _buildQuantityButton(
                  icon: Icons.add,
                  onTap: onIncrement,
                  isEnabled: true,
                  isPrimary: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuantityButton({
    required IconData icon,
    required VoidCallback? onTap,
    required bool isEnabled,
    bool isPrimary = false,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: isPrimary && isEnabled 
                ? AppColors.primary 
                : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            icon,
            size: 20,
            color: !isEnabled 
                ? AppColors.textSecondary.withValues(alpha:0.4)
                : isPrimary 
                    ? Colors.white 
                    : AppColors.textPrimary,
          ),
        ),
      ),
    );
  }

  IconData _getIconForAddon(String name) {
    final nameLower = name.toLowerCase();
    if (nameLower.contains('featured') || nameLower.contains('مميز')) {
      return Icons.star_rounded;
    } else if (nameLower.contains('normal') || nameLower.contains('عادي')) {
      return Icons.home_rounded;
    } else if (nameLower.contains('message') || nameLower.contains('رسال')) {
      return Icons.message_rounded;
    } else if (nameLower.contains('project') || nameLower.contains('مشروع')) {
      return Icons.apartment_rounded;
    } else if (nameLower.contains('job') || nameLower.contains('وظيف')) {
      return Icons.work_rounded;
    } else if (nameLower.contains('lead') || nameLower.contains('عميل')) {
      return Icons.people_rounded;
    }
    return Icons.add_box_rounded;
  }
}
