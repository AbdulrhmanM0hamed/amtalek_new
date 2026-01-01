import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/api_service.dart';
import '../../../../core/network/api_helper.dart';
import '../models/property_offers_response.dart';

abstract class PropertyOffersRepository {
  Future<ApiResult<PropertyOffersResponse>> getPropertyOffers({
    required String forWhat,
    int page = 1,
    int? country,
  });
}

class PropertyOffersRepositoryImpl implements PropertyOffersRepository {
  final ApiService _apiService;

  PropertyOffersRepositoryImpl(this._apiService);

  @override
  Future<ApiResult<PropertyOffersResponse>> getPropertyOffers({
    required String forWhat,
    int page = 1,
    int? country,
  }) async {
    final queryParameters = <String, dynamic>{
      'priority': 'featured',
      'for_what': forWhat,
      'page': page,
    };
    
    if (country != null) {
      queryParameters['country'] = country;
    }
    
    return await _apiService.safeGet<PropertyOffersResponse>(
      ApiEndpoints.getPropertyOffers,
      queryParameters: queryParameters,
      fromJson: (json) => PropertyOffersResponse.fromJson(json),
    );
  }
}
