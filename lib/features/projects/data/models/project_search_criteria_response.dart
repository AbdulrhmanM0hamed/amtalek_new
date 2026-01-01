/// Response model for /project-search-criteria API
class ProjectSearchCriteriaResponse {
  final int status;
  final String message;
  final ProjectSearchCriteriaData data;

  const ProjectSearchCriteriaResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory ProjectSearchCriteriaResponse.fromJson(Map<String, dynamic> json) {
    return ProjectSearchCriteriaResponse(
      status: json['status'] ?? 0,
      message: json['message'] ?? '',
      data: ProjectSearchCriteriaData.fromJson(json['data'] ?? {}),
    );
  }
}

class ProjectSearchCriteriaData {
  final List<int> deliveryYears;
  final List<SearchCriteriaCompany> companies;
  final List<SearchCriteriaCity> cities;

  const ProjectSearchCriteriaData({
    required this.deliveryYears,
    required this.companies,
    required this.cities,
  });

  factory ProjectSearchCriteriaData.fromJson(Map<String, dynamic> json) {
    return ProjectSearchCriteriaData(
      deliveryYears: (json['deliveryYears'] as List<dynamic>?)
              ?.map((e) => e as int)
              .toList() ??
          [],
      companies: (json['companies'] as List<dynamic>?)
              ?.map((e) => SearchCriteriaCompany.fromJson(e))
              .toList() ??
          [],
      cities: (json['cities'] as List<dynamic>?)
              ?.map((e) => SearchCriteriaCity.fromJson(e))
              .toList() ??
          [],
    );
  }
}

class SearchCriteriaCompany {
  final int id;
  final String vendorType;
  final String companyName;
  final String slug;
  final String logo;

  const SearchCriteriaCompany({
    required this.id,
    required this.vendorType,
    required this.companyName,
    required this.slug,
    required this.logo,
  });

  factory SearchCriteriaCompany.fromJson(Map<String, dynamic> json) {
    return SearchCriteriaCompany(
      id: json['id'] ?? 0,
      vendorType: json['vendor_type'] ?? '',
      companyName: json['company_name'] ?? '',
      slug: json['slug'] ?? '',
      logo: json['logo'] ?? '',
    );
  }
}

class SearchCriteriaCity {
  final int id;
  final String webImage;
  final String mobileImage;
  final String title;
  final String titleEn;
  final String titleAr;
  final String slug;

  const SearchCriteriaCity({
    required this.id,
    required this.webImage,
    required this.mobileImage,
    required this.title,
    required this.titleEn,
    required this.titleAr,
    required this.slug,
  });

  factory SearchCriteriaCity.fromJson(Map<String, dynamic> json) {
    return SearchCriteriaCity(
      id: json['id'] ?? 0,
      webImage: json['web_image'] ?? '',
      mobileImage: json['mobile_image'] ?? '',
      title: json['title'] ?? '',
      titleEn: json['title_en'] ?? '',
      titleAr: json['title_ar'] ?? '',
      slug: json['slug'] ?? '',
    );
  }

  /// Get localized title based on locale
  String getLocalizedTitle(String locale) {
    return locale == 'ar' ? titleAr : titleEn;
  }
}
