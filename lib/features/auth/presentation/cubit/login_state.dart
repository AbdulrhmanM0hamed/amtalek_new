import 'package:equatable/equatable.dart';
import '../../data/models/login_response_model.dart';

abstract class LoginState extends Equatable {
  const LoginState();

  @override
  List<Object?> get props => [];
}

class LoginInitial extends LoginState {
  const LoginInitial();
}

class LoginLoading extends LoginState {
  const LoginLoading();
}

class LoginSuccess extends LoginState {
  final LoginResponseModel response;

  const LoginSuccess(this.response);

  @override
  List<Object?> get props => [response];
}

class LoginEmailNotVerified extends LoginState {
  final String email;
  final String message;

  const LoginEmailNotVerified({
    required this.email,
    required this.message,
  });

  @override
  List<Object?> get props => [email, message];
}

class LoginError extends LoginState {
  final String message;

  const LoginError(this.message);

  @override
  List<Object?> get props => [message];
}
