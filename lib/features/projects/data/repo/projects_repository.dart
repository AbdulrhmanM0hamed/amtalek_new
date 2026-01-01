import '../../../../core/network/api_service.dart';
import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/api_helper.dart';
import '../models/projects_extra_sections_response.dart';
import '../models/project_search_response.dart';
import '../models/project_search_criteria_response.dart';

abstract class ProjectsRepository {
  Future<ApiResult<ProjectsExtraSectionsResponse>> getProjectsExtraSections({
    required int countryId,
    int limit = 18,
  });

  Future<ApiResult<ProjectSearchResponse>> searchProjects({
    String? keyword,
    String? citySlug,
    String? companySlug,
    int? deliveryYear,
    int page = 1,
    int perPage = 10,
  });

  Future<ApiResult<ProjectSearchCriteriaResponse>> getProjectSearchCriteria();
}

class ProjectsRepositoryImpl implements ProjectsRepository {
  final ApiService _apiService;

  ProjectsRepositoryImpl(this._apiService);

  @override
  Future<ApiResult<ProjectsExtraSectionsResponse>> getProjectsExtraSections({
    required int countryId,
    int limit = 18,
  }) async {
    return await _apiService.safeGet<ProjectsExtraSectionsResponse>(
      ApiEndpoints.getProjectsExtraSections,
      queryParameters: {
        'country_id': countryId,
        'limit': limit,
      },
      fromJson: (data) => ProjectsExtraSectionsResponse.fromJson(data),
    );
  }

  @override
  Future<ApiResult<ProjectSearchResponse>> searchProjects({
    String? keyword,
    String? citySlug,
    String? companySlug,
    int? deliveryYear,
    int page = 1,
    int perPage = 10,
  }) async {
    final queryParams = <String, dynamic>{
      'page': page,
      'per_page': perPage,
    };
    
    if (keyword != null && keyword.isNotEmpty) {
      queryParams['keyword'] = keyword;
    }
    if (citySlug != null && citySlug.isNotEmpty) {
      queryParams['city'] = citySlug;
    }
    if (companySlug != null && companySlug.isNotEmpty) {
      queryParams['company_id'] = companySlug;
    }
    if (deliveryYear != null) {
      queryParams['delivery_date'] = deliveryYear;
    }

    return await _apiService.safeGet<ProjectSearchResponse>(
      ApiEndpoints.searchProjects,
      queryParameters: queryParams,
      fromJson: (data) => ProjectSearchResponse.fromJson(data),
    );
  }

  @override
  Future<ApiResult<ProjectSearchCriteriaResponse>> getProjectSearchCriteria() async {
    return await _apiService.safeGet<ProjectSearchCriteriaResponse>(
      ApiEndpoints.getProjectSearchCriteria,
      fromJson: (data) => ProjectSearchCriteriaResponse.fromJson(data),
    );
  }
}
