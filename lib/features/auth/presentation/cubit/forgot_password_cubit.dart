import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repo/forgot_password_repository.dart';
import 'forgot_password_state.dart';

class ForgotPasswordCubit extends Cubit<ForgotPasswordState> {
  final ForgotPasswordRepository _repository;

  ForgotPasswordCubit(this._repository) : super(const ForgotPasswordInitial());

  Future<void> sendVerificationEmail(String email) async {
    emit(const ForgotPasswordLoading());

    final result = await _repository.sendVerificationEmail(email);

    if (result.isSuccess) {
      emit(
        ForgotPasswordEmailSent(email, result.data ?? 'تم إرسال الرابط بنجاح'),
      );
    } else if (result.error != null) {
      emit(ForgotPasswordError(result.error!.message));
    } else {
      emit(const ForgotPasswordError('حدث خطأ غير متوقع'));
    }
  }

  Future<void> verifyOtp(String email, String otp) async {
    emit(const ForgotPasswordLoading());

    final result = await _repository.verifyOtp(email, otp);

    if (result.isSuccess) {
      emit(ForgotPasswordOtpVerified(email, result.data ?? 'تم التحقق بنجاح'));
    } else if (result.error != null) {
      emit(ForgotPasswordError(result.error!.message));
    } else {
      emit(const ForgotPasswordError('رمز التحقق غير صحيح'));
    }
  }

  Future<void> resetPassword({
    required String email,
    required String password,
    required String passwordConfirmation,
  }) async {
    emit(const ForgotPasswordLoading());

    final result = await _repository.resetPassword(
      email: email,
      password: password,
      passwordConfirmation: passwordConfirmation,
    );

    if (result.isSuccess) {
      emit(ForgotPasswordSuccess(result.data ?? 'تم تغيير كلمة المرور بنجاح'));
    } else if (result.error != null) {
      emit(ForgotPasswordError(result.error!.message));
    } else {
      emit(const ForgotPasswordError('فشل إعادة تعيين كلمة المرور'));
    }
  }

  void reset() {
    emit(const ForgotPasswordInitial());
  }
}
