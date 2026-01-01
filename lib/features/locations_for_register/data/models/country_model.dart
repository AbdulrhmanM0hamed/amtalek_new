class CountryModel {
  final int id;
  final String image;
  final String title;
  final String titleEn;
  final String titleAr;
  final String slug;
  final String status;
  final String createdDate;
  final String createdTime;

  CountryModel({
    required this.id,
    required this.image,
    required this.title,
    required this.titleEn,
    required this.titleAr,
    required this.slug,
    required this.status,
    required this.createdDate,
    required this.createdTime,
  });

  factory CountryModel.fromJson(Map<String, dynamic> json) {
    return CountryModel(
      id: json['id'] ?? 0,
      image: json['image'] ?? '',
      title: json['title'] ?? '',
      titleEn: json['title_en'] ?? '',
      titleAr: json['title_ar'] ?? '',
      slug: json['slug'] ?? '',
      status: json['status'] ?? '1',
      createdDate: json['created_date'] ?? '',
      createdTime: json['created_time'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'image': image,
      'title': title,
      'title_en': titleEn,
      'title_ar': titleAr,
      'slug': slug,
      'status': status,
      'created_date': createdDate,
      'created_time': createdTime,
    };
  }
}

class CountriesResponseModel {
  final int status;
  final String message;
  final List<CountryModel> data;

  CountriesResponseModel({
    required this.status,
    required this.message,
    required this.data,
  });

  factory CountriesResponseModel.fromJson(Map<String, dynamic> json) {
    return CountriesResponseModel(
      status: json['status'] ?? 0,
      message: json['message'] ?? '',
      data: (json['data'] as List<dynamic>?)
              ?.map((item) => CountryModel.fromJson(item as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }
}
