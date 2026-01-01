class CountryModel {
  final int id;
  final String image;
  final String titleEn;
  final String titleAr;
  final String title;
  final String status;
  final String createdDate;
  final String createdTime;

  const CountryModel({
    required this.id,
    required this.image,
    required this.titleEn,
    required this.titleAr,
    required this.title,
    required this.status,
    required this.createdDate,
    required this.createdTime,
  });

  factory CountryModel.fromJson(Map<String, dynamic> json) {
    return CountryModel(
      id: json['id'] as int? ?? 0,
      image: json['image'] as String? ?? '',
      titleEn: json['title_en'] as String? ?? '',
      titleAr: json['title_ar'] as String? ?? '',
      title: json['title'] as String? ?? '',
      status: json['status'] as String? ?? '0',
      createdDate: json['created_date'] as String? ?? '',
      createdTime: json['created_time'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'image': image,
      'title_en': titleEn,
      'title_ar': titleAr,
      'title': title,
      'status': status,
      'created_date': createdDate,
      'created_time': createdTime,
    };
  }

  bool get isActive => status == '1';
}
