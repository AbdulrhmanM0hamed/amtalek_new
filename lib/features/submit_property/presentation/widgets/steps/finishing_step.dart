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

class FinishingStep extends StatelessWidget {
  final List<FinishingType> finishingTypes;
  final List<ReceptionFloorType> receptionTypes;
  final SubmitPropertyFormData formData;

  const FinishingStep({
    super.key,
    required this.finishingTypes,
    required this.receptionTypes,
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
            l10n.finishing_type,
            style: getBoldStyle(
              fontSize: FontSize.size18,
              fontFamily: FontConstant.cairo,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 16),
          
          // Finishing Types Grid
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.9,
            ),
            itemCount: finishingTypes.length,
            itemBuilder: (context, index) {
              final finishing = finishingTypes[index];
              final isSelected = formData.finishing?.id == finishing.id;
              
              return _SelectableCard(
                label: finishing.getLocalizedName(locale),
                imageUrl: finishing.image,
                isSelected: isSelected,
                onTap: () => cubit.selectFinishing(finishing),
              );
            },
          ),
          
          const SizedBox(height: 16),
          
          // Reception Floor Type
          Text(
            l10n.reception_floor_type,
            style: getBoldStyle(
              fontSize: FontSize.size18,
              fontFamily: FontConstant.cairo,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 16),
          
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.9,
            ),
            itemCount: receptionTypes.length,
            itemBuilder: (context, index) {
              final reception = receptionTypes[index];
              final isSelected = formData.receptionFloorType?.id == reception.id;
              
              return _SelectableCard(
                label: reception.getLocalizedName(locale),
                imageUrl: reception.image,
                isSelected: isSelected,
                onTap: () => cubit.selectReceptionFloorType(reception),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _SelectableCard extends StatelessWidget {
  final String label;
  final String imageUrl;
  final bool isSelected;
  final VoidCallback onTap;

  const _SelectableCard({
    required this.label,
    required this.imageUrl,
    required this.isSelected,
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
                    if (imageUrl.isNotEmpty)
                      CachedNetworkImage(
                        imageUrl: imageUrl,
                        width: 40,
                        height: 40,
                        errorWidget: (_, __, ___) => Icon(
                          Icons.format_paint_outlined,
                          size: 36,
                          color: isSelected ? AppColors.primary : AppColors.textSecondary,
                        ),
                      )
                    else
                      Icon(
                        Icons.format_paint_outlined,
                        size: 36,
                        color: isSelected ? AppColors.primary : AppColors.textSecondary,
                      ),
                    const SizedBox(height: 8),
                    Text(
                      label,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: getMediumStyle(
                        fontSize: FontSize.size12,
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
