import 'country_model.dart';

class CityModel {
  final int id;
  final String webImage;
  final String mobileImage;
  final String title;
  final String titleEn;
  final String titleAr;
  final String slug;
  final CountryModel country;
  final int countProperties;
  final int countProjects;
  final int propertiesForRentCount;
  final int propertiesForSaleCount;
  final int propertiesForBothCount;
  final String createdDate;
  final String createdTime;

  CityModel({
    required this.id,
    required this.webImage,
    required this.mobileImage,
    required this.title,
    required this.titleEn,
    required this.titleAr,
    required this.slug,
    required this.country,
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
      id: json['id'] ?? 0,
      webImage: json['web_image'] ?? '',
      mobileImage: json['mobile_image'] ?? '',
      title: json['title'] ?? '',
      titleEn: json['title_en'] ?? '',
      titleAr: json['title_ar'] ?? '',
      slug: json['slug'] ?? '',
      country: CountryModel.fromJson(json['country'] ?? {}),
      countProperties: json['count_properties'] ?? 0,
      countProjects: json['count_projects'] ?? 0,
      propertiesForRentCount: json['properties_for_rent_count'] ?? 0,
      propertiesForSaleCount: json['properties_for_sale_count'] ?? 0,
      propertiesForBothCount: json['properties_for_both_count'] ?? 0,
      createdDate: json['created_date'] ?? '',
      createdTime: json['created_time'] ?? '',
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
      'country': country.toJson(),
      'count_properties': countProperties,
      'count_projects': countProjects,
      'properties_for_rent_count': propertiesForRentCount,
      'properties_for_sale_count': propertiesForSaleCount,
      'properties_for_both_count': propertiesForBothCount,
      'created_date': createdDate,
      'created_time': createdTime,
    };
  }
}

class CitiesMetaModel {
  final int currentPage;
  final int lastPage;
  final int total;
  final int perPage;

  CitiesMetaModel({
    required this.currentPage,
    required this.lastPage,
    required this.total,
    required this.perPage,
  });

  factory CitiesMetaModel.fromJson(Map<String, dynamic> json) {
    return CitiesMetaModel(
      currentPage: json['current_page'] ?? 1,
      lastPage: json['last_page'] ?? 1,
      total: json['total'] ?? 0,
      perPage: json['per_page'] ?? 10,
    );
  }
}

class CitiesDataModel {
  final List<CityModel> data;
  final CitiesMetaModel meta;

  CitiesDataModel({
    required this.data,
    required this.meta,
  });

  factory CitiesDataModel.fromJson(Map<String, dynamic> json) {
    return CitiesDataModel(
      data: (json['data'] as List<dynamic>?)
              ?.map((item) => CityModel.fromJson(item as Map<String, dynamic>))
              .toList() ??
          [],
      meta: CitiesMetaModel.fromJson(json['meta'] ?? {}),
    );
  }
}

class CitiesResponseModel {
  final int status;
  final String message;
  final CitiesDataModel data;

  CitiesResponseModel({
    required this.status,
    required this.message,
    required this.data,
  });

  factory CitiesResponseModel.fromJson(Map<String, dynamic> json) {
    return CitiesResponseModel(
      status: json['status'] ?? 0,
      message: json['message'] ?? '',
      data: CitiesDataModel.fromJson(json['data'] ?? {}),
    );
  }
}
