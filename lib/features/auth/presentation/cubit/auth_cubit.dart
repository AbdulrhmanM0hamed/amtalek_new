import 'package:amtalek_new/features/auth/presentation/cubit/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/network/app_state_service.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/services/service_locator.dart';
import '../../../chat/presentation/cubit/chat_cubit.dart';
import '../../data/repo/auth_repository.dart';


class AuthCubit extends Cubit<AuthState> {
  final AuthRepository _authRepository;
  final AppStateService _appStateService;

  AuthCubit(this._authRepository, this._appStateService) : super(const AuthInitial());

  Future<void> logout() async {
    emit(const AuthLoading());
    try {
      //print('[AuthCubit] 🚪 Starting logout process...');
      //print('[AuthCubit] - Current token: ${_appStateService.getAccessToken() != null ? 'EXISTS' : 'NULL'}');
      //print('[AuthCubit] - Is logged in: ${_appStateService.isLoggedIn()}');
      
      final result = await _authRepository.logout();
      
      if (result.isSuccess) {
        //print('[AuthCubit] 📡 Logout API call successful');
        
        // Clear all auth data
        await _appStateService.handleLogout();
        
        // Clear chat cache
        _clearChatCache();
        
        // Clear API response cache to prevent data leakage between users
        await _clearApiCache();
        
        // Verify tokens were cleared
        // final tokenAfterLogout = _appStateService.getAccessToken();
    //    final isLoggedInAfter = _appStateService.isLoggedIn();
        //print('[AuthCubit] ✅ Logout completed:');
        //print('[AuthCubit] - Token after logout: ${tokenAfterLogout != null ? 'STILL EXISTS (ERROR!)' : 'CLEARED'}');
        //print('[AuthCubit] - Is logged in: $isLoggedInAfter');
        
        emit(const AuthLoggedOut());
      } else if (result.error != null) {
        //print('[AuthCubit] ❌ Logout failed: ${result.error!.message}');
        emit(AuthError(result.error!.message));
      } else {
        //print('[AuthCubit] ❌ Unknown logout error');
        emit(const AuthError('Unknown error occurred'));
      }
    } catch (e) {
      //print('[AuthCubit] ❌ Exception during logout: $e');
      emit(AuthError(e.toString()));
    }
  }

  /// Clear chat-related caches on logout
  void _clearChatCache() {
    try {
      getIt<ChatContactsCubit>().clearCache();
      getIt<UnreadCountCubit>().clearCache();
    } catch (_) {
      // Ignore if cubits not registered
    }
  }

  /// Clear API response cache on logout to prevent data leakage between users
  Future<void> _clearApiCache() async {
    try {
      await DioClient.instance.clearCache();
    } catch (_) {
      // Ignore if cache clearing fails
    }
  }
}
