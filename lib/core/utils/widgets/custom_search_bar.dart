import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../theme/app_colors.dart';
import '../constant/styles_manger.dart';
import '../constant/font_manger.dart';

/// A reusable search bar widget with consistent styling
class CustomSearchBar extends StatelessWidget {
  final TextEditingController? controller;
  final String hintText;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;
  final VoidCallback? onFilterTap;
  final VoidCallback? onClear;
  final bool showFilterButton;
  final bool readOnly;
  final bool showClearButton;

  const CustomSearchBar({
  super.key,
    this.controller,
    required this.hintText,
    this.onChanged,
    this.onTap,
    this.onFilterTap,
    this.onClear,
    this.showFilterButton = true,
    this.readOnly = false,
    this.showClearButton = true,
  });

  @override
  Widget build(BuildContext context) {
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final hasText = controller?.text.isNotEmpty ?? false;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Row(
        children: [
          // Search Field
          Expanded(
            child: GestureDetector(
              onTap: readOnly ? onTap : null,
              child: Container(
                height: 48,
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: Colors.grey.withValues(alpha:0.2),
                    width: 1,
                  ),
                ),
                child: readOnly
                    ? _buildReadOnlyContent(isRtl)
                    : _buildTextField(isRtl, hasText),
              ),
            ),
          ),
          // Filter Button
          if (showFilterButton) ...[
            const SizedBox(width: 12),
            GestureDetector(
              onTap: onFilterTap,
              child: Container(
                height: 48,
                width: 48,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withValues(alpha:0.2),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: const Icon(Icons.tune, color: Colors.white, size: 20),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildReadOnlyContent(bool isRtl) {
    return AbsorbPointer(
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: SvgPicture.asset(
              "assets/icons/search-normal.svg",
              colorFilter: ColorFilter.mode(
                Colors.grey[500]!,
                BlendMode.srcIn,
              ),
            ),
          ),
          Expanded(
            child: Text(
              hintText,
              style: getRegularStyle(
                fontSize: FontSize.size14,
                fontFamily: FontConstant.cairo,
                color: Colors.grey[500],
              ),
              textAlign: isRtl ? TextAlign.right : TextAlign.left,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField(bool isRtl, bool hasText) {
    return TextField(
      controller: controller,
      textAlign: isRtl ? TextAlign.right : TextAlign.left,
      textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
      onChanged: onChanged,
      textInputAction: TextInputAction.search,
      style: getMediumStyle(
        fontSize: FontSize.size14,
        fontFamily: FontConstant.cairo,
        color: AppColors.textPrimary,
      ),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: getRegularStyle(
          fontSize: FontSize.size14,
          fontFamily: FontConstant.cairo,
          color: Colors.grey[500],
        ),
        prefixIcon: Padding(
          padding: const EdgeInsets.all(12.0),
          child: SvgPicture.asset(
            "assets/icons/search-normal.svg",
            colorFilter: ColorFilter.mode(
              Colors.grey[500]!,
              BlendMode.srcIn,
            ),
          ),
        ),
        suffixIcon: showClearButton && hasText
            ? IconButton(
                onPressed: () {
                  controller?.clear();
                  onClear?.call();
                },
                icon: Icon(
                  Icons.close_rounded,
                  color: Colors.grey[400],
                  size: 20,
                ),
              )
            : null,
        border: InputBorder.none,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
      ),
    );
  }
}
