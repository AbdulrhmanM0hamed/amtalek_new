import 'device_info_model.dart';

class LoginRequestModel {
  final String email;
  final String password;
  final DeviceInfoModel deviceInfo;
  final String firebaseToken;
  final String deviceType;

  LoginRequestModel({
    required this.email,
    required this.password,
    required this.deviceInfo,
    required this.firebaseToken,
    required this.deviceType,
  });

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'password': password,
      'device_info': deviceInfo.toJson(),
      'firebase_token': firebaseToken,
      'device_type': deviceType,
    };
  }

  factory LoginRequestModel.fromJson(Map<String, dynamic> json) {
    return LoginRequestModel(
      email: json['email'] ?? '',
      password: json['password'] ?? '',
      deviceInfo: DeviceInfoModel.fromJson(json['device_info'] ?? {}),
      firebaseToken: json['firebase_token'] ?? '',
      deviceType: json['device_type'] ?? 'android',
    );
  }
}
