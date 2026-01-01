class JobApiModel {
  final int id;
  final String title;
  final String titleEn;
  final String titleAr;
  final String description;
  final String slug;
  final JobCategory? category;
  final JobType? jobType;
  final JobWorkPlace? jobWorkPlace;
  final JobCompanyData? companyData;
  final String salary;
  final String location;
  final JobCurrency? currency;
  final String createdDate;
  final String createdTime;
  final int? countOfApplingCvs;

  JobApiModel({
    required this.id,
    required this.title,
    required this.titleEn,
    required this.titleAr,
    required this.description,
    required this.slug,
    this.category,
    this.jobType,
    this.jobWorkPlace,
    this.companyData,
    required this.salary,
    required this.location,
    this.currency,
    required this.createdDate,
    required this.createdTime,
    this.countOfApplingCvs,
  });

  factory JobApiModel.fromJson(Map<String, dynamic> json) {
    // Get the actual job creation date - check for root level created_date first
    // The API returns created_date at root level (actual date) and inside company_date (wrong date)
    String actualCreatedDate = '';
    
    // Parse all nested objects first to find the last created_date in JSON order
    final companyDate = json['company_date'] as Map<String, dynamic>?;
    
    // The root level created_date (after company_date) is the actual job creation date
    // We need to get the last occurrence of created_date which is at root level
    if (json.containsKey('created_date')) {
      actualCreatedDate = json['created_date'] as String? ?? '';
    }
    
    return JobApiModel(
      id: json['id'] as int? ?? 0,
      title: json['title'] as String? ?? '',
      titleEn: json['title_en'] as String? ?? json['title'] as String? ?? '',
      titleAr: json['title_ar'] as String? ?? json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      slug: json['slug'] as String? ?? '',
      category: json['category'] != null
          ? JobCategory.fromJson(json['category'] as Map<String, dynamic>)
          : null,
      jobType: json['job_type'] != null
          ? JobType.fromJson(json['job_type'] as Map<String, dynamic>)
          : null,
      jobWorkPlace: json['job_work_place'] != null
          ? JobWorkPlace.fromJson(
              json['job_work_place'] as Map<String, dynamic>,
            )
          : null,
      companyData: companyDate != null
          ? JobCompanyData.fromJson(companyDate)
          : null,
      salary: json['salary'] as String? ?? '',
      location: json['location'] as String? ?? '',
      currency: json['currency'] != null
          ? JobCurrency.fromJson(json['currency'] as Map<String, dynamic>)
          : null,
      createdDate: actualCreatedDate,
      createdTime: json['created_time'] as String? ?? '',
      countOfApplingCvs: json['countOfApplingCvs'] as int?,
    );
  }

  /// Get localized title based on language code
  String getLocalizedTitle(String languageCode) {
    if (languageCode == 'ar' && titleAr.isNotEmpty) return titleAr;
    if (languageCode == 'en' && titleEn.isNotEmpty) return titleEn;
    return title.isNotEmpty ? title : (titleEn.isNotEmpty ? titleEn : titleAr);
  }

  String getSalaryDisplay(String languageCode) {
    if (salary.toLowerCase() == 'confedential' || salary.isEmpty) {
      return languageCode == 'ar' ? 'سري' : 'confedential';
    }
    return '$salary ${currency?.name ?? ''}';
  }

  String getCompanyName(String languageCode) {
    return companyData?.companyName ??
        (languageCode == 'ar' ? 'شركة غير محددة' : 'Unknown Company');
  }

  String? get companyLogo => companyData?.logo;

  String getCategoryName(String languageCode) {
    if (category == null) return '';
    return category!.getLocalizedTitle(languageCode);
  }

  String getJobTypeName(String languageCode) {
    if (jobType == null) return '';
    return jobType!.getLocalizedTitle(languageCode);
  }

  String getWorkPlaceName(String languageCode) {
    if (jobWorkPlace == null) return '';
    return jobWorkPlace!.getLocalizedTitle(languageCode);
  }
}

class JobCategory {
  final int id;
  final String titleEn;
  final String titleAr;
  final String slug;
  final int jobsCount;

  JobCategory({
    required this.id,
    required this.titleEn,
    required this.titleAr,
    required this.slug,
    this.jobsCount = 0,
  });

  factory JobCategory.fromJson(Map<String, dynamic> json) {
    return JobCategory(
      id: json['id'] as int? ?? 0,
      titleEn: json['title_en'] as String? ?? json['title'] as String? ?? '',
      titleAr: json['title_ar'] as String? ?? json['title'] as String? ?? '',
      slug: json['slug'] as String? ?? '',
      jobsCount: json['jobs_count'] as int? ?? 0,
    );
  }

  String getLocalizedTitle(String languageCode) {
    if (languageCode == 'ar' && titleAr.isNotEmpty) return titleAr;
    if (languageCode == 'en' && titleEn.isNotEmpty) return titleEn;
    return titleEn.isNotEmpty ? titleEn : titleAr;
  }
}

class JobType {
  final int id;
  final String title;
  final String titleEn;
  final String titleAr;
  final String slug;
  final int jobsCount;

  JobType({
    required this.id,
    required this.title,
    required this.titleEn,
    required this.titleAr,
    required this.slug,
    required this.jobsCount,
  });

  factory JobType.fromJson(Map<String, dynamic> json) {
    return JobType(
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

class JobWorkPlace {
  final int id;
  final String titleEn;
  final String titleAr;
  final String slug;
  final int jobsCount;

  JobWorkPlace({
    required this.id,
    required this.titleEn,
    required this.titleAr,
    required this.slug,
    required this.jobsCount,
  });

  factory JobWorkPlace.fromJson(Map<String, dynamic> json) {
    return JobWorkPlace(
      id: json['id'] as int? ?? 0,
      titleEn: json['title_en'] as String? ?? json['title'] as String? ?? '',
      titleAr: json['title_ar'] as String? ?? json['title'] as String? ?? '',
      slug: json['slug'] as String? ?? '',
      jobsCount: json['jobs_count'] as int? ?? 0,
    );
  }

  String getLocalizedTitle(String languageCode) {
    if (languageCode == 'ar' && titleAr.isNotEmpty) return titleAr;
    if (languageCode == 'en' && titleEn.isNotEmpty) return titleEn;
    return titleEn.isNotEmpty ? titleEn : titleAr;
  }
}

class JobCompanyData {
  final int? id;
  final String vendorType;
  final String companyName;
  final String companyEmail;
  final String companyPhone;
  final String? logo;
  final String? bio;
  final String? map;
  final String hasPackage;

  JobCompanyData({
    this.id,
    required this.vendorType,
    required this.companyName,
    required this.companyEmail,
    required this.companyPhone,
    this.logo,
    this.bio,
    this.map,
    this.hasPackage = 'no',
  });

  factory JobCompanyData.fromJson(Map<String, dynamic> json) {
    return JobCompanyData(
      id: json['id'] as int?,
      vendorType: json['vendor_type'] as String? ?? '',
      companyName: json['company_name'] as String? ?? '',
      companyEmail: json['company_email'] as String? ?? '',
      companyPhone: json['company_phone'] as String? ?? '',
      logo: json['logo'] as String?,
      bio: json['bio'] as String?,
      map: json['map'] as String?,
      hasPackage: json['has_package'] as String? ?? 'no',
    );
  }

  bool get isAmtalek => vendorType == 'admin';
}

class JobCurrency {
  final int id;
  final String name;
  final String slug;

  JobCurrency({required this.id, required this.name, required this.slug});

  factory JobCurrency.fromJson(Map<String, dynamic> json) {
    return JobCurrency(
      id: json['id'] as int? ?? 0,
      name: json['name'] as String? ?? '',
      slug: json['slug'] as String? ?? '',
    );
  }
}
