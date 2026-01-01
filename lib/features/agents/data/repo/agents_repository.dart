import '../../../../core/network/api_service.dart';
import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/api_helper.dart';
import '../models/agents_response.dart';


abstract class AgentsRepository {
  Future<ApiResult<CompaniesResponse>> getAllCompanies({
    int page = 1,
    String? keyword,
    int? countryId,
    String? vendorType,
  });
  
  Future<ApiResult<Map<String, dynamic>>> addCompanyToWishlist(int companyId);

}

class AgentsRepositoryImpl implements AgentsRepository {
  final ApiService _apiService;

  AgentsRepositoryImpl(this._apiService);

  @override
  Future<ApiResult<CompaniesResponse>> getAllCompanies({
    int page = 1,
    String? keyword,
    int? countryId,
    String? vendorType,
  }) async {
    final queryParameters = <String, dynamic>{'page': page};
    
    if (keyword != null && keyword.isNotEmpty) {
      queryParameters['keyword'] = keyword;
    }
    
    if (countryId != null) {
      queryParameters['country_id'] = countryId;
    }
    
    if (vendorType != null && vendorType.isNotEmpty) {
      queryParameters['vendor_type'] = vendorType;
    }
    
    return await _apiService.safeGet<CompaniesResponse>(
      ApiEndpoints.getAllCompanies,
      queryParameters: queryParameters,
      fromJson: (data) => CompaniesResponse.fromJson(data),
    );
  }
  
  @override
  Future<ApiResult<Map<String, dynamic>>> addCompanyToWishlist(int companyId) async {
    return await _apiService.safePost<Map<String, dynamic>>(
      ApiEndpoints.addCompanyToWishlist,
      data: {
        'vendors_ids': [companyId],
      },
      fromJson: (data) => data as Map<String, dynamic>,
    );
  }
  
}
