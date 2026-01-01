import 'package:equatable/equatable.dart';
import '../../../../core/models/property_card_model.dart';
import '../../data/models/property_search_models.dart';
import '../../data/models/search_filter_models.dart';
import '../../data/models/search_params.dart';

abstract class PropertySearchState extends Equatable {
  const PropertySearchState();

  @override
  List<Object?> get props => [];
}

class PropertySearchInitial extends PropertySearchState {}

class PropertySearchLoading extends PropertySearchState {}

class PropertySearchLoadedState extends PropertySearchState {
  final List<PropertyCardModel> properties;
  final PropertySearchMeta? meta;
  final PropertySearchStatistics? statistics;
  final PropertySearchParams params;
  
  // Filter options with counts - updated on every filter change
  final List<SearchPropertyType> propertyTypes;
  final List<SearchDynamicInput> dynamicInputs;
  final List<SearchCurrency> currencies;
  final List<SearchPurpose> purposes;
  final List<SearchFinishing> finishingTypes;
  final List<SearchRegion> regions;
  final List<SearchAmenity> amenities;
  final List<SearchTag> searchTags;
  
  // Pagination meta for filters
  final PropertySearchMeta? propertyTypesMeta;
  final PropertySearchMeta? regionsMeta;
  final PropertySearchMeta? amenitiesMeta;
  final SearchTagsMeta? searchTagsMeta;
  
  // Region search
  final List<SearchRegion>? searchedRegions;
  final String? regionSearchKeyword;
  final bool isSearchingRegions;
  
  // Loading states
  final bool isLoadingMore;
  final bool isRefreshing;
  final bool filtersLoading;
  final bool isLoadingMorePropertyTypes;
  final bool isLoadingMoreRegions;
  final bool isLoadingMoreAmenities;
  final bool isLoadingMoreSearchTags;

  const PropertySearchLoadedState({
    required this.properties,
    this.meta,
    this.statistics,
    required this.params,
    this.propertyTypes = const [],
    this.dynamicInputs = const [],
    this.currencies = const [],
    this.purposes = const [],
    this.finishingTypes = const [],
    this.regions = const [],
    this.amenities = const [],
    this.searchTags = const [],
    this.propertyTypesMeta,
    this.regionsMeta,
    this.amenitiesMeta,
    this.searchTagsMeta,
    this.searchedRegions,
    this.regionSearchKeyword,
    this.isSearchingRegions = false,
    this.isLoadingMore = false,
    this.isRefreshing = false,
    this.filtersLoading = false,
    this.isLoadingMorePropertyTypes = false,
    this.isLoadingMoreRegions = false,
    this.isLoadingMoreAmenities = false,
    this.isLoadingMoreSearchTags = false,
  });

  bool get hasMorePages => meta?.hasMorePages ?? false;
  bool get hasMorePropertyTypes => propertyTypesMeta?.hasMorePages ?? false;
  bool get hasMoreRegions => regionsMeta?.hasMorePages ?? false;
  bool get hasMoreAmenities => amenitiesMeta?.hasMorePages ?? false;
  bool get hasMoreSearchTags => searchTagsMeta?.hasMorePages ?? false;
  int get totalResults => meta?.total ?? statistics?.totalCount ?? properties.length;
  
  /// Get regions to display - searched results or all regions
  List<SearchRegion> get displayRegions => searchedRegions ?? regions;
  bool get isRegionSearchActive => regionSearchKeyword != null && regionSearchKeyword!.isNotEmpty;

  PropertySearchLoadedState copyWith({
    List<PropertyCardModel>? properties,
    PropertySearchMeta? meta,
    PropertySearchStatistics? statistics,
    PropertySearchParams? params,
    List<SearchPropertyType>? propertyTypes,
    List<SearchDynamicInput>? dynamicInputs,
    List<SearchCurrency>? currencies,
    List<SearchPurpose>? purposes,
    List<SearchFinishing>? finishingTypes,
    List<SearchRegion>? regions,
    List<SearchAmenity>? amenities,
    List<SearchTag>? searchTags,
    PropertySearchMeta? propertyTypesMeta,
    PropertySearchMeta? regionsMeta,
    PropertySearchMeta? amenitiesMeta,
    SearchTagsMeta? searchTagsMeta,
    List<SearchRegion>? searchedRegions,
    String? regionSearchKeyword,
    bool? isSearchingRegions,
    bool? isLoadingMore,
    bool? isRefreshing,
    bool? filtersLoading,
    bool? isLoadingMorePropertyTypes,
    bool? isLoadingMoreRegions,
    bool? isLoadingMoreAmenities,
    bool? isLoadingMoreSearchTags,
    bool clearSearchedRegions = false,
    bool clearRegionSearchKeyword = false,
  }) {
    return PropertySearchLoadedState(
      properties: properties ?? this.properties,
      meta: meta ?? this.meta,
      statistics: statistics ?? this.statistics,
      params: params ?? this.params,
      propertyTypes: propertyTypes ?? this.propertyTypes,
      dynamicInputs: dynamicInputs ?? this.dynamicInputs,
      currencies: currencies ?? this.currencies,
      purposes: purposes ?? this.purposes,
      finishingTypes: finishingTypes ?? this.finishingTypes,
      regions: regions ?? this.regions,
      amenities: amenities ?? this.amenities,
      searchTags: searchTags ?? this.searchTags,
      propertyTypesMeta: propertyTypesMeta ?? this.propertyTypesMeta,
      regionsMeta: regionsMeta ?? this.regionsMeta,
      amenitiesMeta: amenitiesMeta ?? this.amenitiesMeta,
      searchTagsMeta: searchTagsMeta ?? this.searchTagsMeta,
      searchedRegions: clearSearchedRegions ? null : (searchedRegions ?? this.searchedRegions),
      regionSearchKeyword: clearRegionSearchKeyword ? null : (regionSearchKeyword ?? this.regionSearchKeyword),
      isSearchingRegions: isSearchingRegions ?? this.isSearchingRegions,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      filtersLoading: filtersLoading ?? this.filtersLoading,
      isLoadingMorePropertyTypes: isLoadingMorePropertyTypes ?? this.isLoadingMorePropertyTypes,
      isLoadingMoreRegions: isLoadingMoreRegions ?? this.isLoadingMoreRegions,
      isLoadingMoreAmenities: isLoadingMoreAmenities ?? this.isLoadingMoreAmenities,
      isLoadingMoreSearchTags: isLoadingMoreSearchTags ?? this.isLoadingMoreSearchTags,
    );
  }

  @override
  List<Object?> get props => [
        properties,
        meta,
        statistics,
        params,
        propertyTypes,
        dynamicInputs,
        currencies,
        purposes,
        finishingTypes,
        regions,
        amenities,
        searchTags,
        propertyTypesMeta,
        regionsMeta,
        amenitiesMeta,
        searchTagsMeta,
        searchedRegions,
        regionSearchKeyword,
        isSearchingRegions,
        isLoadingMore,
        isRefreshing,
        filtersLoading,
        isLoadingMorePropertyTypes,
        isLoadingMoreRegions,
        isLoadingMoreAmenities,
        isLoadingMoreSearchTags,
      ];
}

class PropertySearchError extends PropertySearchState {
  final String message;
  final PropertySearchLoadedState? previousState;

  const PropertySearchError(this.message, {this.previousState});

  @override
  List<Object?> get props => [message, previousState];
}
