import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/utils/theme/app_colors.dart';
import '../../../../../core/utils/constant/styles_manger.dart';
import '../../../../../core/utils/constant/font_manger.dart';
import '../../../../../generated/app_localizations.dart';
import '../../../../location/data/models/country_model.dart';
import '../../../../location/data/models/city_model.dart';
import '../../../../location/data/models/region_model.dart';
import '../../../../location/data/models/sub_region_model.dart';
import '../../cubit/submit_property_cubit.dart';
import '../../cubit/submit_property_state.dart';

class LocationStep extends StatelessWidget {
  final SubmitPropertyStepLoaded state;

  const LocationStep({super.key, required this.state});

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
            l10n.select_location,
            style: getBoldStyle(
              fontSize: FontSize.size18,
              fontFamily: FontConstant.cairo,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.select_location_desc,
            style: getRegularStyle(
              fontSize: FontSize.size14,
              fontFamily: FontConstant.cairo,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 24),
          
          // Country Dropdown
          _buildDropdown<CountryModel>(
            context: context,
            label: l10n.country,
            hint: l10n.select_country,
            value: state.countries.where((c) => c.id == state.formData.countryId).firstOrNull,
            items: state.countries,
            itemLabel: (item) => locale == 'ar' ? item.titleAr : item.titleEn,
            onChanged: (country) {
              if (country != null) cubit.selectCountry(country);
            },
          ),
          const SizedBox(height: 16),
          
          // City Dropdown
          _buildDropdown<CityModel>(
            context: context,
            label: l10n.city,
            hint: l10n.select_city,
            value: state.cities.where((c) => c.id == state.formData.cityId).firstOrNull,
            items: state.cities,
            itemLabel: (item) => locale == 'ar' ? item.titleAr : item.titleEn,
            isLoading: state.isLoadingCities,
            enabled: state.formData.countryId != null,
            onChanged: (city) {
              if (city != null) cubit.selectCity(city);
            },
          ),
          const SizedBox(height: 16),
          
          // Region Dropdown
          _buildDropdown<RegionModel>(
            context: context,
            label: l10n.region,
            hint: l10n.select_region,
            value: state.regions.where((r) => r.id == state.formData.regionId).firstOrNull,
            items: state.regions,
            itemLabel: (item) => item.getLocalizedName(locale),
            isLoading: state.isLoadingRegions,
            enabled: state.formData.cityId != null,
            onChanged: (region) {
              if (region != null) cubit.selectRegion(region);
            },
          ),
          const SizedBox(height: 16),
          
          // Sub Region Dropdown (Optional)
          _buildDropdown<SubRegionModel>(
            context: context,
            label: l10n.sub_region,
            hint: l10n.select_sub_region,
            value: state.subRegions.where((s) => s.id == state.formData.subRegionId).firstOrNull,
            items: state.subRegions,
            itemLabel: (item) => item.getLocalizedName(locale),
            isLoading: state.isLoadingSubRegions,
            enabled: state.formData.regionId != null,
            isOptional: true,
            showEmptyMessage: state.formData.regionId != null && !state.isLoadingSubRegions && state.subRegions.isEmpty,
            emptyMessage: locale == 'ar' ? 'لا يوجد مناطق فرعية متاحة' : 'No sub-regions available',
            onChanged: (subRegion) {
              if (subRegion != null) cubit.selectSubRegion(subRegion);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildDropdown<T>({
    required BuildContext context,
    required String label,
    required String hint,
    required T? value,
    required List<T> items,
    required String Function(T) itemLabel,
    required void Function(T?) onChanged,
    bool isLoading = false,
    bool enabled = true,
    bool isOptional = false,
    bool showEmptyMessage = false,
    String? emptyMessage,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              label,
              style: getMediumStyle(
                fontSize: FontSize.size14,
                fontFamily: FontConstant.cairo,
                color: AppColors.textPrimary,
              ),
            ),
            if (isOptional)
              Text(
                ' (${AppLocalizations.of(context)!.optional})',
                style: getRegularStyle(
                  fontSize: FontSize.size12,
                  fontFamily: FontConstant.cairo,
                  color: AppColors.textSecondary,
                ),
              ),
          ],
        ),
        const SizedBox(height: 8),
        if (showEmptyMessage && emptyMessage != null)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.lightGray,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.borderColor),
            ),
            child: Text(
              emptyMessage,
              style: getRegularStyle(
                fontSize: FontSize.size14,
                fontFamily: FontConstant.cairo,
                color: AppColors.textSecondary,
              ),
            ),
          )
        else
          Container(
            decoration: BoxDecoration(
              color: enabled ? Colors.white : AppColors.lightGray,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.borderColor),
            ),
            child: isLoading
                ? const Padding(
                    padding: EdgeInsets.all(16),
                    child: Center(
                      child: SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    ),
                  )
                : DropdownButtonFormField<T>(
                    initialValue: value,
                    hint: Text(
                      hint,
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
                    dropdownColor: Colors.white,
                    items: items.map((item) {
                      return DropdownMenuItem<T>(
                        value: item,
                        child: Text(
                          itemLabel(item),
                          style: getRegularStyle(
                            fontSize: FontSize.size14,
                            fontFamily: FontConstant.cairo,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      );
                    }).toList(),
                    onChanged: enabled ? onChanged : null,
                  ),
          ),
      ],
    );
  }
}
