class ProfileResponseModel {
  final int id;
  final String profileImage;
  final String name;
  final String firstName;
  final String lastName;
  final String phone;
  final String email;
  final String status;
  final String birthday;
  final int age;
  final String gender;
  final CountryModel? country;
  final CityModel? city;
  final String? region;
  final String? subregion;
  final String bio;
  final String hasPackage;
  final String type; // user, developer, broker
  final String createdFrom;
  final String createdDate;
  final String createdTime;

  ProfileResponseModel({
    required this.id,
    required this.profileImage,
    required this.name,
    required this.firstName,
    required this.lastName,
    required this.phone,
    required this.email,
    required this.status,
    required this.birthday,
    required this.age,
    required this.gender,
    this.country,
    this.city,
    this.region,
    this.subregion,
    required this.bio,
    required this.hasPackage,
    required this.type,
    required this.createdFrom,
    required this.createdDate,
    required this.createdTime,
  });

  factory ProfileResponseModel.fromJson(Map<String, dynamic> json) {
    return ProfileResponseModel(
      id: json['id'] as int? ?? 0,
      profileImage: json['profile_image'] as String? ?? '',
      name: json['name'] as String? ?? '',
      firstName: json['first_name'] as String? ?? '',
      lastName: json['last_name'] as String? ?? '',
      phone: json['phone'] as String? ?? '',
      email: json['email'] as String? ?? '',
      status: json['status'] as String? ?? '',
      birthday: json['birthday'] as String? ?? '',
      age: json['age'] as int? ?? 0,
      gender: json['gender'] as String? ?? '',
      country: json['country'] != null ? CountryModel.fromJson(json['country']) : null,
      city: json['city'] != null ? CityModel.fromJson(json['city']) : null,
      region: json['region'] as String?,
      subregion: json['subregion'] as String?,
      bio: json['bio'] as String? ?? '',
      hasPackage: json['has_package'] as String? ?? 'no',
      type: json['type'] as String? ?? 'user',
      createdFrom: json['created_from'] as String? ?? '',
      createdDate: json['created_date'] as String? ?? '',
      createdTime: json['created_time'] as String? ?? '',
    );
  }
}

class CountryModel {
  final int id;
  final String? image;
  final String titleEn;
  final String titleAr;
  final String title;

  CountryModel({
    required this.id,
    this.image,
    required this.titleEn,
    required this.titleAr,
    required this.title,
  });

  factory CountryModel.fromJson(Map<String, dynamic> json) {
    return CountryModel(
      id: json['id'] as int? ?? 0,
      image: json['image'] as String?,
      titleEn: json['title_en'] as String? ?? '',
      titleAr: json['title_ar'] as String? ?? '',
      title: json['title'] as String? ?? '',
    );
  }
}

class CityModel {
  final int id;
  final String? webImage;
  final String? mobileImage;
  final String titleEn;
  final String titleAr;
  final String title;

  CityModel({
    required this.id,
    this.webImage,
    this.mobileImage,
    required this.titleEn,
    required this.titleAr,
    required this.title,
  });

  factory CityModel.fromJson(Map<String, dynamic> json) {
    return CityModel(
      id: json['id'] as int? ?? 0,
      webImage: json['web_image'] as String?,
      mobileImage: json['mobile_image'] as String?,
      titleEn: json['title_en'] as String? ?? '',
      titleAr: json['title_ar'] as String? ?? '',
      title: json['title'] as String? ?? '',
    );
  }
}
