class RegisterResponseModel {
  final int status;
  final String message;
  final UserData? data;

  RegisterResponseModel({
    required this.status,
    required this.message,
    this.data,
  });

  factory RegisterResponseModel.fromJson(Map<String, dynamic> json) {
    return RegisterResponseModel(
      status: json['status'] ?? 0,
      message: json['message'] ?? '',
      data: json['data'] != null && json['data'] is Map 
          ? UserData.fromJson(json['data']) 
          : null,
    );
  }
}

class UserData {
  final int id;
  final String firstName;
  final String lastName;
  final String email;
  final String phone;
  final String? profileImage;
  final String type;
  final String? verificationCode;
  final bool isVerified;

  UserData({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
    this.profileImage,
    required this.type,
    this.verificationCode,
    required this.isVerified,
  });

  factory UserData.fromJson(Map<String, dynamic> json) {
    return UserData(
      id: json['id'] ?? 0,
      firstName: json['first_name'] ?? '',
      lastName: json['last_name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      profileImage: json['profile_image'],
      type: json['type'] ?? 'user',
      verificationCode: json['verification_code'],
      isVerified: json['is_verified'] == 1 || json['is_verified'] == true,
    );
  }
}
