import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/utils/theme/app_colors.dart';
import '../../../../../core/utils/constant/styles_manger.dart';
import '../../../../../core/utils/constant/font_manger.dart';
import '../../../../../generated/app_localizations.dart';
import '../../../data/models/property_settings_models.dart';
import '../../../data/models/submit_property_form_data.dart';
import '../../cubit/submit_property_cubit.dart';

class PurposeStep extends StatelessWidget {
  final List<PropertyPurpose> purposes;
  final SubmitPropertyFormData formData;

  const PurposeStep({
    super.key,
    required this.purposes,
    required this.formData,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).languageCode;
    
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.select_purpose,
            style: getBoldStyle(
              fontSize: FontSize.size18,
              fontFamily: FontConstant.cairo,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.select_purpose_desc,
            style: getRegularStyle(
              fontSize: FontSize.size14,
              fontFamily: FontConstant.cairo,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 24),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: purposes.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final purpose = purposes[index];
              final isSelected = formData.purpose?.id == purpose.id;
              
              return _PurposeCard(
                purpose: purpose,
                isSelected: isSelected,
                locale: locale,
                onTap: () {
                  context.read<SubmitPropertyCubit>().selectPurpose(purpose);
                },
              );
            },
          ),
        ],
      ),
    );
  }
}

class _PurposeCard extends StatelessWidget {
  final PropertyPurpose purpose;
  final bool isSelected;
  final String locale;
  final VoidCallback onTap;

  const _PurposeCard({
    required this.purpose,
    required this.isSelected,
    required this.locale,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary.withValues(alpha: 0.1) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.borderColor,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary : AppColors.lightGray,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                _getPurposeIcon(purpose.slug),
                color: isSelected ? Colors.white : AppColors.textSecondary,
                size: 24,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                purpose.getLocalizedName(locale),
                style: getMediumStyle(
                  fontSize: FontSize.size16,
                  fontFamily: FontConstant.cairo,
                  color: isSelected ? AppColors.primary : AppColors.textPrimary,
                ),
              ),
            ),
            if (isSelected)
              const Icon(Icons.check_circle, color: AppColors.primary, size: 24),
          ],
        ),
      ),
    );
  }

  IconData _getPurposeIcon(String slug) {
    if (slug.contains('sale')) return Icons.sell_outlined;
    if (slug.contains('rent')) return Icons.key_outlined;
    return Icons.home_outlined;
  }
}
