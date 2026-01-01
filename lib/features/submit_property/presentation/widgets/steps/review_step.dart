import 'package:flutter/material.dart';
import '../../../../../core/utils/theme/app_colors.dart';
import '../../../../../core/utils/constant/styles_manger.dart';
import '../../../../../core/utils/constant/font_manger.dart';
import '../../../../../generated/app_localizations.dart';
import '../../../data/models/submit_property_form_data.dart';

class ReviewStep extends StatelessWidget {
  final SubmitPropertyFormData formData;

  const ReviewStep({super.key, required this.formData});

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
            l10n.review_property,
            style: getBoldStyle(
              fontSize: FontSize.size18,
              fontFamily: FontConstant.cairo,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.review_property_desc,
            style: getRegularStyle(
              fontSize: FontSize.size14,
              fontFamily: FontConstant.cairo,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 24),
          
          // Primary Image Preview
          if (formData.primaryImage != null) ...[
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.file(
                formData.primaryImage!,
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 24),
          ],
          
          // Property Info Card
          _ReviewCard(
            title: l10n.property_info,
            children: [
              _ReviewItem(label: l10n.purpose, value: formData.purpose?.getLocalizedName(locale) ?? '-'),
              _ReviewItem(label: l10n.category, value: formData.category?.getLocalizedName(locale) ?? '-'),
              _ReviewItem(label: l10n.property_type, value: formData.propertyType?.getLocalizedName(locale) ?? '-'),
            ],
          ),
          const SizedBox(height: 16),
          
          // Location Card
          _ReviewCard(
            title: l10n.location,
            children: [
              _ReviewItem(label: l10n.country, value: formData.countryName ?? '-'),
              _ReviewItem(label: l10n.city, value: formData.cityName ?? '-'),
              _ReviewItem(label: l10n.region, value: formData.regionName ?? '-'),
              if (formData.subRegionName != null)
                _ReviewItem(label: l10n.sub_region, value: formData.subRegionName!),
            ],
          ),
          const SizedBox(height: 16),
          
          // Details Card
          _ReviewCard(
            title: l10n.details,
            children: [
              _ReviewItem(label: l10n.title_en, value: formData.titleEn.isEmpty ? '-' : formData.titleEn),
              _ReviewItem(label: l10n.title_ar, value: formData.titleAr.isEmpty ? '-' : formData.titleAr),
              _ReviewItem(label: l10n.address_en, value: formData.addressEn.isEmpty ? '-' : formData.addressEn),
              _ReviewItem(label: l10n.address_ar, value: formData.addressAr.isEmpty ? '-' : formData.addressAr),
            ],
          ),
          const SizedBox(height: 16),
          
          // Finishing Card
          _ReviewCard(
            title: l10n.finishing,
            children: [
              _ReviewItem(label: l10n.finishing_type, value: formData.finishing?.getLocalizedName(locale) ?? '-'),
              if (formData.receptionFloorType != null)
                _ReviewItem(label: l10n.reception_floor_type, value: formData.receptionFloorType!.getLocalizedName(locale)),
            ],
          ),
          const SizedBox(height: 16),
          
          // Amenities Card
          if (formData.selectedAmenityIds.isNotEmpty)
            _ReviewCard(
              title: l10n.amenities,
              children: [
                _ReviewItem(
                  label: l10n.selected_amenities,
                  value: '${formData.selectedAmenityIds.length} ${l10n.amenities_selected}',
                ),
              ],
            ),
          const SizedBox(height: 16),
          
          // Pricing Card
          _ReviewCard(
            title: l10n.pricing,
            children: [
              _ReviewItem(label: l10n.for_what, value: _getForWhatLabel(formData.forWhat, l10n)),
              _ReviewItem(label: l10n.currency, value: formData.currency?.getLocalizedName(locale) ?? '-'),
              if (formData.salePrice != null)
                _ReviewItem(label: l10n.sale_price, value: formData.salePrice!.toStringAsFixed(0)),
              if (formData.rentPrice != null)
                _ReviewItem(label: l10n.rent_price, value: formData.rentPrice!.toStringAsFixed(0)),
              if (formData.rentDuration != null)
                _ReviewItem(label: l10n.rent_duration, value: _getRentDurationLabel(formData.rentDuration!, l10n)),
              _ReviewItem(label: l10n.priority, value: _getPriorityLabel(formData.priority, l10n)),
            ],
          ),
          const SizedBox(height: 16),
          
          // Images Card
          _ReviewCard(
            title: l10n.images,
            children: [
              _ReviewItem(
                label: l10n.primary_image,
                value: formData.primaryImage != null ? l10n.uploaded : l10n.not_uploaded,
              ),
              _ReviewItem(
                label: l10n.slider_images,
                value: '${formData.sliderImages.length} ${l10n.images_uploaded}',
              ),
            ],
          ),
          
          const SizedBox(height: 32),
          
          // Ready to submit message
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.success.withValues(alpha:0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.success.withValues(alpha:0.3)),
            ),
            child: Row(
              children: [
                const Icon(Icons.check_circle, color: AppColors.success),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    l10n.ready_to_submit,
                    style: getMediumStyle(
                      fontSize: FontSize.size14,
                      fontFamily: FontConstant.cairo,
                      color: AppColors.success,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _getForWhatLabel(String forWhat, AppLocalizations l10n) {
    switch (forWhat) {
      case 'for_sale':
        return l10n.for_sale;
      case 'for_rent':
        return l10n.for_rent;
      case 'for_both':
        return l10n.for_both;
      default:
        return '-';
    }
  }

  String _getRentDurationLabel(String duration, AppLocalizations l10n) {
    switch (duration) {
      case 'daily':
        return l10n.daily;
      case 'weekly':
        return l10n.weekly;
      case 'monthly':
        return l10n.monthly;
      case 'yearly':
        return l10n.yearly;
      default:
        return '-';
    }
  }

  String _getPriorityLabel(String priority, AppLocalizations l10n) {
    switch (priority) {
      case 'normal':
        return l10n.normal;
      case 'featured':
        return l10n.featured;
      case 'premium':
        return l10n.premium;
      default:
        return '-';
    }
  }
}

class _ReviewCard extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const _ReviewCard({
    required this.title,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: const BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.vertical(top: Radius.circular(11)),
            ),
            child: Row(
              children: [
                Text(
                  title,
                  style: getMediumStyle(
                    fontSize: FontSize.size14,
                    fontFamily: FontConstant.cairo,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(children: children),
          ),
        ],
      ),
    );
  }
}

class _ReviewItem extends StatelessWidget {
  final String label;
  final String value;

  const _ReviewItem({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: getRegularStyle(
                fontSize: FontSize.size13,
                fontFamily: FontConstant.cairo,
                color: AppColors.textSecondary,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: getMediumStyle(
                fontSize: FontSize.size13,
                fontFamily: FontConstant.cairo,
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
