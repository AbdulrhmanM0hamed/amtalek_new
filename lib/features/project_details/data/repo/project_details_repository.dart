import '../../../../core/network/api_service.dart';
import '../../../../core/network/api_helper.dart';
import '../models/project_details_response.dart';
import '../models/project_description_response.dart';
import '../models/project_sliders_response.dart';
import '../models/project_specs_response.dart';
import '../models/project_properties_response.dart';

abstract class ProjectDetailsRepository {
  Future<ApiResult<ProjectDetailsResponse>> getProjectDetails(int projectId);
  Future<ApiResult<ProjectDescriptionResponse>> getProjectDescription(int projectId);
  Future<ApiResult<ProjectSlidersResponse>> getProjectSliders(int projectId);
  Future<ApiResult<ProjectSpecsResponse>> getProjectSpecs(int projectId);
  Future<ApiResult<ProjectPropertiesResponse>> getProjectProperties(int projectId, {int page = 1});
}

class ProjectDetailsRepositoryImpl implements ProjectDetailsRepository {
  final ApiService _apiService;

  ProjectDetailsRepositoryImpl(this._apiService);

  @override
  Future<ApiResult<ProjectDetailsResponse>> getProjectDetails(int projectId) async {
    return await _apiService.safeGet<ProjectDetailsResponse>(
      '/project/$projectId',
      fromJson: (data) => ProjectDetailsResponse.fromJson(data),
    );
  }

  @override
  Future<ApiResult<ProjectDescriptionResponse>> getProjectDescription(int projectId) async {
    return await _apiService.safeGet<ProjectDescriptionResponse>(
      '/project/$projectId/description',
      fromJson: (data) => ProjectDescriptionResponse.fromJson(data),
    );
  }

  @override
  Future<ApiResult<ProjectSlidersResponse>> getProjectSliders(int projectId) async {
    return await _apiService.safeGet<ProjectSlidersResponse>(
      '/project/$projectId/sliders',
      fromJson: (data) => ProjectSlidersResponse.fromJson(data),
    );
  }

  @override
  Future<ApiResult<ProjectSpecsResponse>> getProjectSpecs(int projectId) async {
    return await _apiService.safeGet<ProjectSpecsResponse>(
      '/project/$projectId/specs',
      fromJson: (data) => ProjectSpecsResponse.fromJson(data),
    );
  }

  @override
  Future<ApiResult<ProjectPropertiesResponse>> getProjectProperties(int projectId, {int page = 1}) async {
    return await _apiService.safeGet<ProjectPropertiesResponse>(
      '/project/$projectId/properties',
      queryParameters: {'page': page},
      fromJson: (data) => ProjectPropertiesResponse.fromJson(data),
    );
  }
}
