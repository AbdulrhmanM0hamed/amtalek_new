import '../../../../core/network/api_service.dart';
import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/api_helper.dart';
import '../models/country_model.dart';
import '../models/city_model.dart';

abstract class LocationsRepository {
  Future<ApiResult<CountriesResponseModel>> getCountries();
  
  Future<ApiResult<CitiesResponseModel>> getCities({
    required int countryId,
    int page = 1,
    int perPage = 10,
  });
}

class LocationsRepositoryImpl implements LocationsRepository {
  final ApiService _apiService;

  LocationsRepositoryImpl(this._apiService);

  @override
  Future<ApiResult<CountriesResponseModel>> getCountries() async {
    return await _apiService.safeGet<CountriesResponseModel>(
      ApiEndpoints.getCountries,
      queryParameters: {
        'created_from': 'mobile',
        'type': 'no',
      },
      fromJson: (data) => CountriesResponseModel.fromJson(data),
    );
  }

  @override
  Future<ApiResult<CitiesResponseModel>> getCities({
    required int countryId,
    int page = 1,
    int perPage = 10,
  }) async {
    return await _apiService.safeGet<CitiesResponseModel>(
      ApiEndpoints.getCities,
      queryParameters: {
        'country_id': countryId,
        'page': page,
        'per_page': perPage,
      },
      fromJson: (data) => CitiesResponseModel.fromJson(data),
    );
  }
}
