class ProjectRegionResponse {
  final List<ProjectRegion> regions;

  ProjectRegionResponse({required this.regions});

  factory ProjectRegionResponse.fromJson(List<dynamic> json) {
    return ProjectRegionResponse(
      regions: json.map((item) => ProjectRegion.fromJson(item)).toList(),
    );
  }
}

class ProjectRegion {
  final int id;
  final String title;
  final String titleEn;
  final String titleAr;
  final String slug;
  final RegionCity city;
  final String status;
  final String createdDate;
  final String createdTime;

  ProjectRegion({
    required this.id,
    required this.title,
    required this.titleEn,
    required this.titleAr,
    required this.slug,
    required this.city,
    required this.status,
    required this.createdDate,
    required this.createdTime,
  });

  factory ProjectRegion.fromJson(Map<String, dynamic> json) {
    return ProjectRegion(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      titleEn: json['title_en'] ?? '',
      titleAr: json['title_ar'] ?? '',
      slug: json['slug'] ?? '',
      city: RegionCity.fromJson(json['city']),
      status: json['status'] ?? '',
      createdDate: json['created_date'] ?? '',
      createdTime: json['created_time'] ?? '',
    );
  }
}

class RegionCity {
  final int id;
  final String webImage;
  final String mobileImage;
  final String title;
  final String titleEn;
  final String titleAr;
  final String slug;
  final int? countProperties;
  final int? countProjects;
  final int? propertiesForRentCount;
  final int? propertiesForSaleCount;
  final int? propertiesForBothCount;
  final String createdDate;
  final String createdTime;

  RegionCity({
    required this.id,
    required this.webImage,
    required this.mobileImage,
    required this.title,
    required this.titleEn,
    required this.titleAr,
    required this.slug,
    this.countProperties,
    this.countProjects,
    this.propertiesForRentCount,
    this.propertiesForSaleCount,
    this.propertiesForBothCount,
    required this.createdDate,
    required this.createdTime,
  });

  factory RegionCity.fromJson(Map<String, dynamic> json) {
    return RegionCity(
      id: json['id'] ?? 0,
      webImage: json['web_image'] ?? '',
      mobileImage: json['mobile_image'] ?? '',
      title: json['title'] ?? '',
      titleEn: json['title_en'] ?? '',
      titleAr: json['title_ar'] ?? '',
      slug: json['slug'] ?? '',
      countProperties: json['count_properties'],
      countProjects: json['count_projects'],
      propertiesForRentCount: json['properties_for_rent_count'],
      propertiesForSaleCount: json['properties_for_sale_count'],
      propertiesForBothCount: json['properties_for_both_count'],
      createdDate: json['created_date'] ?? '',
      createdTime: json['created_time'] ?? '',
    );
  }
}
