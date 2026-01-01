import 'package:equatable/equatable.dart';

abstract class ForgotPasswordState extends Equatable {
  const ForgotPasswordState();

  @override
  List<Object?> get props => [];
}

class ForgotPasswordInitial extends ForgotPasswordState {
  const ForgotPasswordInitial();
}

class ForgotPasswordLoading extends ForgotPasswordState {
  const ForgotPasswordLoading();
}

class ForgotPasswordEmailSent extends ForgotPasswordState {
  final String email;
  final String message;

  const ForgotPasswordEmailSent(this.email, this.message);

  @override
  List<Object?> get props => [email, message];
}

class ForgotPasswordOtpVerified extends ForgotPasswordState {
  final String email;
  final String message;

  const ForgotPasswordOtpVerified(this.email, this.message);

  @override
  List<Object?> get props => [email, message];
}

class ForgotPasswordSuccess extends ForgotPasswordState {
  final String message;
  const ForgotPasswordSuccess(this.message);

  @override
  List<Object?> get props => [message];
}

class ForgotPasswordError extends ForgotPasswordState {
  final String message;

  const ForgotPasswordError(this.message);

  @override
  List<Object?> get props => [message];
}
