class LoginResponseModel {
  final int status;
  final String message;
  final LoginDataWrapper data;

  const LoginResponseModel({
    required this.status,
    required this.message,
    required this.data,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    return LoginResponseModel(
      status: json['status'] as int? ?? 0,
      message: json['message'] as String? ?? '',
      data: LoginDataWrapper.fromJson(json['data'] as Map<String, dynamic>? ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'data': data.toJson(),
    };
  }
}

class LoginDataWrapper {
  final LoginData data;
  final String message;
  final int status;

  const LoginDataWrapper({
    required this.data,
    required this.message,
    required this.status,
  });

  factory LoginDataWrapper.fromJson(Map<String, dynamic> json) {
    return LoginDataWrapper(
      data: LoginData.fromJson(json['data'] as Map<String, dynamic>? ?? {}),
      message: json['message'] as String? ?? '',
      status: json['status'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'data': data.toJson(),
      'message': message,
      'status': status,
    };
  }
}

class LoginData {
  final TokensModel tokens;
  final UserModel user;

  const LoginData({
    required this.tokens,
    required this.user,
  });

  factory LoginData.fromJson(Map<String, dynamic> json) {
    return LoginData(
      tokens: TokensModel.fromJson(json['tokens'] as Map<String, dynamic>? ?? {}),
      user: UserModel.fromJson(json['user'] as Map<String, dynamic>? ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'tokens': tokens.toJson(),
      'user': user.toJson(),
    };
  }
}

class TokensModel {
  final String accessToken;
  final String refreshToken;
  final String accessTokenExpiresAt;
  final String refreshTokenExpiresAt;
  final String tokenType;

  const TokensModel({
    required this.accessToken,
    required this.refreshToken,
    required this.accessTokenExpiresAt,
    required this.refreshTokenExpiresAt,
    required this.tokenType,
  });

  factory TokensModel.fromJson(Map<String, dynamic> json) {
    return TokensModel(
      accessToken: json['access_token'] as String? ?? '',
      refreshToken: json['refresh_token'] as String? ?? '',
      accessTokenExpiresAt: json['access_token_expires_at'] as String? ?? '',
      refreshTokenExpiresAt: json['refresh_token_expires_at'] as String? ?? '',
      tokenType: json['token_type'] as String? ?? 'Bearer',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'access_token': accessToken,
      'refresh_token': refreshToken,
      'access_token_expires_at': accessTokenExpiresAt,
      'refresh_token_expires_at': refreshTokenExpiresAt,
      'token_type': tokenType,
    };
  }
}

class UserModel {
  final int id;
  final String name;
  final String email;
  final String? birthday;
  final String? gender;
  final String? phone;
  final String? profileImage;
  final String? status;
  final String? bio;
  final String? hasPackage;
  final String? type;

  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.birthday,
    this.gender,
    this.phone,
    this.profileImage,
    this.status,
    this.bio,
    this.hasPackage,
    this.type,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as int? ?? 0,
      name: json['name'] as String? ?? '',
      email: json['email'] as String? ?? '',
      birthday: json['birthday'] as String?,
      gender: json['gender'] as String?,
      phone: json['phone'] as String?,
      profileImage: json['profile_image'] as String?,
      status: json['status'] as String?,
      bio: json['bio'] as String?,
      hasPackage: json['has_package'] as String?,
      type: json['type'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'birthday': birthday,
      'gender': gender,
      'phone': phone,
      'profile_image': profileImage,
      'status': status,
      'bio': bio,
      'has_package': hasPackage,
      'type': type,
    };
  }
}
