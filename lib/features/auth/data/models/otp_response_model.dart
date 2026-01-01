class OtpResponseModel {
  final int status;
  final String message;
  final OtpData? data;

  OtpResponseModel({
    required this.status,
    required this.message,
    this.data,
  });

  factory OtpResponseModel.fromJson(Map<String, dynamic> json) {
    // Handle message that could be String or Map (validation errors)
    String messageStr = '';
    final messageValue = json['message'];
    if (messageValue is String) {
      messageStr = messageValue;
    } else if (messageValue is Map<String, dynamic>) {
      // Extract first error message from validation errors map
      final errors = <String>[];
      messageValue.forEach((key, value) {
        if (value is List && value.isNotEmpty) {
          errors.add(value.first.toString());
        } else if (value is String) {
          errors.add(value);
        }
      });
      messageStr = errors.isNotEmpty ? errors.first : 'حدث خطأ';
    } else if (messageValue != null) {
      messageStr = messageValue.toString();
    }
    
    return OtpResponseModel(
      status: json['status'] ?? 0,
      message: messageStr.isNotEmpty ? messageStr : 'تم التحقق بنجاح',
      data: json['data'] != null && json['data'] is Map
          ? OtpData.fromJson(json['data'])
          : null,
    );
  }
}

class OtpData {
  final Tokens tokens;
  final UserData user;

  OtpData({
    required this.tokens,
    required this.user,
  });

  factory OtpData.fromJson(Map<String, dynamic> json) {
    return OtpData(
      tokens: Tokens.fromJson(json['tokens']),
      user: UserData.fromJson(json['user']),
    );
  }
}

class Tokens {
  final String accessToken;
  final String refreshToken;
  final String accessTokenExpiresAt;
  final String refreshTokenExpiresAt;
  final String tokenType;

  Tokens({
    required this.accessToken,
    required this.refreshToken,
    required this.accessTokenExpiresAt,
    required this.refreshTokenExpiresAt,
    required this.tokenType,
  });

  factory Tokens.fromJson(Map<String, dynamic> json) {
    return Tokens(
      accessToken: json['access_token'] ?? '',
      refreshToken: json['refresh_token'] ?? '',
      accessTokenExpiresAt: json['access_token_expires_at'] ?? '',
      refreshTokenExpiresAt: json['refresh_token_expires_at'] ?? '',
      tokenType: json['token_type'] ?? 'Bearer',
    );
  }
}

class UserData {
  final int id;
  final String name;
  final String email;
  final String? birthday;
  final String? gender;
  final String phone;
  final String? profileImage;
  final Country? country;
  final City? city;
  final String status;
  final String? bio;
  final String hasPackage;
  final String type;
  final String? companySource;
  final String createdDate;
  final String createdTime;

  UserData({
    required this.id,
    required this.name,
    required this.email,
    this.birthday,
    this.gender,
    required this.phone,
    this.profileImage,
    this.country,
    this.city,
    required this.status,
    this.bio,
    required this.hasPackage,
    required this.type,
    this.companySource,
    required this.createdDate,
    required this.createdTime,
  });

  factory UserData.fromJson(Map<String, dynamic> json) {
    // Helper function to safely extract String from value that could be String or Map
    String? safeString(dynamic value) {
      if (value == null) return null;
      if (value is String) return value;
      if (value is Map) {
        // Try to extract title or name from Map
        return value['title'] ?? value['name'] ?? value.toString();
      }
      return value.toString();
    }

    return UserData(
      id: json['id'] ?? 0,
      name: safeString(json['name']) ?? '',
      email: safeString(json['email']) ?? '',
      birthday: safeString(json['birthday']),
      gender: safeString(json['gender']),
      phone: safeString(json['phone']) ?? '',
      profileImage: safeString(json['profile_image']),
      country: json['country'] != null && json['country'] is Map
          ? Country.fromJson(json['country'])
          : null,
      city: json['city'] != null && json['city'] is Map
          ? City.fromJson(json['city'])
          : null,
      status: safeString(json['status']) ?? '',
      bio: safeString(json['bio']),
      hasPackage: safeString(json['has_package']) ?? 'no',
      type: safeString(json['type']) ?? '',
      companySource: safeString(json['company_source']),
      createdDate: safeString(json['created_date']) ?? '',
      createdTime: safeString(json['created_time']) ?? '',
    );
  }
}

class Country {
  final int id;
  final String? image;
  final String titleEn;
  final String titleAr;
  final String title;

  Country({
    required this.id,
    this.image,
    required this.titleEn,
    required this.titleAr,
    required this.title,
  });

  factory Country.fromJson(Map<String, dynamic> json) {
    return Country(
      id: json['id'] ?? 0,
      image: json['image'],
      titleEn: json['title_en'] ?? '',
      titleAr: json['title_ar'] ?? '',
      title: json['title'] ?? '',
    );
  }
}

class City {
  final int id;
  final String? webImage;
  final String? mobileImage;
  final String titleEn;
  final String titleAr;
  final String title;

  City({
    required this.id,
    this.webImage,
    this.mobileImage,
    required this.titleEn,
    required this.titleAr,
    required this.title,
  });

  factory City.fromJson(Map<String, dynamic> json) {
    return City(
      id: json['id'] ?? 0,
      webImage: json['web_image'],
      mobileImage: json['mobile_image'],
      titleEn: json['title_en'] ?? '',
      titleAr: json['title_ar'] ?? '',
      title: json['title'] ?? '',
    );
  }
}
