import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../../core/utils/theme/app_colors.dart';
import '../../../../../core/utils/constant/styles_manger.dart';
import '../../../../../core/utils/constant/font_manger.dart';
import '../../../../../generated/app_localizations.dart';
import '../../../data/models/property_settings_models.dart';
import '../../../data/models/submit_property_form_data.dart';
import '../../cubit/submit_property_cubit.dart';

class PropertyTypeStep extends StatelessWidget {
  final List<PropertyType> propertyTypes;
  final SubmitPropertyFormData formData;

  const PropertyTypeStep({
    super.key,
    required this.propertyTypes,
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
            l10n.select_property_type,
            style: getBoldStyle(
              fontSize: FontSize.size18,
              fontFamily: FontConstant.cairo,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.select_property_type_desc,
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
            itemCount: propertyTypes.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final type = propertyTypes[index];
              final isSelected = formData.propertyType?.id == type.id;
              
              return _PropertyTypeCard(
                propertyType: type,
                isSelected: isSelected,
                locale: locale,
                onTap: () {
                  context.read<SubmitPropertyCubit>().selectPropertyType(type);
                },
              );
            },
          ),
        ],
      ),
    );
  }
}

class _PropertyTypeCard extends StatelessWidget {
  final PropertyType propertyType;
  final bool isSelected;
  final String locale;
  final VoidCallback onTap;

  const _PropertyTypeCard({
    required this.propertyType,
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
          color: isSelected ? AppColors.primary.withValues(alpha:0.1) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.borderColor,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            if (propertyType.image.isNotEmpty)
              CachedNetworkImage(
                imageUrl: propertyType.image,
                width: 40,
                height: 40,
                errorWidget: (_, __, ___) => Icon(
                  Icons.home_work_outlined,
                  size: 40,
                  color: isSelected ? AppColors.primary : AppColors.textSecondary,
                ),
              )
            else
              Icon(
                Icons.home_work_outlined,
                size: 40,
                color: isSelected ? AppColors.primary : AppColors.textSecondary,
              ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                propertyType.getLocalizedName(locale),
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
}
