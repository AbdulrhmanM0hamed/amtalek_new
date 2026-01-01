import '../../../../core/network/api_helper.dart';
import '../../../../core/network/api_service.dart';
import '../../../../core/network/api_endpoints.dart';

abstract class ForgotPasswordRepository {
  Future<ApiResult<String>> sendVerificationEmail(String email);
  Future<ApiResult<String>> verifyOtp(String email, String otp);
  Future<ApiResult<String>> resetPassword({
    required String email,
    required String password,
    required String passwordConfirmation,
  });
}

class ForgotPasswordRepositoryImpl implements ForgotPasswordRepository {
  final ApiService _apiService;

  ForgotPasswordRepositoryImpl(this._apiService);

  @override
  Future<ApiResult<String>> sendVerificationEmail(String email) async {
    return await _apiService.safePost<String>(
      ApiEndpoints.resendVerification,
      data: {'email': email, 'type': 'forget_password'},
      fromJson: (json) => json['message'] ?? 'تم العملية بنجاح',
    );
  }

  @override
  Future<ApiResult<String>> verifyOtp(String email, String otp) async {
    return await _apiService.safePost<String>(
      ApiEndpoints.checkOtpForgotPassword,
      data: {'email': email, 'type': 'forget_password', 'otp': otp},
      fromJson: (json) => json['message'] ?? 'تم التحقق بنجاح',
    );
  }

  @override
  Future<ApiResult<String>> resetPassword({
    required String email,
    required String password,
    required String passwordConfirmation,
  }) async {
    return await _apiService.safePost<String>(
      ApiEndpoints.resetPassword,
      data: {
        'email': email,
        'reset_token': 'default_token',
        'password': password,
        'password_confirmation': passwordConfirmation,
        'firebase_token': 'default_firebase_token',
        'device_info': 'Flutter App',
        'device_type': 'android',
      },
      fromJson: (json) => json['message'] ?? 'تم إعادة تعيين كلمة المرور بنجاح',
    );
  }
}
