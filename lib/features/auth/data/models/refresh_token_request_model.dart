class RefreshTokenRequestModel {
  final String refreshToken;
  final String firebaseToken;
  final String deviceType;

  RefreshTokenRequestModel({
    required this.refreshToken,
    required this.firebaseToken,
    required this.deviceType,
  });

  Map<String, dynamic> toJson() {
    return {
      'refresh_token': refreshToken,
      'firebase_token': firebaseToken,
      'device_type': deviceType,
    };
  }
}
