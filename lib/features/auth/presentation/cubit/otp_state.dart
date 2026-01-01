import 'package:equatable/equatable.dart';
import '../../data/models/otp_response_model.dart';

abstract class OtpState extends Equatable {
  const OtpState();
  
  @override
  List<Object?> get props => [];
}

class OtpInitial extends OtpState {}

class OtpLoading extends OtpState {}

class OtpSuccess extends OtpState {
  final OtpResponseModel response;
  
  const OtpSuccess(this.response);
  
  @override
  List<Object?> get props => [response];
}

class OtpError extends OtpState {
  final String message;
  
  const OtpError(this.message);
  
  @override
  List<Object?> get props => [message];
}
