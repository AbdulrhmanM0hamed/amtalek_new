import 'country_model.dart';

class CityModel {
  final int id;
  final String webImage;
  final String mobileImage;
  final String title;
  final String titleEn;
  final String titleAr;
  final String slug;
  final CountryModel? country;
  final int countProperties;
  final int countProjects;
  final int propertiesForRentCount;
  final int propertiesForSaleCount;
  final int propertiesForBothCount;
  final String createdDate;
  final String createdTime;

  const CityModel({
    required this.id,
    required this.webImage,
    required this.mobileImage,
    required this.title,
    required this.titleEn,
    required this.titleAr,
    required this.slug,
    this.country,
    required this.countProperties,
    required this.countProjects,
    required this.propertiesForRentCount,
    required this.propertiesForSaleCount,
    required this.propertiesForBothCount,
    required this.createdDate,
    required this.createdTime,
  });

  factory CityModel.fromJson(Map<String, dynamic> json) {
    return CityModel(
      id: json['id'] as int? ?? 0,
      webImage: json['web_image'] as String? ?? '',
      mobileImage: json['mobile_image'] as String? ?? '',
      title: json['title'] as String? ?? '',
      titleEn: json['title_en'] as String? ?? '',
      titleAr: json['title_ar'] as String? ?? '',
      slug: json['slug'] as String? ?? '',
      country: json['country'] != null
          ? CountryModel.fromJson(json['country'] as Map<String, dynamic>)
          : null,
      countProperties: json['count_properties'] as int? ?? 0,
      countProjects: json['count_projects'] as int? ?? 0,
      propertiesForRentCount: json['properties_for_rent_count'] as int? ?? 0,
      propertiesForSaleCount: json['properties_for_sale_count'] as int? ?? 0,
      propertiesForBothCount: json['properties_for_both_count'] as int? ?? 0,
      createdDate: json['created_date'] as String? ?? '',
      createdTime: json['created_time'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'web_image': webImage,
      'mobile_image': mobileImage,
      'title': title,
      'title_en': titleEn,
      'title_ar': titleAr,
      'slug': slug,
      'country': country?.toJson(),
      'count_properties': countProperties,
      'count_projects': countProjects,
      'properties_for_rent_count': propertiesForRentCount,
      'properties_for_sale_count': propertiesForSaleCount,
      'properties_for_both_count': propertiesForBothCount,
      'created_date': createdDate,
      'created_time': createdTime,
    };
  }

  String get displayImage => mobileImage.isNotEmpty ? mobileImage : webImage;
}
