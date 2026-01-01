import 'dart:async';
import 'package:amtalek_new/core/utils/common/custom_button.dart';
import 'package:amtalek_new/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:amtalek_new/core/utils/theme/app_colors.dart';
import 'package:amtalek_new/core/utils/constant/styles_manger.dart';
import 'package:amtalek_new/core/utils/constant/font_manger.dart';
import 'package:amtalek_new/core/utils/animations/custom_progress_indcator.dart';
import 'package:amtalek_new/core/services/service_locator.dart';
import '../cubit/property_search_cubit.dart';
import '../cubit/property_search_state.dart';
import '../../data/models/search_params.dart';
import '../../data/models/search_filter_models.dart';
import 'quick_search_suggestions_section.dart';

class AdvancedSearchSheet extends StatefulWidget {
  final VoidCallback? onSearchApplied;

  const AdvancedSearchSheet({super.key, this.onSearchApplied});

  @override
  State<AdvancedSearchSheet> createState() => _AdvancedSearchSheetState();
}

class _AdvancedSearchSheetState extends State<AdvancedSearchSheet> {
  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _minAreaController = TextEditingController();
  final TextEditingController _maxAreaController = TextEditingController();
  final TextEditingController _minPriceController = TextEditingController();
  final TextEditingController _maxPriceController = TextEditingController();

  late PropertySearchCubit _searchCubit;

  // Selected values (slugs for API)
  String? selectedRegionSlug;
  String? selectedPropertyTypeSlug;
  String? selectedCurrencySlug;
  String? selectedFinishingSlug;
  String? selectedPurposeSlug;
  String? selectedForWhat;

  // Dynamic inputs (slug -> value)
  Map<String, String> selectedDynamicInputs = {};

  // Selected amenities (ids)
  Set<int> selectedAmenityIds = {};

  @override
  void initState() {
    super.initState();
    _searchCubit = getIt<PropertySearchCubit>();

    // Initialize search to load filter options
    if (_searchCubit.state is PropertySearchInitial) {
      _searchCubit.initSearch();
    } else if (_searchCubit.state is PropertySearchLoadedState) {
      _restoreFromState(_searchCubit.state as PropertySearchLoadedState);
    }
  }

  void _restoreFromState(PropertySearchLoadedState state) {
    selectedRegionSlug = state.params.region;
    selectedPropertyTypeSlug = state.params.propertyType;
    selectedCurrencySlug = state.params.currency;
    selectedFinishingSlug = state.params.finishing;
    selectedPurposeSlug = state.params.purpose;
    selectedForWhat = state.params.forWhat;
    selectedDynamicInputs = Map.from(state.params.dynamicInputs ?? {});
    // Restore amenities from comma-separated string
    if (state.params.amenities != null && state.params.amenities!.isNotEmpty) {
      selectedAmenityIds = state.params.amenities!
          .split(',')
          .map((e) => int.tryParse(e.trim()))
          .whereType<int>()
          .toSet();
    }
    _searchController.text = state.params.keyword ?? '';
    if (state.params.totalPropertySize != null) {
      // Parse area from format "min-max", "min-", "-max"
      final areaParts = state.params.totalPropertySize!.split('-');
      if (areaParts.length == 2) {
        _minAreaController.text = areaParts[0];
        _maxAreaController.text = areaParts[1];
      } else if (state.params.totalPropertySize!.startsWith('-')) {
        _maxAreaController.text = state.params.totalPropertySize!.substring(1);
      } else if (state.params.totalPropertySize!.endsWith('-')) {
        _minAreaController.text = state.params.totalPropertySize!.substring(0, state.params.totalPropertySize!.length - 1);
      }
    }
    if (state.params.minPrice != null) {
      _minPriceController.text = state.params.minPrice!.toInt().toString();
    }
    if (state.params.maxPrice != null) {
      _maxPriceController.text = state.params.maxPrice!.toInt().toString();
    }
  }

  /// Call this after any filter selection to refresh all counts
  void _onFilterChanged() {
    final params = _buildCurrentParams();
    _searchCubit.updateFilters(params);
  }

  /// Build params from current selections
  PropertySearchParams _buildCurrentParams() {
    // Filter out "6" values from dynamic inputs (6 means "6+" which shouldn't be sent to API)
    final filteredDynamicInputs = Map<String, String>.from(
      selectedDynamicInputs,
    )..removeWhere((key, value) => value == '6');

    // Convert amenity ids to comma-separated string
    final amenitiesString = selectedAmenityIds.isNotEmpty
        ? selectedAmenityIds.join(',')
        : null;

    return PropertySearchParams(
      keyword: _searchController.text.isNotEmpty
          ? _searchController.text
          : null,
      region: selectedRegionSlug,
      propertyType: selectedPropertyTypeSlug,
      currency: selectedCurrencySlug,
      finishing: selectedFinishingSlug,
      purpose: selectedPurposeSlug,
      forWhat: selectedForWhat,
      totalPropertySize: _buildAreaString(),
      minPrice: double.tryParse(_minPriceController.text),
      maxPrice: double.tryParse(_maxPriceController.text),
      dynamicInputs: filteredDynamicInputs.isNotEmpty
          ? filteredDynamicInputs
          : null,
      amenities: amenitiesString,
    );
  }

  /// Build area string in format "min-max", "min-", "-max", or null
  String? _buildAreaString() {
    final minArea = _minAreaController.text.trim();
    final maxArea = _maxAreaController.text.trim();
    
    if (minArea.isNotEmpty && maxArea.isNotEmpty) {
      return '$minArea-$maxArea';
    } else if (minArea.isNotEmpty) {
      return '$minArea-';
    } else if (maxArea.isNotEmpty) {
      return '-$maxArea';
    }
    return null;
  }

  @override
  void dispose() {
    _searchController.dispose();
    _minAreaController.dispose();
    _maxAreaController.dispose();
    _minPriceController.dispose();
    _maxPriceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _searchCubit,
      child: Container(
        height: MediaQuery.of(context).size.height * 0.92,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(),
              Expanded(
                child: BlocBuilder<PropertySearchCubit, PropertySearchState>(
                  builder: (context, state) {
                    if (state is PropertySearchLoading) {
                      return const Center(child: CustomProgressIndicator());
                    }

                    if (state is PropertySearchError &&
                        state.previousState == null) {
                      return _buildErrorState(state.message);
                    }

                    final loadedState = state is PropertySearchLoadedState
                        ? state
                        : (state is PropertySearchError
                              ? state.previousState
                              : null);

                    return _buildContent(context, loadedState);
                  },
                ),
              ),
              _buildActionButtons(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildErrorState(String message) {
    final l10n = AppLocalizations.of(context)!;
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 48, color: AppColors.errorRed),
          const SizedBox(height: 16),
          Text(message, textAlign: TextAlign.center),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => _searchCubit.initSearch(),
            child: Text(l10n.retry_label),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(BuildContext context, PropertySearchLoadedState? state) {
    final isLoading = state?.filtersLoading ?? false;

    return Stack(
      children: [
        SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 12),
              _buildSearchField(),
              const SizedBox(height: 16),
              _buildQuickSearchSuggestions(state),
              const SizedBox(height: 20),
              _buildPropertyTypeSection(state),
              const SizedBox(height: 20),
              _buildForWhatSection(),
              const SizedBox(height: 20),
              _buildRegionSection(state),
              const SizedBox(height: 20),
              _buildFinishingSection(state),
              const SizedBox(height: 20),
              _buildCurrencySection(state),
              const SizedBox(height: 20),
              _buildPurposeSection(state),
              const SizedBox(height: 20),
              _buildDynamicInputsSection(state),
              const SizedBox(height: 20),
              _buildAmenitiesSection(state),
              const SizedBox(height: 20),
              _buildAreaSection(),
              const SizedBox(height: 20),
              _buildPriceSection(),
              const SizedBox(height: 100),
            ],
          ),
        ),
        if (isLoading)
          Positioned.fill(
            child: Container(
              color: Colors.white.withValues(alpha: 0.7),
              child: const Center(child: CustomProgressIndicator()),
            ),
          ),
      ],
    );
  }

  Widget _buildHeader() {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const FaIcon(
                  FontAwesomeIcons.sliders,
                  color: AppColors.primary,
                  size: 16,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  l10n.advanced_search_title,
                  style: getBoldStyle(
                    fontFamily: FontConstant.cairo,
                    fontSize: FontSize.size16,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              BlocBuilder<PropertySearchCubit, PropertySearchState>(
                builder: (context, state) {
                  final total = state is PropertySearchLoadedState
                      ? state.meta?.total ?? state.statistics?.totalCount ?? 0
                      : 0;
                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      '$total ${l10n.property_label_search}',
                      style: getBoldStyle(
                        fontFamily: FontConstant.cairo,
                        fontSize: FontSize.size11,
                        color: Colors.white,
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Icon(Icons.close, color: AppColors.textLight70),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSearchField() {
    final l10n = AppLocalizations.of(context)!;
    return TextField(
      controller: _searchController,
      style: getRegularStyle(
        fontFamily: FontConstant.cairo,
        fontSize: FontSize.size14,
        color: AppColors.textPrimary,
      ),
      decoration: InputDecoration(
        hintText: l10n.search_by_keyword,
        hintStyle: getRegularStyle(
          fontFamily: FontConstant.cairo,
          fontSize: FontSize.size14,
          color: AppColors.textLight70,
        ),
        filled: true,
        fillColor: Colors.grey[100],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
        prefixIcon: const Icon(
          Icons.search,
          color: AppColors.primary,
          size: 20,
        ),
      ),
    );
  }

  Widget _buildQuickSearchSuggestions(PropertySearchLoadedState? state) {
    final tags = state?.searchTags ?? [];
    if (tags.isEmpty) return const SizedBox.shrink();

    return QuickSearchSuggestionsSection(
      hPadding: 0,
      tags: tags,
      hasMore: state?.hasMoreSearchTags ?? false,
      isLoadingMore: state?.isLoadingMoreSearchTags ?? false,
      onLoadMore: () => context.read<PropertySearchCubit>().loadMoreSearchTags(),
      onTagTap: (tag) {
        // Apply the tag text as search keyword
        setState(() {
          _searchController.text = tag.tagText;
        });
        _onFilterChanged();
      },
    );
  }

  Widget _buildSectionTitle(String title, IconData icon) {
    return Row(
      children: [
        FaIcon(icon, size: 14, color: AppColors.primary),
        const SizedBox(width: 8),
        Text(
          title,
          style: getBoldStyle(
            fontFamily: FontConstant.cairo,
            fontSize: FontSize.size14,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }

  Widget _buildPropertyTypeSection(PropertySearchLoadedState? state) {
    final l10n = AppLocalizations.of(context)!;
    final types = state?.propertyTypes ?? [];
    final hasMore = state?.hasMorePropertyTypes ?? false;
    final isLoadingMore = state?.isLoadingMorePropertyTypes ?? false;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(l10n.property_type_label, FontAwesomeIcons.building),
        const SizedBox(height: 10),
        if (types.isEmpty)
          Text(l10n.loading_label)
        else
          SizedBox(
            height: 95,
            child: NotificationListener<ScrollNotification>(
              onNotification: (scrollInfo) {
                if (scrollInfo.metrics.pixels >=
                        scrollInfo.metrics.maxScrollExtent - 100 &&
                    hasMore &&
                    !isLoadingMore) {
                  _searchCubit.loadMorePropertyTypes();
                }
                return false;
              },
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: types.length + (hasMore ? 1 : 0),
                separatorBuilder: (_, __) => const SizedBox(width: 10),
                itemBuilder: (context, index) {
                  if (index >= types.length) {
                    return Container(
                      width: 60,
                      alignment: Alignment.center,
                      child: const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    );
                  }
                  final type = types[index];
                  final isSelected = selectedPropertyTypeSlug == type.slug;
                  return _buildPropertyTypeCard(type, isSelected);
                },
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildPropertyTypeCard(SearchPropertyType type, bool isSelected) {
    final isDisabled = type.propertiesCount == 0 && !isSelected;

    return GestureDetector(
      onTap: isDisabled
          ? null
          : () {
              setState(() {
                selectedPropertyTypeSlug = isSelected ? null : type.slug;
              });
              _onFilterChanged();
            },
      child: Opacity(
        opacity: isDisabled ? 0.4 : 1.0,
        child: Container(
          width: 90,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary : Colors.grey[100],
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected ? AppColors.primary : Colors.grey[300]!,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (type.image != null && type.image!.isNotEmpty)
                CachedNetworkImage(
                  imageUrl: type.image!,
                  width: 28,
                  height: 28,
                  errorWidget: (_, __, ___) => FaIcon(
                    FontAwesomeIcons.building,
                    size: 22,
                    color: isSelected ? Colors.white : AppColors.primary,
                  ),
                )
              else
                FaIcon(
                  FontAwesomeIcons.building,
                  size: 22,
                  color: isSelected ? Colors.white : AppColors.primary,
                ),
              const SizedBox(height: 6),
              Text(
                type.name,
                style: getMediumStyle(
                  fontFamily: FontConstant.cairo,
                  fontSize: FontSize.size10,
                  color: isSelected ? Colors.white : AppColors.textPrimary,
                ),

                textAlign: TextAlign.center,
              ),
              Text(
                '(${type.propertiesCount})',
                style: getRegularStyle(
                  fontFamily: FontConstant.cairo,
                  fontSize: FontSize.size9,
                  color: isSelected ? Colors.white70 : AppColors.textLight70,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildForWhatSection() {
    final l10n = AppLocalizations.of(context)!;
    final options = [
      {'slug': 'for_sale', 'name': l10n.for_sale_label, 'icon': FontAwesomeIcons.tag},
      {'slug': 'for_rent', 'name': l10n.for_rent_label, 'icon': FontAwesomeIcons.key},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(l10n.offer_type_label, FontAwesomeIcons.bullseye),
        const SizedBox(height: 10),
        Row(
          children: options.map((opt) {
            final isSelected = selectedForWhat == opt['slug'];
            return Expanded(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    selectedForWhat = isSelected ? null : opt['slug'] as String;
                  });
                  _onFilterChanged();
                },
                child: Container(
                  margin: const EdgeInsets.only(left: 8),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.primary : Colors.grey[100],
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      FaIcon(
                        opt['icon'] as IconData,
                        size: 14,
                        color: isSelected ? Colors.white : AppColors.primary,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        opt['name'] as String,
                        style: getMediumStyle(
                          fontFamily: FontConstant.cairo,
                          fontSize: FontSize.size12,
                          color: isSelected
                              ? Colors.white
                              : AppColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildRegionSection(PropertySearchLoadedState? state) {
    final l10n = AppLocalizations.of(context)!;
    final regions = state?.regions ?? [];
    final selectedRegion = regions
        .where((r) => r.slug == selectedRegionSlug)
        .firstOrNull;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(l10n.region_label, FontAwesomeIcons.locationDot),
        const SizedBox(height: 10),
        GestureDetector(
          onTap: () => _showRegionPicker(state),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: selectedRegion != null
                    ? AppColors.primary
                    : Colors.grey[300]!,
              ),
            ),
            child: Row(
              children: [
                FaIcon(
                  FontAwesomeIcons.locationDot,
                  size: 16,
                  color: selectedRegion != null
                      ? AppColors.primary
                      : AppColors.textLight70,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    selectedRegion != null
                        ? '${selectedRegion.title} (${selectedRegion.propertiesCount})'
                        : l10n.select_region_label,
                    style: getMediumStyle(
                      fontFamily: FontConstant.cairo,
                      fontSize: FontSize.size14,
                      color: selectedRegion != null
                          ? AppColors.textPrimary
                          : AppColors.textLight70,
                    ),
                  ),
                ),
                if (selectedRegion != null)
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedRegionSlug = null;
                      });
                      _onFilterChanged();
                    },
                    child: const Icon(
                      Icons.close,
                      size: 18,
                      color: AppColors.textLight70,
                    ),
                  )
                else
                  const Icon(
                    Icons.keyboard_arrow_down,
                    color: AppColors.textLight70,
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _showRegionPicker(PropertySearchLoadedState? state) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => BlocProvider.value(
        value: _searchCubit,
        child: _RegionPickerSheet(
          selectedSlug: selectedRegionSlug,
          onSelect: (region) {
            setState(() {
              selectedRegionSlug = region?.slug;
            });
            Navigator.pop(context);
            _onFilterChanged();
          },
        ),
      ),
    );
  }

  Widget _buildFinishingSection(PropertySearchLoadedState? state) {
    final l10n = AppLocalizations.of(context)!;
    final items = state?.finishingTypes ?? [];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(l10n.finishing_label, FontAwesomeIcons.paintRoller),
        const SizedBox(height: 10),
        if (items.isEmpty)
          Text(l10n.loading_label)
        else
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: items.map((item) {
              final isSelected = selectedFinishingSlug == item.slug;
              return _buildChip(
                label: item.name,
                count: item.propertiesCount,
                isSelected: isSelected,
                imageUrl: item.image,
                onTap: () {
                  setState(() {
                    selectedFinishingSlug = isSelected ? null : item.slug;
                  });
                  _onFilterChanged();
                },
              );
            }).toList(),
          ),
      ],
    );
  }

  Widget _buildCurrencySection(PropertySearchLoadedState? state) {
    final l10n = AppLocalizations.of(context)!;
    final items = state?.currencies ?? [];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(l10n.currency_label, FontAwesomeIcons.coins),
        const SizedBox(height: 10),
        if (items.isEmpty)
          Text(l10n.loading_label)
        else
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: items.map((item) {
              final isSelected = selectedCurrencySlug == item.slug;
              return _buildChip(
                label: item.name,
                count: item.propertiesCount,
                isSelected: isSelected,
                onTap: () {
                  setState(() {
                    selectedCurrencySlug = isSelected ? null : item.slug;
                  });
                  _onFilterChanged();
                },
              );
            }).toList(),
          ),
      ],
    );
  }

  Widget _buildPurposeSection(PropertySearchLoadedState? state) {
    final l10n = AppLocalizations.of(context)!;
    final items = state?.purposes ?? [];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(l10n.purpose_label, FontAwesomeIcons.house),
        const SizedBox(height: 10),
        if (items.isEmpty)
          Text(l10n.loading_label)
        else
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: items.map((item) {
              final isSelected = selectedPurposeSlug == item.slug;
              return _buildChip(
                label: item.name,
                count: item.propertiesCount,
                isSelected: isSelected,
                onTap: () {
                  setState(() {
                    selectedPurposeSlug = isSelected ? null : item.slug;
                  });
                  _onFilterChanged();
                },
              );
            }).toList(),
          ),
      ],
    );
  }

  Widget _buildDynamicInputsSection(PropertySearchLoadedState? state) {
    final inputs = state?.dynamicInputs ?? [];
    if (inputs.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: inputs.map((input) => _buildDynamicInputItem(input)).toList(),
    );
  }

  Widget _buildDynamicInputItem(SearchDynamicInput input) {
    final l10n = AppLocalizations.of(context)!;
    final selectedValue = selectedDynamicInputs[input.slug];

    // Map numbers to Arabic text for rooms/bathrooms
    String getArabicNumber(String value) {
      final map = {
        '1': l10n.one_room,
        '2': l10n.two_rooms,
        '3': l10n.three_rooms,
        '4': l10n.four_rooms,
        '5': l10n.five_rooms,
        '6': l10n.more_than_six,
      };
      return map[value] ?? value;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            if (input.image != null && input.image!.isNotEmpty)
              CachedNetworkImage(
                imageUrl: input.image!,
                width: 18,
                height: 18,
                errorWidget: (_, __, ___) => const SizedBox.shrink(),
              ),
            const SizedBox(width: 6),
            _buildSectionTitle(input.label, FontAwesomeIcons.hashtag),
          ],
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: input.propertiesCount.entries.map((entry) {
            final value = entry.key;
            final count = entry.value;
            final isSelected = selectedValue == value;
            // Value "6" (6+) should never be disabled - it's always clickable
            final isDisabled = value != '6' && count == 0 && !isSelected;

            return _buildDynamicInputChip(
              label: getArabicNumber(value),
              count: value == '6' ? null : count, // Don't show count for "6+"
              isSelected: isSelected,
              isDisabled: isDisabled,
              onTap: isDisabled
                  ? null
                  : () {
                      setState(() {
                        if (isSelected) {
                          selectedDynamicInputs.remove(input.slug);
                        } else {
                          selectedDynamicInputs[input.slug] = value;
                        }
                      });
                      // Don't call API for value 6 (means 6+), just update UI
                      if (value != '6') {
                        _onFilterChanged();
                      }
                    },
            );
          }).toList(),
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildDynamicInputChip({
    required String label,
    required int? count,
    required bool isSelected,
    required bool isDisabled,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Opacity(
        opacity: isDisabled ? 0.4 : 1.0,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary : Colors.grey[100],
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isSelected ? AppColors.primary : Colors.grey[300]!,
            ),
          ),
          child: Column(
            children: [
              Text(
                label,
                style: getMediumStyle(
                  fontFamily: FontConstant.cairo,
                  fontSize: FontSize.size12,
                  color: isSelected ? Colors.white : AppColors.textPrimary,
                ),
              ),
              if (count != null) ...[
                const SizedBox(height: 2),
                Text(
                  '$count',
                  style: getRegularStyle(
                    fontFamily: FontConstant.cairo,
                    fontSize: FontSize.size10,
                    color: isSelected ? Colors.white70 : AppColors.textLight70,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAmenitiesSection(PropertySearchLoadedState? state) {
    final l10n = AppLocalizations.of(context)!;
    final selectedCount = selectedAmenityIds.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(l10n.amenities_label, FontAwesomeIcons.star),
        const SizedBox(height: 10),
        GestureDetector(
          onTap: () => _showAmenitiesPicker(state),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: selectedCount > 0
                    ? AppColors.primary
                    : Colors.grey[300]!,
              ),
            ),
            child: Row(
              children: [
                FaIcon(
                  FontAwesomeIcons.star,
                  size: 16,
                  color: selectedCount > 0
                      ? AppColors.primary
                      : AppColors.textLight70,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    selectedCount > 0
                        ? l10n.amenities_selected_count(selectedCount)
                        : l10n.select_amenities,
                    style: getMediumStyle(
                      fontFamily: FontConstant.cairo,
                      fontSize: FontSize.size14,
                      color: selectedCount > 0
                          ? AppColors.textPrimary
                          : AppColors.textLight70,
                    ),
                  ),
                ),
                if (selectedCount > 0)
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedAmenityIds.clear();
                      });
                      _onFilterChanged();
                    },
                    child: const Icon(
                      Icons.close,
                      size: 18,
                      color: AppColors.textLight70,
                    ),
                  )
                else
                  const Icon(
                    Icons.keyboard_arrow_down,
                    color: AppColors.textLight70,
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _showAmenitiesPicker(PropertySearchLoadedState? state) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => BlocProvider.value(
        value: _searchCubit,
        child: _AmenitiesPickerSheet(
          selectedIds: selectedAmenityIds,
          onSelect: (ids) {
            setState(() {
              selectedAmenityIds = ids;
            });
            Navigator.pop(context);
            _onFilterChanged();
          },
        ),
      ),
    );
  }

  Widget _buildChip({
    required String label,
    required int count,
    required bool isSelected,
    String? imageUrl,
    required VoidCallback? onTap,
    bool isDisabled = false,
  }) {
    final effectiveDisabled = isDisabled || (count == 0 && !isSelected);

    return GestureDetector(
      onTap: effectiveDisabled ? null : onTap,
      child: Opacity(
        opacity: effectiveDisabled ? 0.4 : 1.0,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary : Colors.grey[100],
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isSelected ? AppColors.primary : Colors.grey[300]!,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (imageUrl != null && imageUrl.isNotEmpty) ...[
                CachedNetworkImage(
                  imageUrl: imageUrl,
                  width: 14,
                  height: 14,
                  color: isSelected ? Colors.white : AppColors.primary,
                  errorWidget: (_, __, ___) => const SizedBox.shrink(),
                ),
                const SizedBox(width: 4),
              ],
              Text(
                '$label ($count)',
                style: getMediumStyle(
                  fontFamily: FontConstant.cairo,
                  fontSize: FontSize.size11,
                  color: isSelected ? Colors.white : AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAreaSection() {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(l10n.area_sqm, FontAwesomeIcons.rulerCombined),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(child: _buildNumberField(_minAreaController, l10n.from_label)),
            const SizedBox(width: 8),
            Expanded(child: _buildNumberField(_maxAreaController, l10n.to_label)),
            const SizedBox(width: 8),
            _buildApplyButton(() {
              _onFilterChanged();
            }),
          ],
        ),
      ],
    );
  }

  Widget _buildPriceSection() {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(l10n.price_label, FontAwesomeIcons.coins),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(child: _buildNumberField(_minPriceController, l10n.from_label)),
            const SizedBox(width: 8),
            Expanded(child: _buildNumberField(_maxPriceController, l10n.to_label)),
            const SizedBox(width: 8),
            _buildApplyButton(() {
              _onFilterChanged();
            }),
          ],
        ),
      ],
    );
  }

  Widget _buildApplyButton(VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(10),
        ),
        child: const FaIcon(
          FontAwesomeIcons.check,
          size: 16,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _buildNumberField(TextEditingController controller, String hint) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      style: getRegularStyle(
        fontFamily: FontConstant.cairo,
        fontSize: FontSize.size14,
        color: AppColors.textPrimary,
      ),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: getRegularStyle(
          fontFamily: FontConstant.cairo,
          fontSize: FontSize.size12,
          color: AppColors.textLight70,
        ),
        filled: true,
        fillColor: Colors.grey[100],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 10,
        ),
      ),
    );
  }

  Widget _buildActionButtons() {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton(
              onPressed: _clearAllFilters,
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
                side: const BorderSide(color: AppColors.primary),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Text(
                l10n.clear_all_label,
                style: getMediumStyle(
                  fontFamily: FontConstant.cairo,
                  fontSize: FontSize.size14,
                  color: AppColors.primary,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            flex: 2,
            child: BlocBuilder<PropertySearchCubit, PropertySearchState>(
              builder: (context, state) {
                final total = state is PropertySearchLoadedState
                    ? state.meta?.total ?? state.statistics?.totalCount ?? 0
                    : 0;
                final isLoading =
                    state is PropertySearchLoadedState && state.filtersLoading;

                return ElevatedButton(
                  onPressed: isLoading ? null : _applySearch,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: AppColors.primary,
                          ),
                        )
                      : Text(
                          '${l10n.show_results} ($total)',
                          style: getBoldStyle(
                            fontFamily: FontConstant.cairo,
                            fontSize: FontSize.size14,
                            color: Colors.white,
                          ),
                        ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _clearAllFilters() {
    setState(() {
      _searchController.clear();
      _minAreaController.clear();
      _maxAreaController.clear();
      _minPriceController.clear();
      _maxPriceController.clear();
      selectedRegionSlug = null;
      selectedPropertyTypeSlug = null;
      selectedCurrencySlug = null;
      selectedFinishingSlug = null;
      selectedPurposeSlug = null;
      selectedForWhat = null;
      selectedDynamicInputs.clear();
      selectedAmenityIds.clear();
    });

    _searchCubit.clearFilters();
  }

  void _applySearch() {
    final params = _buildCurrentParams();

    _searchCubit.updateFilters(params);
    Navigator.pop(context);
    widget.onSearchApplied?.call();
  }
}

/// Region Picker Bottom Sheet with search and pagination
class _RegionPickerSheet extends StatefulWidget {
  final String? selectedSlug;
  final Function(SearchRegion?) onSelect;

  const _RegionPickerSheet({this.selectedSlug, required this.onSelect});

  @override
  State<_RegionPickerSheet> createState() => _RegionPickerSheetState();
}

class _RegionPickerSheetState extends State<_RegionPickerSheet> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  Timer? _debounce;
  late PropertySearchCubit _cubit;

  @override
  void initState() {
    super.initState();
    _cubit = context.read<PropertySearchCubit>();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    final state = _cubit.state;
    if (state is! PropertySearchLoadedState) return;

    // Only load more if not searching
    if (!state.isRegionSearchActive &&
        _scrollController.position.pixels >=
            _scrollController.position.maxScrollExtent - 200 &&
        state.hasMoreRegions &&
        !state.isLoadingMoreRegions) {
      _cubit.loadMoreRegions();
    }
  }

  void _onSearchChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      _cubit.searchRegions(value);
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    _scrollController.dispose();
    // Clear search when closing - use saved reference
    _cubit.clearRegionSearch();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return BlocBuilder<PropertySearchCubit, PropertySearchState>(
      builder: (context, state) {
        final loadedState = state is PropertySearchLoadedState ? state : null;
        final regions = loadedState?.displayRegions ?? [];
        final hasMore = loadedState?.hasMoreRegions ?? false;
        final isLoadingMore = loadedState?.isLoadingMoreRegions ?? false;
        final isSearching = loadedState?.isSearchingRegions ?? false;
        final isSearchActive = loadedState?.isRegionSearchActive ?? false;

        return Container(
          height: MediaQuery.of(context).size.height * 0.7,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            children: [
              // Header
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border(bottom: BorderSide(color: Colors.grey[200]!)),
                ),
                child: Column(
                  children: [
                    Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        const FaIcon(
                          FontAwesomeIcons.locationDot,
                          size: 18,
                          color: AppColors.primary,
                        ),
                        const SizedBox(width: 10),
                        Text(
                          l10n.select_region_label,
                          style: getBoldStyle(
                            fontFamily: FontConstant.cairo,
                            fontSize: FontSize.size16,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const Spacer(),
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: const Icon(
                            Icons.close,
                            color: AppColors.textLight70,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Search Field
              Padding(
                padding: const EdgeInsets.all(16),
                child: TextField(
                  controller: _searchController,
                  onChanged: _onSearchChanged,
                  style: getRegularStyle(
                    fontFamily: FontConstant.cairo,
                    fontSize: FontSize.size14,
                    color: AppColors.textPrimary,
                  ),
                  decoration: InputDecoration(
                    hintText: l10n.search_for_region,
                    hintStyle: getRegularStyle(
                      fontFamily: FontConstant.cairo,
                      fontSize: FontSize.size14,
                      color: AppColors.textLight70,
                    ),
                    filled: true,
                    fillColor: Colors.grey[100],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    prefixIcon: isSearching
                        ? const Padding(
                            padding: EdgeInsets.all(12),
                            child: SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                          )
                        : const Icon(
                            Icons.search,
                            color: AppColors.primary,
                            size: 20,
                          ),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? GestureDetector(
                            onTap: () {
                              _searchController.clear();
                              _cubit.clearRegionSearch();
                            },
                            child: const Icon(Icons.close, size: 18),
                          )
                        : null,
                  ),
                ),
              ),

              // Clear Selection Option
              if (widget.selectedSlug != null)
                ListTile(
                  leading: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppColors.errorRed.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.close,
                      color: AppColors.errorRed,
                      size: 20,
                    ),
                  ),
                  title: Text(
                    l10n.clear_selection,
                    style: getMediumStyle(
                      fontFamily: FontConstant.cairo,
                      fontSize: FontSize.size14,
                      color: AppColors.errorRed,
                    ),
                  ),
                  onTap: () => widget.onSelect(null),
                ),

              // Regions List
              Expanded(
                child: regions.isEmpty && !isSearching
                    ? Center(
                        child: Text(
                          isSearchActive ? l10n.no_results_found : l10n.loading_label,
                          style: getRegularStyle(
                            fontFamily: FontConstant.cairo,
                            fontSize: FontSize.size14,
                            color: AppColors.textLight70,
                          ),
                        ),
                      )
                    : ListView.builder(
                        controller: _scrollController,
                        itemCount:
                            regions.length +
                            (hasMore && !isSearchActive ? 1 : 0),
                        itemBuilder: (context, index) {
                          if (index >= regions.length) {
                            return Padding(
                              padding: const EdgeInsets.all(16),
                              child: Center(
                                child: isLoadingMore
                                    ? const SizedBox(
                                        width: 24,
                                        height: 24,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                        ),
                                      )
                                    : const SizedBox.shrink(),
                              ),
                            );
                          }

                          final region = regions[index];
                          final isSelected = region.slug == widget.selectedSlug;

                          return ListTile(
                            leading: Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? AppColors.primary.withValues(alpha: 0.1)
                                    : Colors.grey[100],
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Center(
                                child: FaIcon(
                                  FontAwesomeIcons.locationDot,
                                  size: 16,
                                  color: isSelected
                                      ? AppColors.primary
                                      : AppColors.textLight70,
                                ),
                              ),
                            ),
                            title: Text(
                              region.title,
                              style: getMediumStyle(
                                fontFamily: FontConstant.cairo,
                                fontSize: FontSize.size14,
                                color: isSelected
                                    ? AppColors.primary
                                    : AppColors.textPrimary,
                              ),
                            ),
                            trailing: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: region.propertiesCount > 0
                                    ? AppColors.primary.withValues(alpha: 0.1)
                                    : Colors.grey[100],
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                '${region.propertiesCount}',
                                style: getMediumStyle(
                                  fontFamily: FontConstant.cairo,
                                  fontSize: FontSize.size12,
                                  color: region.propertiesCount > 0
                                      ? AppColors.primary
                                      : AppColors.textLight70,
                                ),
                              ),
                            ),
                            selected: isSelected,
                            onTap: () => widget.onSelect(region),
                          );
                        },
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}

/// Amenities Picker Bottom Sheet with multi-select and pagination
class _AmenitiesPickerSheet extends StatefulWidget {
  final Set<int> selectedIds;
  final Function(Set<int>) onSelect;

  const _AmenitiesPickerSheet({
    required this.selectedIds,
    required this.onSelect,
  });

  @override
  State<_AmenitiesPickerSheet> createState() => _AmenitiesPickerSheetState();
}

class _AmenitiesPickerSheetState extends State<_AmenitiesPickerSheet> {
  final ScrollController _scrollController = ScrollController();
  late PropertySearchCubit _cubit;
  late Set<int> _selectedIds;

  @override
  void initState() {
    super.initState();
    _cubit = context.read<PropertySearchCubit>();
    _selectedIds = Set.from(widget.selectedIds);
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    final state = _cubit.state;
    if (state is! PropertySearchLoadedState) return;

    if (_scrollController.position.pixels >=
            _scrollController.position.maxScrollExtent - 200 &&
        state.hasMoreAmenities &&
        !state.isLoadingMoreAmenities) {
      _cubit.loadMoreAmenities();
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return BlocBuilder<PropertySearchCubit, PropertySearchState>(
      builder: (context, state) {
        final loadedState = state is PropertySearchLoadedState ? state : null;
        final amenities = loadedState?.amenities ?? [];
        final hasMore = loadedState?.hasMoreAmenities ?? false;
        final isLoadingMore = loadedState?.isLoadingMoreAmenities ?? false;

        return Container(
          height: MediaQuery.of(context).size.height * 0.7,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            children: [
              // Header
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border(bottom: BorderSide(color: Colors.grey[200]!)),
                ),
                child: Column(
                  children: [
                    Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        const FaIcon(
                          FontAwesomeIcons.star,
                          size: 18,
                          color: AppColors.primary,
                        ),
                        const SizedBox(width: 10),
                        Text(
                          l10n.select_amenities,
                          style: getBoldStyle(
                            fontFamily: FontConstant.cairo,
                            fontSize: FontSize.size16,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const Spacer(),
                        if (_selectedIds.isNotEmpty)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              '${_selectedIds.length}',
                              style: getMediumStyle(
                                fontFamily: FontConstant.cairo,
                                fontSize: FontSize.size12,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        const SizedBox(width: 8),
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: const Icon(
                            Icons.close,
                            color: AppColors.textLight70,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Clear Selection Option
              if (_selectedIds.isNotEmpty)
                ListTile(
                  leading: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppColors.errorRed.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.close,
                      color: AppColors.errorRed,
                      size: 20,
                    ),
                  ),
                  title: Text(
                    l10n.clear_selection,
                    style: getMediumStyle(
                      fontFamily: FontConstant.cairo,
                      fontSize: FontSize.size14,
                      color: AppColors.errorRed,
                    ),
                  ),
                  onTap: () {
                    setState(() {
                      _selectedIds.clear();
                    });
                  },
                ),

              // Amenities List
              Expanded(
                child: amenities.isEmpty
                    ? Center(
                        child: Text(
                          l10n.loading_label,
                          style: getRegularStyle(
                            fontFamily: FontConstant.cairo,
                            fontSize: FontSize.size14,
                            color: AppColors.textLight70,
                          ),
                        ),
                      )
                    : ListView.builder(
                        controller: _scrollController,
                        itemCount: amenities.length + (hasMore ? 1 : 0),
                        itemBuilder: (context, index) {
                          if (index >= amenities.length) {
                            return Padding(
                              padding: const EdgeInsets.all(16),
                              child: Center(
                                child: isLoadingMore
                                    ? const SizedBox(
                                        width: 24,
                                        height: 24,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                        ),
                                      )
                                    : const SizedBox.shrink(),
                              ),
                            );
                          }

                          final amenity = amenities[index];
                          final isSelected = _selectedIds.contains(amenity.id);
                          final isDisabled =
                              amenity.propertiesCount == 0 && !isSelected;

                          return Opacity(
                            opacity: isDisabled ? 0.4 : 1.0,
                            child: ListTile(
                              leading: Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? AppColors.primary.withValues(alpha: 0.1)
                                      : Colors.grey[100],
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child:
                                    amenity.image != null &&
                                        amenity.image!.isNotEmpty
                                    ? ClipRRect(
                                        borderRadius: BorderRadius.circular(10),
                                        child: CachedNetworkImage(
                                          imageUrl: amenity.image!,
                                          width: 40,
                                          height: 40,
                                          fit: BoxFit.cover,
                                          errorWidget: (_, __, ___) => Center(
                                            child: FaIcon(
                                              FontAwesomeIcons.star,
                                              size: 16,
                                              color: isSelected
                                                  ? AppColors.primary
                                                  : AppColors.textLight70,
                                            ),
                                          ),
                                        ),
                                      )
                                    : Center(
                                        child: FaIcon(
                                          FontAwesomeIcons.star,
                                          size: 16,
                                          color: isSelected
                                              ? AppColors.primary
                                              : AppColors.textLight70,
                                        ),
                                      ),
                              ),
                              title: Text(
                                amenity.name,
                                style: getMediumStyle(
                                  fontFamily: FontConstant.cairo,
                                  fontSize: FontSize.size14,
                                  color: isSelected
                                      ? AppColors.primary
                                      : AppColors.textPrimary,
                                ),
                              ),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: amenity.propertiesCount > 0
                                          ? AppColors.primary.withValues(
                                              alpha: 0.1,
                                            )
                                          : Colors.grey[100],
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(
                                      '${amenity.propertiesCount}',
                                      style: getMediumStyle(
                                        fontFamily: FontConstant.cairo,
                                        fontSize: FontSize.size12,
                                        color: amenity.propertiesCount > 0
                                            ? AppColors.primary
                                            : AppColors.textLight70,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Icon(
                                    isSelected
                                        ? Icons.check_circle
                                        : Icons.circle_outlined,
                                    color: isSelected
                                        ? AppColors.primary
                                        : AppColors.textLight70,
                                    size: 24,
                                  ),
                                ],
                              ),
                              selected: isSelected,
                              onTap: isDisabled
                                  ? null
                                  : () {
                                      setState(() {
                                        if (isSelected) {
                                          _selectedIds.remove(amenity.id);
                                        } else {
                                          _selectedIds.add(amenity.id);
                                        }
                                      });
                                    },
                            ),
                          );
                        },
                      ),
              ),

              // Confirm Button
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 10,
                      offset: const Offset(0, -5),
                    ),
                  ],
                ),
                child: SafeArea(
                  child: SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: CustomButton(
                      onPressed: () => widget.onSelect(_selectedIds),

                      text: _selectedIds.isEmpty
                          ? l10n.confirm_label
                          : '${l10n.confirm_label} (${_selectedIds.length})',
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
