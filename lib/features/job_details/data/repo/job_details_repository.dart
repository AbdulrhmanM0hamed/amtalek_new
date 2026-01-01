import 'dart:io';
import 'dart:developer' as developer;
import '../../../../core/network/api_service.dart';
import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/api_helper.dart';
import '../models/job_details_response.dart';

abstract class JobDetailsRepository {
  Future<ApiResult<JobDetailsResponse>> getJobDetails(int jobId);
  Future<ApiResult<CompanyJobDetailsResponse>> getCompanyJobDetails({
    required String companyType,
    int? companyId,
  });
  Future<ApiResult<CompanyJobListResponse>> getCompanyJobList({
    required String companyType,
    int? companyId,
    int page = 1,
  });
  Future<ApiResult<JobApplyResponse>> applyForJob({
    required int jobId,
    required String name,
    required String phone,
    required String email,
    required int yearsOfExperience,
    required File cvFile,
  });
}

class JobDetailsRepositoryImpl implements JobDetailsRepository {
  final ApiService _apiService;

  JobDetailsRepositoryImpl(this._apiService);

  @override
  Future<ApiResult<JobDetailsResponse>> getJobDetails(int jobId) async {
    return await _apiService.safeGet<JobDetailsResponse>(
      ApiEndpoints.getJobDetails(jobId),
      fromJson: (data) => JobDetailsResponse.fromJson(data),
    );
  }

  @override
  Future<ApiResult<CompanyJobDetailsResponse>> getCompanyJobDetails({
    required String companyType,
    int? companyId,
  }) async {
    final queryParams = <String, dynamic>{
      'company_type': companyType,
    };
    
    if (companyType != 'amtalek' && companyId != null) {
      queryParams['company_id'] = companyId;
    }

    developer.log('[JobDetailsRepo] getCompanyJobDetails: $queryParams');

    return await _apiService.safeGet<CompanyJobDetailsResponse>(
      ApiEndpoints.getCompanyJobDetails,
      queryParameters: queryParams,
      fromJson: (data) {
        developer.log('[JobDetailsRepo] CompanyJobDetails response: $data');
        return CompanyJobDetailsResponse.fromJson(data);
      },
    );
  }

  @override
  Future<ApiResult<CompanyJobListResponse>> getCompanyJobList({
    required String companyType,
    int? companyId,
    int page = 1,
  }) async {
    final queryParams = <String, dynamic>{
      'company_type': companyType,
      'page': page,
    };
    
    if (companyType != 'amtalek' && companyId != null) {
      queryParams['company_id'] = companyId;
    }

    developer.log('[JobDetailsRepo] getCompanyJobList: $queryParams');

    return await _apiService.safeGet<CompanyJobListResponse>(
      ApiEndpoints.getCompanyJobList,
      queryParameters: queryParams,
      fromJson: (data) {
        developer.log('[JobDetailsRepo] CompanyJobList response: $data');
        return CompanyJobListResponse.fromJson(data);
      },
    );
  }

  @override
  Future<ApiResult<JobApplyResponse>> applyForJob({
    required int jobId,
    required String name,
    required String phone,
    required String email,
    required int yearsOfExperience,
    required File cvFile,
  }) async {
    developer.log('[JobDetailsRepo] applyForJob: jobId=$jobId, name=$name, phone=$phone, email=$email, experience=$yearsOfExperience');

    return await _apiService.safePostMultipart<JobApplyResponse>(
      ApiEndpoints.applyJob,
      data: {
        'job_id': jobId,
        'name': name,
        'phone': phone,
        'email': email,
        'years_of_experience': yearsOfExperience,
      },
      files: {
        'cv': cvFile,
      },
      fromJson: (data) {
        developer.log('[JobDetailsRepo] applyForJob response: $data');
        return JobApplyResponse.fromJson(data);
      },
    );
  }
}

/// Response model for job application
class JobApplyResponse {
  final bool success;
  final String message;

  JobApplyResponse({required this.success, required this.message});

  factory JobApplyResponse.fromJson(Map<String, dynamic> json) {
    // Check for success: status can be bool, int (1/0), or string ('success')
    final status = json['status'];
    final isSuccess = status == true || 
                      status == 1 || 
                      status == '1' ||
                      status == 'success' ||
                      json['success'] == true;
    
    return JobApplyResponse(
      success: isSuccess,
      message: json['message'] as String? ?? json['msg'] as String? ?? '',
    );
  }
}
