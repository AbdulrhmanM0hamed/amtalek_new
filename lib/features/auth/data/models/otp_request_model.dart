class OtpRequestModel {
  final String email;
  final String type; // 'verify_code' or 'forget_password'
  final String otp;

  OtpRequestModel({
    required this.email,
    required this.type,
    required this.otp,
  });

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'type': type,
      'otp': otp,
    };
  }
}
