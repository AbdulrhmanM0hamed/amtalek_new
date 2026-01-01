import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/api_service.dart';
import '../../../../core/network/api_helper.dart';
import '../models/property_search_models.dart';
import '../models/search_filter_models.dart';

abstract class PropertySearchRepository {
  /// Search properties with filters
  Future<ApiResult<PropertySearchResponse>> searchProperties(Map<String, dynamic> queryParams);
  
  /// Get property types with counts
  Future<ApiResult<PropertyTypesResponse>> getPropertyTypes(Map<String, dynamic> queryParams);
  
  /// Get dynamic inputs (bedrooms, bathrooms, etc.) with counts
  Future<ApiResult<PropertyInputsResponse>> getPropertyInputs(Map<String, dynamic> queryParams);
  
  /// Get currencies with counts
  Future<ApiResult<CurrenciesResponse>> getCurrencies(Map<String, dynamic> queryParams);
  
  /// Get purpose types with counts
  Future<ApiResult<PurposesResponse>> getPurposes(Map<String, dynamic> queryParams);
  
  /// Get finishing types with counts
  Future<ApiResult<FinishingResponse>> getFinishing(Map<String, dynamic> queryParams);
  
  /// Get regions with counts
  Future<ApiResult<RegionsResponse>> getRegions(Map<String, dynamic> queryParams);
  
  /// Get amenities with counts
  Future<ApiResult<AmenitiesResponse>> getAmenities(Map<String, dynamic> queryParams);
  
  /// Get search tags (quick search suggestions)
  Future<ApiResult<SearchTagsResponse>> getSearchTags(Map<String, dynamic> queryParams);
}

class PropertySearchRepositoryImpl implements PropertySearchRepository {
  final ApiService _apiService;

  PropertySearchRepositoryImpl(this._apiService);

  @override
  Future<ApiResult<PropertySearchResponse>> searchProperties(Map<String, dynamic> queryParams) async {
    return await _apiService.safeGet<PropertySearchResponse>(
      ApiEndpoints.searchProperties,
      queryParameters: queryParams,
      fromJson: (json) => PropertySearchResponse.fromJson(json),
    );
  }

  @override
  Future<ApiResult<PropertyTypesResponse>> getPropertyTypes(Map<String, dynamic> queryParams) async {
    return await _apiService.safeGet<PropertyTypesResponse>(
      ApiEndpoints.searchPropertyTypes,
      queryParameters: queryParams,
      fromJson: (json) => PropertyTypesResponse.fromJson(json),
    );
  }

  @override
  Future<ApiResult<PropertyInputsResponse>> getPropertyInputs(Map<String, dynamic> queryParams) async {
    return await _apiService.safeGet<PropertyInputsResponse>(
      ApiEndpoints.searchPropertyInputs,
      queryParameters: queryParams,
      fromJson: (json) => PropertyInputsResponse.fromJson(json),
    );
  }

  @override
  Future<ApiResult<CurrenciesResponse>> getCurrencies(Map<String, dynamic> queryParams) async {
    return await _apiService.safeGet<CurrenciesResponse>(
      ApiEndpoints.searchPropertyCurrencies,
      queryParameters: queryParams,
      fromJson: (json) => CurrenciesResponse.fromJson(json),
    );
  }

  @override
  Future<ApiResult<PurposesResponse>> getPurposes(Map<String, dynamic> queryParams) async {
    return await _apiService.safeGet<PurposesResponse>(
      ApiEndpoints.searchPropertyPurpose,
      queryParameters: queryParams,
      fromJson: (json) => PurposesResponse.fromJson(json),
    );
  }

  @override
  Future<ApiResult<FinishingResponse>> getFinishing(Map<String, dynamic> queryParams) async {
    return await _apiService.safeGet<FinishingResponse>(
      ApiEndpoints.searchPropertyFinishing,
      queryParameters: queryParams,
      fromJson: (json) => FinishingResponse.fromJson(json),
    );
  }

  @override
  Future<ApiResult<RegionsResponse>> getRegions(Map<String, dynamic> queryParams) async {
    return await _apiService.safeGet<RegionsResponse>(
      ApiEndpoints.searchMobileRegions,
      queryParameters: queryParams,
      fromJson: (json) => RegionsResponse.fromJson(json),
    );
  }

  @override
  Future<ApiResult<AmenitiesResponse>> getAmenities(Map<String, dynamic> queryParams) async {
    return await _apiService.safeGet<AmenitiesResponse>(
      ApiEndpoints.searchMobileAmenities,
      queryParameters: queryParams,
      fromJson: (json) => AmenitiesResponse.fromJson(json),
    );
  }

  @override
  Future<ApiResult<SearchTagsResponse>> getSearchTags(Map<String, dynamic> queryParams) async {
    return await _apiService.safeGet<SearchTagsResponse>(
      ApiEndpoints.searchMobileTags,
      queryParameters: queryParams,
      fromJson: (json) => SearchTagsResponse.fromJson(json),
    );
  }
}
