import 'package:amtalek_new/core/utils/common/custom_button.dart';
import 'package:amtalek_new/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../../../core/services/service_locator.dart';
import '../../../location/data/repo/location_repository.dart';
import '../../../location/data/models/country_model.dart';
import '../../../location/data/models/city_model.dart';
import '../../../location/data/models/region_model.dart';
import '../cubit/jobs_cubit.dart';
import '../../data/models/job_filter_models.dart';

class JobsFilterBottomSheet extends StatefulWidget {
  final JobsCubit cubit;
  final VoidCallback onApply;

  const JobsFilterBottomSheet({
    super.key,
    required this.cubit,
    required this.onApply,
  });

  @override
  State<JobsFilterBottomSheet> createState() => _JobsFilterBottomSheetState();
}

class _JobsFilterBottomSheetState extends State<JobsFilterBottomSheet> {
  final LocationRepository _locationRepository = getIt<LocationRepository>();
  
  int? _selectedWorkPlaceId;
  int? _selectedCategoryId;
  int? _selectedTypeId;
  int? _selectedCountryId;
  int? _selectedCityId;
  int? _selectedRegionId;
  int? _experienceFrom;
  int? _experienceTo;
  String? _selectedDatePosted;

  List<CityModel> _cities = [];
  List<RegionModel> _regions = [];
  bool _isLoadingCities = false;
  bool _isLoadingRegions = false;

  @override
  void initState() {
    super.initState();
    _selectedWorkPlaceId = widget.cubit.workPlaceId;
    _selectedCategoryId = widget.cubit.categoryId;
    _selectedTypeId = widget.cubit.typeId;
    _selectedCountryId = widget.cubit.countryId;
    _selectedCityId = widget.cubit.cityId;
    _selectedRegionId = widget.cubit.regionId;
    _experienceFrom = widget.cubit.experienceFrom;
    _experienceTo = widget.cubit.experienceTo;
    _selectedDatePosted = widget.cubit.datePosted;
    _cities = widget.cubit.cities;
    _regions = widget.cubit.regions;
    
    // Load cities if country is already selected
    if (_selectedCountryId != null && _cities.isEmpty) {
      _loadCities(_selectedCountryId!);
    }
    // Load regions if city is already selected
    if (_selectedCityId != null && _regions.isEmpty) {
      _loadRegions(_selectedCityId!);
    }
  }

  Future<void> _loadCities(int countryId) async {
    setState(() {
      _isLoadingCities = true;
      _cities = [];
    });

    final result = await _locationRepository.getCities(countryId: countryId);
    
    if (mounted) {
      result.when(
        success: (response) {
          setState(() {
            _cities = response.cities;
            _isLoadingCities = false;
          });
        },
        failure: (_) {
          setState(() {
            _isLoadingCities = false;
          });
        },
      );
    }
  }

  Future<void> _loadRegions(int cityId) async {
    setState(() {
      _isLoadingRegions = true;
      _regions = [];
    });

    final result = await _locationRepository.getRegions(cityId: cityId);
    
    if (mounted) {
      result.when(
        success: (data) {
          setState(() {
            _regions = data;
            _isLoadingRegions = false;
          });
        },
        failure: (_) {
          setState(() {
            _isLoadingRegions = false;
          });
        },
      );
    }
  }

  void _onCountryChanged(int? countryId) {
    setState(() {
      _selectedCountryId = countryId;
      _selectedCityId = null;
      _selectedRegionId = null;
      _cities = [];
      _regions = [];
    });

    if (countryId != null) {
      _loadCities(countryId);
    }
  }

  void _onCityChanged(int? cityId) {
    setState(() {
      _selectedCityId = cityId;
      _selectedRegionId = null;
      _regions = [];
    });

    if (cityId != null) {
      _loadRegions(cityId);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.85,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          _buildHandle(),
          _buildHeader(),
          const Divider(),
          Expanded(child: _buildFiltersContent()),
          _buildActionButtons(),
        ],
      ),
    );
  }

  Widget _buildHandle() {
    return Container(
      margin: const EdgeInsets.only(top: 12, bottom: 16),
      width: 40,
      height: 4,
      decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(2)),
    );
  }

  Widget _buildHeader() {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Expanded(
            child: Text(l10n.filterJobs, style: getBoldStyle(fontFamily: FontConstant.cairo, fontSize: FontSize.size18, color: AppColors.textPrimary)),
          ),
          IconButton(onPressed: () => Navigator.pop(context), icon: const FaIcon(FontAwesomeIcons.xmark, size: 18, color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildFiltersContent() {
    final l10n = AppLocalizations.of(context)!;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Location Section
          _buildFilterSection(
            title: l10n.location,
            icon: FontAwesomeIcons.locationDot,
            child: _buildLocationFilters(),
          ),
          const SizedBox(height: 24),

          // Work Place Filter
          _buildFilterSection(
            title: l10n.workPlace,
            icon: FontAwesomeIcons.building,
            child: _buildChipFilter<JobWorkPlaceFilter>(
              items: widget.cubit.workPlaces,
              selectedId: _selectedWorkPlaceId,
              getId: (item) => item.id,
              getLabel: (item) => item.title,
              getCount: (item) => item.jobsCount,
              onSelected: (id) => setState(() => _selectedWorkPlaceId = id),
            ),
          ),
          const SizedBox(height: 24),

          // Category Filter
          _buildFilterSection(
            title: l10n.jobCategory,
            icon: FontAwesomeIcons.tag,
            child: _buildChipFilter<JobCategoryFilter>(
              items: widget.cubit.categories,
              selectedId: _selectedCategoryId,
              getId: (item) => item.id,
              getLabel: (item) => item.title,
              onSelected: (id) => setState(() => _selectedCategoryId = id),
            ),
          ),
          const SizedBox(height: 24),

          // Job Type Filter
          _buildFilterSection(
            title: l10n.jobType,
            icon: FontAwesomeIcons.briefcase,
            child: _buildChipFilter<JobTypeFilter>(
              items: widget.cubit.jobTypes,
              selectedId: _selectedTypeId,
              getId: (item) => item.id,
              getLabel: (item) => item.title,
              getCount: (item) => item.jobsCount,
              onSelected: (id) => setState(() => _selectedTypeId = id),
            ),
          ),
          const SizedBox(height: 24),

          // Experience Range
          _buildFilterSection(
            title: l10n.experienceRange,
            icon: FontAwesomeIcons.userTie,
            child: _buildExperienceFilter(),
          ),
          const SizedBox(height: 24),

          // Date Posted Filter
          _buildFilterSection(
            title: l10n.datePosted,
            icon: FontAwesomeIcons.clock,
            child: _buildDatePostedFilter(l10n),
          ),
        ],
      ),
    );
  }

  Widget _buildLocationFilters() {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      children: [
        // Country Dropdown
        _buildDropdown<CountryModel>(
          hint: l10n.selectCountry,
          value: _selectedCountryId != null
              ? widget.cubit.countries.cast<CountryModel?>().firstWhere(
                    (c) => c?.id == _selectedCountryId,
                    orElse: () => null,
                  )
              : null,
          items: widget.cubit.countries,
          getId: (item) => item.id,
          getLabel: (item) => item.title,
          onChanged: (item) => _onCountryChanged(item?.id),
        ),
        const SizedBox(height: 12),

        // City Dropdown
        _buildDropdown<CityModel>(
          hint: l10n.selectCity,
          value: _selectedCityId != null && _cities.isNotEmpty
              ? _cities.cast<CityModel?>().firstWhere(
                    (c) => c?.id == _selectedCityId,
                    orElse: () => null,
                  )
              : null,
          items: _cities,
          getId: (item) => item.id,
          getLabel: (item) => item.title,
          onChanged: (item) => _onCityChanged(item?.id),
          isLoading: _isLoadingCities,
          enabled: _selectedCountryId != null,
        ),
        const SizedBox(height: 12),

        // Region Dropdown
        _buildDropdown<RegionModel>(
          hint: l10n.selectRegion,
          value: _selectedRegionId != null && _regions.isNotEmpty
              ? _regions.cast<RegionModel?>().firstWhere(
                    (r) => r?.id == _selectedRegionId,
                    orElse: () => null,
                  )
              : null,
          items: _regions,
          getId: (item) => item.id,
          getLabel: (item) => item.title,
          onChanged: (item) => setState(() => _selectedRegionId = item?.id),
          isLoading: _isLoadingRegions,
          enabled: _selectedCityId != null,
        ),
      ],
    );
  }

  Widget _buildDropdown<T>({
    required String hint,
    required T? value,
    required List<T> items,
    required int Function(T) getId,
    required String Function(T) getLabel,
    required Function(T?) onChanged,
    bool isLoading = false,
    bool enabled = true,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: enabled ? Colors.grey[50] : Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: isLoading
          ? const Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Center(
                child: SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.primary),
                ),
              ),
            )
          : DropdownButtonHideUnderline(
              child: DropdownButton<T>(
                value: value,
                hint: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text(
                    hint,
                    style: getRegularStyle(
                      fontFamily: FontConstant.cairo,
                      fontSize: FontSize.size14,
                      color: Colors.grey[500]!,
                    ),
                  ),
                ),
                isExpanded: true,
                icon: Padding(
                  padding: const EdgeInsets.only(left: 12),
                  child: FaIcon(FontAwesomeIcons.chevronDown, size: 14, color: Colors.grey[500]),
                ),
                dropdownColor: Colors.white,
                borderRadius: BorderRadius.circular(12),
                items: items.map((item) {
                  return DropdownMenuItem<T>(
                    value: item,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Text(
                        getLabel(item),
                        style: getMediumStyle(
                          fontFamily: FontConstant.cairo,
                          fontSize: FontSize.size14,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                  );
                }).toList(),
                onChanged: enabled ? onChanged : null,
              ),
            ),
    );
  }

  Widget _buildExperienceFilter() {
    final l10n = AppLocalizations.of(context)!;
    return Row(
      children: [
        Expanded(
          child: _buildNumberField(
            hint: l10n.from,
            value: _experienceFrom,
            onChanged: (value) => setState(() => _experienceFrom = value),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildNumberField(
            hint: l10n.to,
            value: _experienceTo,
            onChanged: (value) => setState(() => _experienceTo = value),
          ),
        ),
      ],
    );
  }

  Widget _buildDatePostedFilter(AppLocalizations l10n) {
    final datePostedOptions = [
      {'key': 'last_hour', 'label': l10n.lastHour},
      {'key': 'last_24_hours', 'label': l10n.last24Hours},
      {'key': 'last_2_days', 'label': l10n.last2Days},
      {'key': 'last_week', 'label': l10n.lastWeek},
      {'key': 'last_month', 'label': l10n.lastMonth},
      {'key': 'last_3_months', 'label': l10n.last3Months},
      {'key': 'last_6_months', 'label': l10n.last6Months},
      {'key': 'last_year', 'label': l10n.lastYear},
    ];
    
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: datePostedOptions.map((option) {
        final isSelected = _selectedDatePosted == option['key'];
        return GestureDetector(
          onTap: () => setState(() => _selectedDatePosted = isSelected ? null : option['key']),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              gradient: isSelected ? LinearGradient(colors: [AppColors.primary, AppColors.primary.withValues(alpha: 0.8)]) : null,
              color: isSelected ? null : Colors.grey[100],
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: isSelected ? AppColors.primary : Colors.grey[300]!, width: 1),
            ),
            child: Text(
              option['label']!,
              style: getMediumStyle(
                fontFamily: FontConstant.cairo,
                fontSize: FontSize.size13,
                color: isSelected ? Colors.white : AppColors.textPrimary,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildNumberField({
    required String hint,
    required int? value,
    required Function(int?) onChanged,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: TextField(
        controller: TextEditingController(text: value?.toString() ?? ''),
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        style: getMediumStyle(
          fontFamily: FontConstant.cairo,
          fontSize: FontSize.size14,
          color: AppColors.textPrimary,
        ),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: getRegularStyle(
            fontFamily: FontConstant.cairo,
            fontSize: FontSize.size14,
            color: Colors.grey[500]!,
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
        onChanged: (text) {
          final parsed = int.tryParse(text);
          onChanged(parsed);
        },
      ),
    );
  }

  Widget _buildFilterSection({required String title, required IconData icon, required Widget child}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: AppColors.primary.withValues(alpha:0.1), borderRadius: BorderRadius.circular(10)),
              child: FaIcon(icon, size: 14, color: AppColors.primary),
            ),
            const SizedBox(width: 12),
            Text(title, style: getBoldStyle(fontFamily: FontConstant.cairo, fontSize: FontSize.size15, color: AppColors.textPrimary)),
          ],
        ),
        const SizedBox(height: 12),
        child,
      ],
    );
  }

  Widget _buildChipFilter<T>({
    required List<T> items,
    required int? selectedId,
    required int Function(T) getId,
    required String Function(T) getLabel,
    int Function(T)? getCount,
    required Function(int?) onSelected,
  }) {
    final l10n = AppLocalizations.of(context)!;
    if (items.isEmpty) {
      return Text(l10n.noOptionsAvailable, style: getRegularStyle(fontFamily: FontConstant.cairo, fontSize: FontSize.size14, color: Colors.grey));
    }

    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: items.map((item) {
        final id = getId(item);
        final isSelected = selectedId == id;
        final count = getCount?.call(item);

        return GestureDetector(
          onTap: () => onSelected(isSelected ? null : id),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              gradient: isSelected ? LinearGradient(colors: [AppColors.primary, AppColors.primary.withValues(alpha:0.8)]) : null,
              color: isSelected ? null : Colors.grey[100],
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: isSelected ? AppColors.primary : Colors.grey[300]!, width: 1),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(getLabel(item), style: getMediumStyle(fontFamily: FontConstant.cairo, fontSize: FontSize.size13, color: isSelected ? Colors.white : AppColors.textPrimary)),
                if (count != null && count > 0) ...[
                  const SizedBox(width: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.white.withValues(alpha:0.2) : AppColors.primary.withValues(alpha:0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text('$count', style: getMediumStyle(fontFamily: FontConstant.cairo, fontSize: FontSize.size10, color: isSelected ? Colors.white : AppColors.primary)),
                  ),
                ],
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildActionButtons() {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      padding: EdgeInsets.only(left: 20, right: 20, top: 20, bottom: MediaQuery.of(context).padding.bottom + 20),
      decoration: BoxDecoration(color: Colors.grey[50], borderRadius: const BorderRadius.vertical(top: Radius.circular(16))),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton(
              onPressed: () {
                setState(() {
                  _selectedWorkPlaceId = null;
                  _selectedCategoryId = null;
                  _selectedTypeId = null;
                  _selectedCountryId = null;
                  _selectedCityId = null;
                  _selectedRegionId = null;
                  _experienceFrom = null;
                  _experienceTo = null;
                  _selectedDatePosted = null;
                  _cities = [];
                  _regions = [];
                });
                widget.cubit.clearFilters();
                widget.onApply();
              },
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                side: const BorderSide(color: AppColors.primary),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: Text(l10n.clearAll, style: getMediumStyle(fontFamily: FontConstant.cairo, fontSize: FontSize.size14, color: AppColors.primary)),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            flex: 2,
            child: CustomButton(
              onPressed: () {
                widget.cubit.applyFilters(
                  workPlaceId: _selectedWorkPlaceId,
                  categoryId: _selectedCategoryId,
                  typeId: _selectedTypeId,
                  countryId: _selectedCountryId,
                  cityId: _selectedCityId,
                  regionId: _selectedRegionId,
                  experienceFrom: _experienceFrom,
                  experienceTo: _experienceTo,
                  datePosted: _selectedDatePosted,
                );
                widget.onApply();
              },
              prefix: const FaIcon(FontAwesomeIcons.check, size: 16, color: Colors.white),
              text: ' ${l10n.applyFilters}',
            ),
          ),
        ],
      ),
    );
  }
}
