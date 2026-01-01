/// Model for Job Work Places filter
class JobWorkPlaceFilter {
  final int id;
  final String title;
  final String titleEn;
  final String titleAr;
  final String slug;
  final int jobsCount;

  JobWorkPlaceFilter({
    required this.id,
    required this.title,
    required this.titleEn,
    required this.titleAr,
    required this.slug,
    required this.jobsCount,
  });

  factory JobWorkPlaceFilter.fromJson(Map<String, dynamic> json) {
    return JobWorkPlaceFilter(
      id: json['id'] as int? ?? 0,
      title: json['title'] as String? ?? '',
      titleEn: json['title_en'] as String? ?? json['title'] as String? ?? '',
      titleAr: json['title_ar'] as String? ?? json['title'] as String? ?? '',
      slug: json['slug'] as String? ?? '',
      jobsCount: json['jobs_count'] as int? ?? 0,
    );
  }

  String getLocalizedTitle(String languageCode) {
    if (languageCode == 'ar' && titleAr.isNotEmpty) return titleAr;
    if (languageCode == 'en' && titleEn.isNotEmpty) return titleEn;
    return title.isNotEmpty ? title : (titleEn.isNotEmpty ? titleEn : titleAr);
  }
}

/// Model for Job Categories filter
class JobCategoryFilter {
  final int id;
  final String title;
  final String titleEn;
  final String titleAr;
  final String slug;

  JobCategoryFilter({
    required this.id,
    required this.title,
    required this.titleEn,
    required this.titleAr,
    required this.slug,
  });

  factory JobCategoryFilter.fromJson(Map<String, dynamic> json) {
    return JobCategoryFilter(
      id: json['id'] as int? ?? 0,
      title: json['title'] as String? ?? '',
      titleEn: json['title_en'] as String? ?? json['title'] as String? ?? '',
      titleAr: json['title_ar'] as String? ?? json['title'] as String? ?? '',
      slug: json['slug'] as String? ?? '',
    );
  }

  String getLocalizedTitle(String languageCode) {
    if (languageCode == 'ar' && titleAr.isNotEmpty) return titleAr;
    if (languageCode == 'en' && titleEn.isNotEmpty) return titleEn;
    return title.isNotEmpty ? title : (titleEn.isNotEmpty ? titleEn : titleAr);
  }
}

/// Model for Job Types filter
class JobTypeFilter {
  final int id;
  final String title;
  final String titleEn;
  final String titleAr;
  final String slug;
  final int jobsCount;

  JobTypeFilter({
    required this.id,
    required this.title,
    required this.titleEn,
    required this.titleAr,
    required this.slug,
    required this.jobsCount,
  });

  factory JobTypeFilter.fromJson(Map<String, dynamic> json) {
    return JobTypeFilter(
      id: json['id'] as int? ?? 0,
      title: json['title'] as String? ?? '',
      titleEn: json['title_en'] as String? ?? json['title'] as String? ?? '',
      titleAr: json['title_ar'] as String? ?? json['title'] as String? ?? '',
      slug: json['slug'] as String? ?? '',
      jobsCount: json['jobs_count'] as int? ?? 0,
    );
  }

  String getLocalizedTitle(String languageCode) {
    if (languageCode == 'ar' && titleAr.isNotEmpty) return titleAr;
    if (languageCode == 'en' && titleEn.isNotEmpty) return titleEn;
    return title.isNotEmpty ? title : (titleEn.isNotEmpty ? titleEn : titleAr);
  }
}
