
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/network/app_state_service.dart';
import '../../../../core/services/service_locator.dart';
import '../../../profile/presentation/favourite_vendors/cubit/vendor_wishlist_cubit.dart';
import '../../../property_details/presentation/cubit/wishlist_cubit.dart';
import '../../../projects/presentation/cubit/project_wishlist_cubit.dart';
import '../../data/models/device_info_model.dart';
import '../../data/models/login_request_model.dart';
import '../../data/repo/auth_repository.dart';
import 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final AuthRepository _authRepository;
  final AppStateService _appStateService;

  LoginCubit(this._authRepository, this._appStateService) 
      : super(const LoginInitial());

  Future<void> login({
    required String email,
    required String password,
    String? firebaseToken,
    String deviceType = 'android',
  }) async {
    emit(const LoginLoading());

    // Create login request
    final loginRequest = LoginRequestModel(
      email: email,
      password: password,
      deviceInfo: DeviceInfoModel.defaultInfo(),
      firebaseToken: firebaseToken ?? 'default_token',
      deviceType: deviceType,
    );

    // Call login API
    final result = await _authRepository.login(request: loginRequest);

    // Handle result
    result.when(
      success: (response) async {
        // Check response status - API returns status 0 for failures
        if (response.status == 0 || response.data.status == 0) {
          // Check if email is not verified
          if (response.data.message.contains('email_not_verified') ||
              response.message.contains('email_not_verified')) {
            emit(LoginEmailNotVerified(
              email: email,
              message: response.message.isNotEmpty 
                  ? response.message 
                  : response.data.message,
            ));
            return;
          }
          
          // Other login failures (wrong credentials, etc.)
          final errorMessage = response.message.isNotEmpty 
              ? response.message 
              : (response.data.message.isNotEmpty 
                  ? response.data.message 
                  : 'فشل تسجيل الدخول. تحقق من البريد الإلكتروني وكلمة المرور');
          emit(LoginError(errorMessage));
          return;
        }
        
        // Validate tokens exist before saving
        final tokens = response.data.data.tokens;
        if (tokens.accessToken.isEmpty || tokens.refreshToken.isEmpty) {
          emit(const LoginError('فشل تسجيل الدخول. بيانات غير صحيحة'));
          return;
        }
        
        // Save tokens
        await _appStateService.saveTokens(
          accessToken: tokens.accessToken,
          refreshToken: tokens.refreshToken,
          accessTokenExpiresAt: tokens.accessTokenExpiresAt,
          refreshTokenExpiresAt: tokens.refreshTokenExpiresAt,
          tokenType: tokens.tokenType,
        );
        
        // Save user type (user, developer, broker)
        final userType = response.data.data.user.type ?? 'user';
        await _appStateService.saveUserType(userType);
        
        // Save user ID
        final userId = response.data.data.user.id;
        await _appStateService.saveUserId(userId);
        
        // Set logged in
        await _appStateService.setLoggedIn(true);
        
        // Sync guest favorites to server
        await _syncGuestFavorites();
        
        emit(LoginSuccess(response));
      },
      failure: (exception) {
        emit(LoginError(exception.message));
      },
    );
  }

  /// Sync guest favorites to server after login
  Future<void> _syncGuestFavorites() async {
    try {
    //  //debug//print('[LoginCubit] 🔄 Starting guest favorites sync...');
      
      // Sync vendor favorites
      final vendorWishlistCubit = getIt<VendorWishlistCubit>();
      if (vendorWishlistCubit.hasGuestFavoritesToSync()) {
        //debug//print('[LoginCubit] 📦 Found guest vendor favorites to sync');
        await vendorWishlistCubit.syncGuestFavoritesToServer();
        //debug//print('[LoginCubit] ✅ Guest vendor favorites sync completed');
      } else {
        //debug//print('[LoginCubit] ℹ️ No guest vendor favorites to sync');
      }
      
      // Sync property favorites
      final wishlistCubit = getIt<WishlistCubit>();
      if (wishlistCubit.hasGuestFavoritesToSync()) {
        //debug//print('[LoginCubit] 📦 Found guest property favorites to sync');
        await wishlistCubit.syncGuestFavoritesToServer();
        //debug//print('[LoginCubit] ✅ Guest property favorites sync completed');
      } else {
        //debug//print('[LoginCubit] ℹ️ No guest property favorites to sync');
      }
      
      // Sync project favorites
      final projectWishlistCubit = getIt<ProjectWishlistCubit>();
      if (projectWishlistCubit.hasGuestFavoritesToSync()) {
        //debug//print('[LoginCubit] 📦 Found guest project favorites to sync');
        await projectWishlistCubit.syncGuestFavoritesToServer();
        //debug//print('[LoginCubit] ✅ Guest project favorites sync completed');
      } else {
        //debug//print('[LoginCubit] ℹ️ No guest project favorites to sync');
      }
    } catch (e) {
      // Don't fail login if sync fails
      //debug//print('[LoginCubit] ❌ Error syncing guest favorites: $e');
      //debug//print('[LoginCubit] Stack trace: $stackTrace');
    }
  }

  void reset() {
    emit(const LoginInitial());
  }
}
