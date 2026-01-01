part of 'register_cubit.dart';

abstract class RegisterState {
  const RegisterState();
}

class RegisterInitial extends RegisterState {}

class RegisterLoading extends RegisterState {}

class RegisterSuccess extends RegisterState {
  final RegisterResponseModel response;

  const RegisterSuccess(this.response);
}

class RegisterError extends RegisterState {
  final String message;

  const RegisterError(this.message);
}
