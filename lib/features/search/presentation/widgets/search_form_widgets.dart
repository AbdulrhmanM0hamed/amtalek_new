import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:amtalek_new/core/utils/theme/app_colors.dart';
import 'package:amtalek_new/core/utils/constant/styles_manger.dart';
import 'package:amtalek_new/core/utils/constant/font_manger.dart';
import 'searchable_dropdown_sheet.dart';

class SearchFormWidgets {
  
  static Widget buildSectionTitle(String title, IconData icon) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColors.primary.withValues(alpha: 0.15),
                AppColors.primary.withValues(alpha: 0.08),
              ],
            ),
            borderRadius: BorderRadius.circular(10),
          ),
          child: FaIcon(
            icon,
            size: 14,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(width: 10),
        Text(
          title,
          style: getBoldStyle(
            fontFamily: FontConstant.cairo,
            fontSize: FontSize.size15,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }

  static Widget buildCustomDropdown({
    required String? value,
    required List<String> items,
    required String hint,
    required IconData icon,
    required ValueChanged<String?> onChanged,
    bool enableSearch = false,
    required BuildContext context,
  }) {
    if (enableSearch) {
      return _buildSearchableDropdown(
        value: value,
        items: items,
        hint: hint,
        icon: icon,
        onChanged: onChanged,
        context: context,
      );
    }
    
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            value: value,
            hint: Row(
              children: [
                FaIcon(
                  icon,
                  size: 14,
                  color: AppColors.primary,
                ),
                const SizedBox(width: 12),
                Text(
                  hint,
                  style: getRegularStyle(
                    fontFamily: FontConstant.cairo,
                    fontSize: FontSize.size14,
                    color: AppColors.textLight70,
                  ),
                ),
              ],
            ),
            isExpanded: true,
            icon: FaIcon(
              FontAwesomeIcons.chevronDown,
              size: 12,
              color: AppColors.primary,
            ),
            items: items.map((item) {
              return DropdownMenuItem(
                value: item,
                child: Row(
                  children: [
                    FaIcon(
                      icon,
                      size: 12,
                      color: AppColors.primary.withValues(alpha: 0.6),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      item,
                      style: getRegularStyle(
                        fontFamily: FontConstant.cairo,
                        fontSize: FontSize.size14,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
            onChanged: onChanged,
            dropdownColor: Colors.white,
            borderRadius: BorderRadius.circular(12),
            elevation: 8,
          ),
        ),
      ),
    );
  }

  static Widget _buildSearchableDropdown({
    required String? value,
    required List<String> items,
    required String hint,
    required IconData icon,
    required ValueChanged<String?> onChanged,
    required BuildContext context,
  }) {
    return GestureDetector(
      onTap: () => _openSearchableDropdown(
        items: items,
        hint: hint,
        icon: icon,
        selectedValue: value,
        onChanged: onChanged,
        context: context,
      ),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.grey[50],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: AppColors.primary.withValues(alpha: 0.2),
            width: 1,
          ),
        ),
        child: Row(
          children: [
            FaIcon(
              icon,
              size: 14,
              color: AppColors.primary,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                value ?? hint,
                style: getRegularStyle(
                  fontFamily: FontConstant.cairo,
                  fontSize: FontSize.size14,
                  color: value != null ? AppColors.textPrimary : AppColors.textLight70,
                ),
              ),
            ),
            FaIcon(
              FontAwesomeIcons.chevronDown,
              size: 12,
              color: AppColors.primary,
            ),
          ],
        ),
      ),
    );
  }

  static void _openSearchableDropdown({
    required List<String> items,
    required String hint,
    required IconData icon,
    required String? selectedValue,
    required ValueChanged<String?> onChanged,
    required BuildContext context,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => SearchableDropdownSheet(
        items: items,
        hint: hint,
        icon: icon,
        selectedValue: selectedValue,
        onChanged: (value) {
          onChanged(value);
          Navigator.pop(context);
        },
      ),
    );
  }

  static Widget buildNumberSelector({
    required int? value,
    required ValueChanged<int?> onChanged,
    required int max,
  }) {
    return Row(
      children: List.generate(6, (index) {
        final number = index + 1; // يبدأ من 1
        final isSelected = value == number;
        final displayText = index == 5 ? '+6' : number.toString(); // آخر كارت يعرض +6
        
        return Expanded(
          child: GestureDetector(
            onTap: () => onChanged(isSelected ? null : number),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 2),
              padding: const EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                gradient: isSelected ? LinearGradient(
                  colors: [
                    AppColors.primary,
                    AppColors.primary.withValues(alpha: 0.8),
                  ],
                ) : null,
                color: isSelected ? null : Colors.grey[50],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: isSelected ? AppColors.primary : Colors.grey[200]!,
                  width: 1,
                ),
              ),
              child: Text(
                displayText,
                textAlign: TextAlign.center,
                style: getMediumStyle(
                  fontFamily: FontConstant.cairo,
                  fontSize: FontSize.size13,
                  color: isSelected ? Colors.white : AppColors.textPrimary,
                ),
              ),
            ),
          ),
        );
      }),
    );
  }

  static Widget buildInputField({
    required String hintText,
    required IconData icon,
    required ValueChanged<String> onChanged,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: TextField(
        keyboardType: TextInputType.number,
        onChanged: onChanged,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: getRegularStyle(
            fontFamily: FontConstant.cairo,
            fontSize: FontSize.size12,
            color: AppColors.textLight70,
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.all(12),
          prefixIcon: Padding(
            padding: const EdgeInsets.all(12),
            child: FaIcon(
              icon,
              size: 14,
              color: AppColors.primary.withValues(alpha: 0.6),
            ),
          ),
        ),
      ),
    );
  }

  static Widget buildSimpleDropdown({
    required String? value,
    required List<String> items,
    required String hint,
    required ValueChanged<String?> onChanged,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          hint: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              hint,
              style: getRegularStyle(
                fontFamily: FontConstant.cairo,
                fontSize: FontSize.size12,
                color: AppColors.textLight70,
              ),
            ),
          ),
          isExpanded: true,
          items: items.map((item) {
            return DropdownMenuItem(
              value: item,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  item,
                  style: getRegularStyle(
                    fontFamily: FontConstant.cairo,
                    fontSize: FontSize.size12,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  static Widget buildQuickOption({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
    IconData? icon,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          gradient: isSelected ? LinearGradient(
            colors: [
              AppColors.primary,
              AppColors.primary.withValues(alpha: 0.8),
            ],
          ) : null,
          color: isSelected ? null : Colors.grey[50],
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: isSelected ? AppColors.primary : Colors.grey[200]!,
            width: 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              FaIcon(
                icon,
                size: 10,
                color: isSelected ? Colors.white : AppColors.primary.withValues(alpha: 0.6),
              ),
              const SizedBox(width: 6),
            ],
            Text(
              label,
              style: getMediumStyle(
                fontFamily: FontConstant.cairo,
                fontSize: FontSize.size11,
                color: isSelected ? Colors.white : AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
