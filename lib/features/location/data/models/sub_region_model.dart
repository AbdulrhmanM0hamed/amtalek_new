class SubRegionModel {
  final int id;
  final String titleEn;
  final String titleAr;
  final String title;
  final String slug;

  const SubRegionModel({
    required this.id,
    required this.titleEn,
    required this.titleAr,
    required this.title,
    required this.slug,
  });

  factory SubRegionModel.fromJson(Map<String, dynamic> json) {
    return SubRegionModel(
      id: json['id'] as int? ?? 0,
      titleEn: json['title_en'] as String? ?? '',
      titleAr: json['title_ar'] as String? ?? '',
      title: json['title'] as String? ?? '',
      slug: json['slug'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title_en': titleEn,
      'title_ar': titleAr,
      'title': title,
      'slug': slug,
    };
  }

  String getLocalizedName(String locale) => locale == 'ar' ? titleAr : titleEn;
}
