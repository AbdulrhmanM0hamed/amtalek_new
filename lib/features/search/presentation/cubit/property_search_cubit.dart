import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/mixins/language_refresh_mixin.dart';
import '../../../../core/services/service_locator.dart';
import '../../../../core/services/location_refresh_service.dart';
import '../../../../core/network/api_helper.dart';
import '../../../location/presentation/cubit/location_cubit.dart';
import '../../data/models/search_params.dart';
import '../../data/models/search_filter_models.dart';
import '../../data/models/property_search_models.dart';
import '../../data/repo/property_search_repository.dart';
import 'property_search_state.dart';

class PropertySearchCubit extends Cubit<PropertySearchState> with LanguageRefreshMixin {
  final PropertySearchRepository _repository;
  StreamSubscription<LocationChangeEvent>? _locationSubscription;

  PropertySearchCubit(this._repository) : super(PropertySearchInitial()) {
    // Register for language changes
    initLanguageRefresh('property_search_cubit');
    
    // Register for location changes
    _locationSubscription = LocationRefreshService.instance.register(
      id: 'PropertySearchCubit',
      onRefresh: _onLocationChanged,
    );
  }

  @override
  void onLanguageRefresh() {
    // Reload all data when language changes
    final currentState = state;
    if (currentState is PropertySearchLoadedState) {
      // Preserve current params and reload
      _loadAllData(currentState.params.copyWith(page: 1));
    } else {
      initSearch();
    }
  }

  /// Handle location change - reset and reload all data
  void _onLocationChanged(LocationChangeEvent event) {
    // Reset state and reload with new country_id
    emit(PropertySearchInitial());
  }

  /// Get country_id from LocationCubit
  int? _getCountryId() {
    try {
      final locationCubit = getIt<LocationCubit>();
      return locationCubit.getSavedCountryId();
    } catch (e) {
      return null;
    }
  }

  /// Initialize search - loads properties AND all filter options
  Future<void> initSearch({PropertySearchParams? initialParams}) async {
    emit(PropertySearchLoading());
    
    final countryId = _getCountryId();
    final params = initialParams?.copyWith(countryId: countryId) ?? 
        PropertySearchParams(countryId: countryId);
    
    try {
      await _loadAllData(params);
    } catch (e) {
      emit(PropertySearchError(e.toString()));
    }
  }

  /// Load all data (properties + all filter endpoints) with same params
  Future<void> _loadAllData(PropertySearchParams params, {bool isFilterUpdate = false}) async {
    final currentState = state;
    
    // Show loading state
    if (currentState is PropertySearchLoadedState && isFilterUpdate) {
      emit(currentState.copyWith(filtersLoading: true));
    }
    
    final queryParams = params.toQueryParams();
    
    try {
      // Call ALL endpoints in PARALLEL with SAME params using Future.wait
      final results = await Future.wait([
        _repository.searchProperties(queryParams),
        _repository.getPropertyTypes(queryParams),
        _repository.getPropertyInputs(queryParams),
        _repository.getCurrencies(queryParams),
        _repository.getPurposes(queryParams),
        _repository.getFinishing(queryParams),
        _repository.getRegions(queryParams),
        _repository.getAmenities(queryParams),
        _repository.getSearchTags(queryParams),
      ]);
      
      final propertiesResult = results[0] as ApiResult<PropertySearchResponse>;
      final typesResult = results[1] as ApiResult<PropertyTypesResponse>;
      final inputsResult = results[2] as ApiResult<PropertyInputsResponse>;
      final currenciesResult = results[3] as ApiResult<CurrenciesResponse>;
      final purposesResult = results[4] as ApiResult<PurposesResponse>;
      final finishingResult = results[5] as ApiResult<FinishingResponse>;
      final regionsResult = results[6] as ApiResult<RegionsResponse>;
      final amenitiesResult = results[7] as ApiResult<AmenitiesResponse>;
      final tagsResult = results[8] as ApiResult<SearchTagsResponse>;

      if (!propertiesResult.isSuccess) {
        final errorMsg = propertiesResult.error?.message ?? 'Failed to load properties';
        if (currentState is PropertySearchLoadedState) {
          emit(PropertySearchError(errorMsg, previousState: currentState));
        } else {
          emit(PropertySearchError(errorMsg));
        }
        return;
      }

      final response = propertiesResult.data!;
      
      emit(PropertySearchLoadedState(
        properties: response.data.properties,
        meta: response.data.meta,
        statistics: response.data.statistics,
        params: params,
        propertyTypes: typesResult.isSuccess ? typesResult.data!.data : [],
        propertyTypesMeta: typesResult.isSuccess ? typesResult.data!.meta?.toSearchMeta() : null,
        dynamicInputs: inputsResult.isSuccess ? inputsResult.data!.data : [],
        currencies: currenciesResult.isSuccess ? currenciesResult.data!.data : [],
        purposes: purposesResult.isSuccess ? purposesResult.data!.data : [],
        finishingTypes: finishingResult.isSuccess ? finishingResult.data!.data : [],
        regions: regionsResult.isSuccess ? regionsResult.data!.data : [],
        regionsMeta: regionsResult.isSuccess ? regionsResult.data!.meta?.toSearchMeta() : null,
        amenities: amenitiesResult.isSuccess ? amenitiesResult.data!.data : [],
        amenitiesMeta: amenitiesResult.isSuccess ? amenitiesResult.data!.meta?.toSearchMeta() : null,
        searchTags: tagsResult.isSuccess ? tagsResult.data!.data : [],
        searchTagsMeta: tagsResult.isSuccess ? tagsResult.data!.meta : null,
      ));
    } catch (e) {
      if (currentState is PropertySearchLoadedState) {
        emit(PropertySearchError(e.toString(), previousState: currentState));
      } else {
        emit(PropertySearchError(e.toString()));
      }
    }
  }

  /// Update filters - reloads ALL endpoints with new params
  Future<void> updateFilters(PropertySearchParams newParams) async {
    final currentState = state;
    if (currentState is! PropertySearchLoadedState) {
      await initSearch(initialParams: newParams);
      return;
    }

    // Ensure country_id is always included
    final countryId = newParams.countryId ?? currentState.params.countryId ?? _getCountryId();
    final params = newParams.copyWith(page: 1, countryId: countryId);
    
    try {
      await _loadAllData(params, isFilterUpdate: true);
    } catch (e) {
      emit(PropertySearchError(e.toString(), previousState: currentState));
    }
  }

  /// Update a single filter and reload all data
  Future<void> updateSingleFilter({
    String? propertyType,
    String? currency,
    String? purpose,
    String? finishing,
    String? region,
    String? forWhat,
    double? minPrice,
    double? maxPrice,
    double? minArea,
    double? maxArea,
    Map<String, String>? dynamicInputs,
    // Clear flags
    bool clearPropertyType = false,
    bool clearCurrency = false,
    bool clearPurpose = false,
    bool clearFinishing = false,
    bool clearRegion = false,
    bool clearForWhat = false,
    bool clearPrice = false,
    bool clearArea = false,
    bool clearDynamicInputs = false,
  }) async {
    final currentState = state;
    if (currentState is! PropertySearchLoadedState) return;

    final newParams = currentState.params.copyWith(
      propertyType: propertyType,
      currency: currency,
      purpose: purpose,
      finishing: finishing,
      region: region,
      forWhat: forWhat,
      minPrice: minPrice,
      maxPrice: maxPrice,
     
      dynamicInputs: dynamicInputs,
      clearPropertyType: clearPropertyType,
      clearCurrency: clearCurrency,
      clearPurpose: clearPurpose,
      clearFinishing: clearFinishing,
      clearRegion: clearRegion,
      clearForWhat: clearForWhat,
      clearMinPrice: clearPrice,
      clearMaxPrice: clearPrice,
      
      clearDynamicInputs: clearDynamicInputs,
    );

    await updateFilters(newParams);
  }

  /// Load more properties (pagination) - only loads properties, not filters
  Future<void> loadMore() async {
    final currentState = state;
    if (currentState is! PropertySearchLoadedState) return;
    if (currentState.isLoadingMore || !currentState.hasMorePages) return;

    emit(currentState.copyWith(isLoadingMore: true));

    final nextPage = (currentState.meta?.currentPage ?? 0) + 1;
    final params = currentState.params.copyWith(page: nextPage);

    try {
      final result = await _repository.searchProperties(params.toQueryParams());

      if (result.isSuccess) {
        final response = result.data!;
        emit(currentState.copyWith(
          properties: [...currentState.properties, ...response.data.properties],
          meta: response.data.meta,
          params: params,
          isLoadingMore: false,
        ));
      } else {
        emit(currentState.copyWith(isLoadingMore: false));
      }
    } catch (e) {
      emit(currentState.copyWith(isLoadingMore: false));
    }
  }

  /// Refresh - reloads all data
  Future<void> refresh() async {
    final currentState = state;
    if (currentState is! PropertySearchLoadedState) {
      await initSearch();
      return;
    }

    emit(currentState.copyWith(isRefreshing: true));

    final params = currentState.params.copyWith(page: 1);

    try {
      await _loadAllData(params);
    } catch (e) {
      emit(currentState.copyWith(isRefreshing: false));
    }
  }

  /// Clear all filters
  Future<void> clearFilters() async {
    final countryId = _getCountryId();
    await updateFilters(PropertySearchParams(countryId: countryId));
  }

  /// Search by keyword
  Future<void> searchByKeyword(String keyword) async {
    final currentState = state;
    if (currentState is PropertySearchLoadedState) {
      await updateFilters(currentState.params.copyWith(
        keyword: keyword.isNotEmpty ? keyword : null,
        clearKeyword: keyword.isEmpty,
      ));
    } else {
      await initSearch(initialParams: PropertySearchParams(keyword: keyword));
    }
  }

  /// Load more property types (pagination)
  Future<void> loadMorePropertyTypes() async {
    final currentState = state;
    if (currentState is! PropertySearchLoadedState) return;
    if (currentState.isLoadingMorePropertyTypes || !currentState.hasMorePropertyTypes) return;

    emit(currentState.copyWith(isLoadingMorePropertyTypes: true));

    final nextPage = (currentState.propertyTypesMeta?.currentPage ?? 0) + 1;
    final queryParams = currentState.params.toQueryParams();
    queryParams['page'] = nextPage;

    try {
      final result = await _repository.getPropertyTypes(queryParams);

      if (result.isSuccess) {
        final response = result.data!;
        emit(currentState.copyWith(
          propertyTypes: [...currentState.propertyTypes, ...response.data],
          propertyTypesMeta: response.meta?.toSearchMeta(),
          isLoadingMorePropertyTypes: false,
        ));
      } else {
        emit(currentState.copyWith(isLoadingMorePropertyTypes: false));
      }
    } catch (e) {
      emit(currentState.copyWith(isLoadingMorePropertyTypes: false));
    }
  }

  /// Load more regions (pagination)
  Future<void> loadMoreRegions() async {
    final currentState = state;
    if (currentState is! PropertySearchLoadedState) return;
    if (currentState.isLoadingMoreRegions || !currentState.hasMoreRegions) return;

    emit(currentState.copyWith(isLoadingMoreRegions: true));

    final nextPage = (currentState.regionsMeta?.currentPage ?? 0) + 1;
    final queryParams = currentState.params.toQueryParams();
    queryParams['page'] = nextPage;

    try {
      final result = await _repository.getRegions(queryParams);

      if (result.isSuccess) {
        final response = result.data!;
        emit(currentState.copyWith(
          regions: [...currentState.regions, ...response.data],
          regionsMeta: response.meta?.toSearchMeta(),
          isLoadingMoreRegions: false,
        ));
      } else {
        emit(currentState.copyWith(isLoadingMoreRegions: false));
      }
    } catch (e) {
      emit(currentState.copyWith(isLoadingMoreRegions: false));
    }
  }

  /// Search regions by keyword (calls API with region_keyword)
  Future<void> searchRegions(String keyword) async {
    final currentState = state;
    if (currentState is! PropertySearchLoadedState) return;

    // If keyword is empty, clear search results
    if (keyword.isEmpty) {
      emit(currentState.copyWith(
        clearSearchedRegions: true,
        clearRegionSearchKeyword: true,
        isSearchingRegions: false,
      ));
      return;
    }

    emit(currentState.copyWith(
      isSearchingRegions: true,
      regionSearchKeyword: keyword,
    ));

    final queryParams = currentState.params.toQueryParams();
    queryParams['region_keyword'] = keyword;
    queryParams['page'] = 1;

    try {
      final result = await _repository.getRegions(queryParams);

      if (result.isSuccess) {
        final response = result.data!;
        // Get fresh state in case it changed
        final freshState = state;
        if (freshState is PropertySearchLoadedState) {
          emit(freshState.copyWith(
            searchedRegions: response.data,
            isSearchingRegions: false,
          ));
        }
      } else {
        final freshState = state;
        if (freshState is PropertySearchLoadedState) {
          emit(freshState.copyWith(isSearchingRegions: false));
        }
      }
    } catch (e) {
      final freshState = state;
      if (freshState is PropertySearchLoadedState) {
        emit(freshState.copyWith(isSearchingRegions: false));
      }
    }
  }

  /// Clear region search
  void clearRegionSearch() {
    final currentState = state;
    if (currentState is! PropertySearchLoadedState) return;
    
    emit(currentState.copyWith(
      clearSearchedRegions: true,
      clearRegionSearchKeyword: true,
      isSearchingRegions: false,
    ));
  }

  /// Load more amenities (pagination)
  Future<void> loadMoreAmenities() async {
    final currentState = state;
    if (currentState is! PropertySearchLoadedState) return;
    if (currentState.isLoadingMoreAmenities || !currentState.hasMoreAmenities) return;

    emit(currentState.copyWith(isLoadingMoreAmenities: true));

    final nextPage = (currentState.amenitiesMeta?.currentPage ?? 0) + 1;
    final queryParams = currentState.params.toQueryParams();
    queryParams['page'] = nextPage;

    try {
      final result = await _repository.getAmenities(queryParams);

      if (result.isSuccess) {
        final response = result.data!;
        emit(currentState.copyWith(
          amenities: [...currentState.amenities, ...response.data],
          amenitiesMeta: response.meta?.toSearchMeta(),
          isLoadingMoreAmenities: false,
        ));
      } else {
        emit(currentState.copyWith(isLoadingMoreAmenities: false));
      }
    } catch (e) {
      emit(currentState.copyWith(isLoadingMoreAmenities: false));
    }
  }

  /// Load more search tags (pagination)
  Future<void> loadMoreSearchTags() async {
    final currentState = state;
    if (currentState is! PropertySearchLoadedState) return;
    if (currentState.isLoadingMoreSearchTags || !currentState.hasMoreSearchTags) return;

    emit(currentState.copyWith(isLoadingMoreSearchTags: true));

    final nextPage = (currentState.searchTagsMeta?.currentPage ?? 0) + 1;
    final queryParams = currentState.params.toQueryParams();
    queryParams['page'] = nextPage;

    try {
      final result = await _repository.getSearchTags(queryParams);

      if (result.isSuccess) {
        final response = result.data!;
        emit(currentState.copyWith(
          searchTags: [...currentState.searchTags, ...response.data],
          searchTagsMeta: response.meta,
          isLoadingMoreSearchTags: false,
        ));
      } else {
        emit(currentState.copyWith(isLoadingMoreSearchTags: false));
      }
    } catch (e) {
      emit(currentState.copyWith(isLoadingMoreSearchTags: false));
    }
  }

  @override
  Future<void> close() {
    disposeLanguageRefresh();
    _locationSubscription?.cancel();
    LocationRefreshService.instance.unregister('PropertySearchCubit');
    return super.close();
  }
}
