import 'package:amtalek_new/core/network/api_endpoints.dart';
import 'package:amtalek_new/core/network/api_helper.dart';
import 'package:amtalek_new/core/network/api_service.dart';
import 'package:amtalek_new/features/agent_details/data/model/company_details_response.dart';
import 'package:amtalek_new/features/agent_details/data/model/company_project_response.dart';
import 'package:amtalek_new/features/agent_details/data/model/company_property_response.dart';
import 'package:amtalek_new/features/agent_details/data/model/project_region_response.dart';
import 'package:amtalek_new/features/agent_details/data/model/company_comments_response.dart';

abstract class AgentsDetailsRepository {
  Future<ApiResult<CompanyDetailsResponse>> getCompanyDetails({
    int? vendorId,
    int? userId,
  });

  Future<ApiResult<CompanyPropertyResponse>> getCompanyProperties({
    int? vendorId,
    int? userId,
    int limit = 10,
    int page = 1,
  });

  Future<ApiResult<CompanyProjectResponse>> getCompanyProjects({
    required int vendorId,
    String? forWhat,
    int? regionId,
    int limit = 10,
    int page = 1,
  });

  Future<ApiResult<ProjectRegionResponse>> getCompanyProjectsRegions({
    required int vendorId,
  });

  Future<ApiResult<CompanyCommentsResponse>> getCompanyComments({
    required int vendorId,
    int page = 1,
  });

  Future<ApiResult<AddRatingResponse>> addRatingToVendor({
    required AddRatingRequest request,
  });
}

class AgentsDetailsRepositoryImpl implements AgentsDetailsRepository {
  final ApiService _apiService;
  AgentsDetailsRepositoryImpl(this._apiService);

  @override
  Future<ApiResult<CompanyDetailsResponse>> getCompanyDetails({
    int? vendorId,
    int? userId,
  }) async {
    final queryParameters = <String, dynamic>{};
    if (vendorId != null) {
      queryParameters['vendor_id'] = vendorId;
    }
    if (userId != null) {
      queryParameters['user_id'] = userId;
    }
    
    return await _apiService.safeGet<CompanyDetailsResponse>(
      ApiEndpoints.getCompanyDetails,
      queryParameters: queryParameters,
      fromJson: (data) => CompanyDetailsResponse.fromJson(data),
    );
  }

  @override
  Future<ApiResult<CompanyPropertyResponse>> getCompanyProperties({
    int? vendorId,
    int? userId,
    int limit = 10,
    int page = 1,
  }) async {
    final queryParameters = <String, dynamic>{
      'limit': limit,
      'page': page,
    };
    if (vendorId != null) {
      queryParameters['vendor_id'] = vendorId;
    }
    if (userId != null) {
      queryParameters['user_id'] = userId;
    }
    
    return await _apiService.safeGet<CompanyPropertyResponse>(
      ApiEndpoints.getCompanyProperties,
      queryParameters: queryParameters,
      fromJson: (data) => CompanyPropertyResponse.fromJson(data['data']),
    );
  }

  @override
  Future<ApiResult<CompanyProjectResponse>> getCompanyProjects({
    required int vendorId,
    String? forWhat,
    int? regionId,
    int limit = 10,
    int page = 1,
  }) async {
    final queryParameters = <String, dynamic>{
      'vendor_id': vendorId,
      'limit': limit,
      'page': page,
    };

    if (forWhat != null) {
      queryParameters['for_what'] = forWhat;
    }
    if (regionId != null) {
      queryParameters['region_id'] = regionId;
    }

    return await _apiService.safeGet<CompanyProjectResponse>(
      ApiEndpoints.getCompanyProjects,
      queryParameters: queryParameters,
      fromJson: (data) => CompanyProjectResponse.fromJson(data['data']),
    );
  }

  @override
  Future<ApiResult<ProjectRegionResponse>> getCompanyProjectsRegions({
    required int vendorId,
  }) async {
    return await _apiService.safeGet<ProjectRegionResponse>(
      ApiEndpoints.getCompanyProjectsRegions,
      queryParameters: {'vendor_id': vendorId},
      fromJson: (data) => ProjectRegionResponse.fromJson(data['data']),
    );
  }

  @override
  Future<ApiResult<CompanyCommentsResponse>> getCompanyComments({
    required int vendorId,
    int page = 1,
  }) async {
    return await _apiService.safeGet<CompanyCommentsResponse>(
      ApiEndpoints.addCompanyComments,
      queryParameters: {'vendor_id': vendorId, 'page': page},
      fromJson: (data) => CompanyCommentsResponse.fromJson(data['data']),
    );
  }

  @override
  Future<ApiResult<AddRatingResponse>> addRatingToVendor({
    required AddRatingRequest request,
  }) async {
    return await _apiService.safePost<AddRatingResponse>(
      ApiEndpoints.addRateToVendor,
      data: request.toJson(),
      fromJson: (data) => AddRatingResponse.fromJson(data),
    );
  }
}
