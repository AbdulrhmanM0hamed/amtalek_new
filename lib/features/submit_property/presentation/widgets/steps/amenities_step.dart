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

class AmenitiesStep extends StatelessWidget {
  final List<PropertyAmenity> amenities;
  final SubmitPropertyFormData formData;

  const AmenitiesStep({
    super.key,
    required this.amenities,
    required this.formData,
  });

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
            l10n.amenities,
            style: getBoldStyle(
              fontSize: FontSize.size18,
              fontFamily: FontConstant.cairo,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.amenities_desc,
            style: getRegularStyle(
              fontSize: FontSize.size14,
              fontFamily: FontConstant.cairo,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 24),
          
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.9,
            ),
            itemCount: amenities.length,
            itemBuilder: (context, index) {
              final amenity = amenities[index];
              final isSelected = formData.selectedAmenityIds.contains(amenity.id);
              
              return _AmenityCard(
                amenity: amenity,
                isSelected: isSelected,
                locale: locale,
                onTap: () => cubit.toggleAmenity(amenity.id),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _AmenityCard extends StatelessWidget {
  final PropertyAmenity amenity;
  final bool isSelected;
  final String locale;
  final VoidCallback onTap;

  const _AmenityCard({
    required this.amenity,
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
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary.withValues(alpha:0.1) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.borderColor,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Stack(
          children: [
            Center(
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (amenity.image.isNotEmpty)
                      CachedNetworkImage(
                        imageUrl: amenity.image,
                        width: 36,
                        height: 36,
                        color: isSelected ? AppColors.primary : AppColors.textSecondary,
                        errorWidget: (_, __, ___) => Icon(
                          Icons.check_circle_outline,
                          size: 36,
                          color: isSelected ? AppColors.primary : AppColors.textSecondary,
                        ),
                      )
                    else
                      Icon(
                        Icons.check_circle_outline,
                        size: 36,
                        color: isSelected ? AppColors.primary : AppColors.textSecondary,
                      ),
                    const SizedBox(height: 8),
                    Text(
                      amenity.getLocalizedName(locale),
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: getMediumStyle(
                        fontSize: FontSize.size11,
                        fontFamily: FontConstant.cairo,
                        color: isSelected ? AppColors.primary : AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (isSelected)
              const Positioned(
                top: 4,
                right: 4,
                child: Icon(Icons.check_circle, color: AppColors.primary, size: 16),
              ),
          ],
        ),
      ),
    );
  }
}
