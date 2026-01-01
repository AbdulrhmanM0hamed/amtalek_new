import '../../../../core/network/api_service.dart';
import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/api_helper.dart';
import '../models/countries_response.dart';
import '../models/cities_response.dart';
import '../models/region_model.dart';
import '../models/sub_region_model.dart';

abstract class LocationRepository {
  Future<ApiResult<CountriesResponse>> getCountries({int page = 1});
  Future<ApiResult<CitiesResponse>> getCities({
    required int countryId,
    int page = 1,
  });
  Future<ApiResult<List<RegionModel>>> getRegions({required int cityId});
  Future<ApiResult<List<SubRegionModel>>> getSubRegions({required int regionId});
}

class LocationRepositoryImpl implements LocationRepository {
  final ApiService _apiService;

  LocationRepositoryImpl(this._apiService);

  @override
  Future<ApiResult<CountriesResponse>> getCountries({int page = 1}) async {
    return await _apiService.safeGet<CountriesResponse>(
      ApiEndpoints.getCountries,
      queryParameters: {'page': page},
      fromJson: (data) => CountriesResponse.fromJson(data),
    );
  }

  @override
  Future<ApiResult<CitiesResponse>> getCities({
    required int countryId,
    int page = 1,
  }) async {
    return await _apiService.safeGet<CitiesResponse>(
      ApiEndpoints.getCities,
      queryParameters: {
        'country_id': countryId,
        'page': page,
      },
      fromJson: (data) => CitiesResponse.fromJson(data),
    );
  }

  @override
  Future<ApiResult<List<RegionModel>>> getRegions({required int cityId}) async {
    return await _apiService.safeGet<List<RegionModel>>(
      ApiEndpoints.getRegions,
      queryParameters: {'city_id': cityId},
      fromJson: (data) {
        final dataMap = data['data'] as Map<String, dynamic>? ?? {};
        final list = dataMap['data'] as List<dynamic>? ?? [];
        return list.map((e) => RegionModel.fromJson(e as Map<String, dynamic>)).toList();
      },
    );
  }

  @override
  Future<ApiResult<List<SubRegionModel>>> getSubRegions({required int regionId}) async {
    return await _apiService.safeGet<List<SubRegionModel>>(
      ApiEndpoints.getSubRegions,
      queryParameters: {'region_id': regionId},
      fromJson: (data) {
        final dataMap = data['data'] as Map<String, dynamic>? ?? {};
        final list = dataMap['data'] as List<dynamic>? ?? [];
        return list.map((e) => SubRegionModel.fromJson(e as Map<String, dynamic>)).toList();
      },
    );
  }
}
