import 'dart:io';
import '../../../../core/network/api_service.dart';
import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/api_helper.dart';
import '../models/login_request_model.dart';
import '../models/login_response_model.dart';
import '../models/refresh_token_request_model.dart';
import '../models/register_request_model.dart';
import '../models/register_response_model.dart';
import '../models/otp_request_model.dart';
import '../models/otp_response_model.dart';

abstract class AuthRepository {
  Future<ApiResult<LoginResponseModel>> login({
    required LoginRequestModel request,
  });

  Future<ApiResult<RegisterResponseModel>> register({
    required RegisterRequestModel request,
  });

  Future<ApiResult<OtpResponseModel>> checkOtp({
    required OtpRequestModel request,
  });

  Future<ApiResult<LoginResponseModel>> refreshToken({
    required RefreshTokenRequestModel request,
  });

  Future<ApiResult<void>> logout();
}

class AuthRepositoryImpl implements AuthRepository {
  final ApiService _apiService;

  AuthRepositoryImpl(this._apiService);

  @override
  Future<ApiResult<LoginResponseModel>> login({
    required LoginRequestModel request,
  }) async {
    return await _apiService.safePost<LoginResponseModel>(
      ApiEndpoints.login,
      data: request.toJson(),
      fromJson: (data) => LoginResponseModel.fromJson(data),
    );
  }

  @override
  Future<ApiResult<RegisterResponseModel>> register({
    required RegisterRequestModel request,
  }) async {
    // Validate that image files exist before uploading
    final Map<String, File> validFiles = {};
    
    if (request.logo != null && await request.logo!.exists()) {
      validFiles['logo'] = request.logo!;
    }
    
    if (request.profileImage != null && await request.profileImage!.exists()) {
      validFiles['profile_image'] = request.profileImage!;
    }
    
    // If there are valid images, use multipart, otherwise use regular POST
    if (validFiles.isNotEmpty) {
      return await _apiService.safePostMultipart<RegisterResponseModel>(
        ApiEndpoints.register,
        data: request.toFormData(),
        files: validFiles,
        fromJson: (data) => RegisterResponseModel.fromJson(data),
      );
    } else {
      return await _apiService.safePost<RegisterResponseModel>(
        ApiEndpoints.register,
        data: request.toJson(),
        fromJson: (data) => RegisterResponseModel.fromJson(data),
      );
    }
  }

  @override
  Future<ApiResult<OtpResponseModel>> checkOtp({
    required OtpRequestModel request,
  }) async {
    return await _apiService.safePost<OtpResponseModel>(
      ApiEndpoints.checkOtp,
      data: request.toJson(),
      fromJson: (data) => OtpResponseModel.fromJson(data),
    );
  }

  @override
  Future<ApiResult<LoginResponseModel>> refreshToken({
    required RefreshTokenRequestModel request,
  }) async {
    return await _apiService.safePost<LoginResponseModel>(
      ApiEndpoints.refreshToken,
      data: request.toJson(),
      fromJson: (data) => LoginResponseModel.fromJson(data),
    );
  }

  @override
  Future<ApiResult<void>> logout() async {
    return await _apiService.safePost<void>(
      ApiEndpoints.logout,
      fromJson: (_) {},
    );
  }
}
