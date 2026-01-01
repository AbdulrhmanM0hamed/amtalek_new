import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/network/app_state_service.dart';
import '../../data/models/otp_request_model.dart';
import '../../data/repo/auth_repository.dart';
import 'otp_state.dart';

class OtpCubit extends Cubit<OtpState> {
  final AuthRepository _authRepository;
  final AppStateService _appStateService;
  
  OtpCubit(this._authRepository, this._appStateService) : super(OtpInitial());
  
  Future<void> verifyOtp({
    required String email,
    required String otp,
    String type = 'verify_code',
  }) async {
    emit(OtpLoading());
    
    final request = OtpRequestModel(
      email: email,
      type: type,
      otp: otp,
    );
    
    final result = await _authRepository.checkOtp(request: request);
    
    result.when(
      success: (response) async {
        if (response.status == 1) {
          // Save tokens if available
          if (response.data != null) {
            final tokens = response.data!.tokens;
            await _appStateService.saveTokens(
              accessToken: tokens.accessToken,
              refreshToken: tokens.refreshToken,
              accessTokenExpiresAt: tokens.accessTokenExpiresAt,
              refreshTokenExpiresAt: tokens.refreshTokenExpiresAt,
              tokenType: tokens.tokenType,
            );
            
            // Save user type (user, developer, broker)
            final userType = response.data!.user.type;
            await _appStateService.saveUserType(userType);
            
            // Set logged in
            await _appStateService.setLoggedIn(true);
          }
          
          emit(OtpSuccess(response));
        } else {
          emit(OtpError(response.message));
        }
      },
      failure: (error) {
        emit(OtpError(error.message));
      },
    );
  }
  
  void reset() {
    emit(OtpInitial());
  }
}
