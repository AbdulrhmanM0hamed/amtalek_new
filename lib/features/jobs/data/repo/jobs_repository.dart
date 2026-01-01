import '../../../../core/network/api_service.dart';
import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/api_helper.dart';
import '../models/jobs_response.dart';
import '../models/job_filter_models.dart';

abstract class JobsRepository {
  Future<ApiResult<JobsResponse>> getJobs({
    int page = 1,
    String? keyword,
    int? experienceFrom,
    int? experienceTo,
    int? workPlaceId,
    int? countryId,
    int? cityId,
    int? regionId,
    int? categoryId,
    int? typeId,
    String? datePosted,
  });

  Future<ApiResult<List<JobWorkPlaceFilter>>> getWorkPlaces();
  Future<ApiResult<List<JobCategoryFilter>>> getCategories();
  Future<ApiResult<List<JobTypeFilter>>> getJobTypes();
}

class JobsRepositoryImpl implements JobsRepository {
  final ApiService _apiService;

  JobsRepositoryImpl(this._apiService);

  @override
  Future<ApiResult<JobsResponse>> getJobs({
    int page = 1,
    String? keyword,
    int? experienceFrom,
    int? experienceTo,
    int? workPlaceId,
    int? countryId,
    int? cityId,
    int? regionId,
    int? categoryId,
    int? typeId,
    String? datePosted,
  }) async {
    final queryParameters = <String, dynamic>{'page': page};

    if (keyword != null && keyword.isNotEmpty) {
      queryParameters['keyword'] = keyword;
    }
    if (experienceFrom != null) {
      queryParameters['experience_from'] = experienceFrom;
    }
    if (experienceTo != null) {
      queryParameters['experience_to'] = experienceTo;
    }
    if (workPlaceId != null) {
      queryParameters['work_palace_id'] = workPlaceId;
    }
    if (countryId != null) {
      queryParameters['country_id'] = countryId;
    }
    if (cityId != null) {
      queryParameters['city_id'] = cityId;
    }
    if (regionId != null) {
      queryParameters['region_id'] = regionId;
    }
    if (categoryId != null) {
      queryParameters['category_id'] = categoryId;
    }
    if (typeId != null) {
      queryParameters['type_id'] = typeId;
    }
    if (datePosted != null && datePosted.isNotEmpty) {
      queryParameters['date_filter'] = datePosted;
    }

    return await _apiService.safeGet<JobsResponse>(
      ApiEndpoints.getJobs,
      queryParameters: queryParameters,
      fromJson: (data) => JobsResponse.fromJson(data),
    );
  }

  @override
  Future<ApiResult<List<JobWorkPlaceFilter>>> getWorkPlaces() async {
    return await _apiService.safeGet<List<JobWorkPlaceFilter>>(
      ApiEndpoints.getJobsWorkPlaces,
      fromJson: (data) {
        final dataMap = data['data'] as Map<String, dynamic>? ?? {};
        final list = dataMap['data'] as List<dynamic>? ?? [];
        return list.map((e) => JobWorkPlaceFilter.fromJson(e as Map<String, dynamic>)).toList();
      },
    );
  }

  @override
  Future<ApiResult<List<JobCategoryFilter>>> getCategories() async {
    return await _apiService.safeGet<List<JobCategoryFilter>>(
      ApiEndpoints.getJobsCategories,
      fromJson: (data) {
        final dataMap = data['data'] as Map<String, dynamic>? ?? {};
        final list = dataMap['data'] as List<dynamic>? ?? [];
        return list.map((e) => JobCategoryFilter.fromJson(e as Map<String, dynamic>)).toList();
      },
    );
  }

  @override
  Future<ApiResult<List<JobTypeFilter>>> getJobTypes() async {
    return await _apiService.safeGet<List<JobTypeFilter>>(
      ApiEndpoints.getJobsTypes,
      fromJson: (data) {
        final dataMap = data['data'] as Map<String, dynamic>? ?? {};
        final list = dataMap['data'] as List<dynamic>? ?? [];
        return list.map((e) => JobTypeFilter.fromJson(e as Map<String, dynamic>)).toList();
      },
    );
  }
}
