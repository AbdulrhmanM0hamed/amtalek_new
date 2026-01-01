/// Response model for projects extra sections API
class ProjectsExtraSectionsResponse {
  final int status;
  final String message;
  final List<ProjectRegionSection> data;

  const ProjectsExtraSectionsResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory ProjectsExtraSectionsResponse.fromJson(Map<String, dynamic> json) {
    return ProjectsExtraSectionsResponse(
      status: json['status'] as int? ?? 0,
      message: json['message'] as String? ?? '',
      data: (json['data'] as List<dynamic>?)
              ?.map((e) => ProjectRegionSection.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }

  bool get isSuccess => status == 1;
}

/// Section containing projects grouped by region
class ProjectRegionSection {
  final int id;
  final String regionName;
  final String regionNameEn;
  final String regionNameAr;
  final List<ProjectItem> projects;

  const ProjectRegionSection({
    required this.id,
    required this.regionName,
    required this.regionNameEn,
    required this.regionNameAr,
    required this.projects,
  });

  factory ProjectRegionSection.fromJson(Map<String, dynamic> json) {
    return ProjectRegionSection(
      id: json['id'] as int? ?? 0,
      regionName: json['region_name'] as String? ?? '',
      regionNameEn: json['region_name_en'] as String? ?? '',
      regionNameAr: json['region_name_ar'] as String? ?? '',
      projects: (json['projects'] as List<dynamic>?)
              ?.map((e) => ProjectItem.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }

  /// Get localized region name based on current locale
  String getLocalizedName(String locale) {
    return locale == 'ar' ? regionNameAr : regionNameEn;
  }
}

/// Individual project item
class ProjectItem {
  final int id;
  final bool isFav;
  final String listingNumber;
  final String name;
  final String slug;
  final String primaryImage;
  final int views;
  final String developerStartPrice;
  final String resaleStartPrice;
  final String country;
  final String city;
  final String region;
  final String subRegion;
  final int propertiesCount;
  final ProjectCompanyData companyData;
  final String createdDate;
  final String createdTime;

  const ProjectItem({
    required this.id,
    required this.isFav,
    required this.listingNumber,
    required this.name,
    required this.slug,
    required this.primaryImage,
    required this.views,
    required this.developerStartPrice,
    required this.resaleStartPrice,
    required this.country,
    required this.city,
    required this.region,
    required this.subRegion,
    required this.propertiesCount,
    required this.companyData,
    required this.createdDate,
    required this.createdTime,
  });

  factory ProjectItem.fromJson(Map<String, dynamic> json) {
    return ProjectItem(
      id: json['id'] as int? ?? 0,
      isFav: json['is_fav'] as bool? ?? false,
      listingNumber: json['listing_number'] as String? ?? '',
      name: json['name'] as String? ?? '',
      slug: json['slug'] as String? ?? '',
      primaryImage: json['primary_image'] as String? ?? '',
      views: json['views'] as int? ?? 0,
      developerStartPrice: json['developer_start_price'] as String? ?? '0',
      resaleStartPrice: json['resale_start_price'] as String? ?? '0',
      country: json['country'] as String? ?? '',
      city: json['city'] as String? ?? '',
      region: json['region'] as String? ?? '',
      subRegion: json['sub_region'] as String? ?? '',
      propertiesCount: json['properties_count'] as int? ?? 0,
      companyData: ProjectCompanyData.fromJson(
          json['company_data'] is Map<String, dynamic>
              ? json['company_data']
              : {}),
      createdDate: json['created_date'] as String? ?? '',
      createdTime: json['created_time'] as String? ?? '',
    );
  }

  /// Get developer price as double
  double get developerPrice => double.tryParse(developerStartPrice) ?? 0;

  /// Get resale price as double
  double get resalePrice => double.tryParse(resaleStartPrice) ?? 0;

  /// Get minimum starting price
  double get startingPrice {
    final dev = developerPrice;
    final resale = resalePrice;
    if (dev <= 0) return resale;
    if (resale <= 0) return dev;
    return dev < resale ? dev : resale;
  }

  /// Get full location string
  String get fullLocation => '$region, $city';

  /// Convert to JSON for local storage
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'is_fav': isFav,
      'listing_number': listingNumber,
      'name': name,
      'slug': slug,
      'primary_image': primaryImage,
      'views': views,
      'developer_start_price': developerStartPrice,
      'resale_start_price': resaleStartPrice,
      'country': country,
      'city': city,
      'region': region,
      'sub_region': subRegion,
      'properties_count': propertiesCount,
      'company_data': companyData.toJson(),
      'created_date': createdDate,
      'created_time': createdTime,
    };
  }
}

/// Company/Developer data for a project
class ProjectCompanyData {
  final int id;
  final String? location;
  final bool isFav;
  final String vendorType;
  final String companyName;
  final String companyPhone;
  final String companyEmail;
  final String slug;
  final String logo;
  final String bio;
  final double rate;
  final String hasPackage;
  final ProjectCompanyCounters counters;

  const ProjectCompanyData({
    required this.id,
    required this.location,
    required this.isFav,
    required this.vendorType,
    required this.companyName,
    required this.companyPhone,
    required this.companyEmail,
    required this.slug,
    required this.logo,
    required this.bio,
    required this.rate,
    required this.hasPackage,
    required this.counters,
  });

  factory ProjectCompanyData.fromJson(Map<String, dynamic> json) {
    return ProjectCompanyData(
      id: json['id'] as int? ?? 0,
      location: json['location'] as String?,
      isFav: json['is_fav'] as bool? ?? false,
      vendorType: json['vendor_type'] as String? ?? '',
      companyName: json['company_name'] as String? ?? '',
      companyPhone: json['company_phone'] as String? ?? '',
      companyEmail: json['company_email'] as String? ?? '',
      slug: json['slug'] as String? ?? '',
      logo: json['logo'] as String? ?? '',
      bio: json['bio'] as String? ?? '',
      rate: (json['rate'] as num?)?.toDouble() ?? 0,
      hasPackage: json['has_package'] as String? ?? 'no',
      counters: ProjectCompanyCounters.fromJson(
          json['counters'] is Map<String, dynamic> ? json['counters'] : {}),
    );
  }

  bool get isDeveloper => vendorType == 'developer';
  bool get hasPremiumPackage => hasPackage == 'yes';

  /// Convert to JSON for local storage
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'location': location,
      'is_fav': isFav,
      'vendor_type': vendorType,
      'company_name': companyName,
      'company_phone': companyPhone,
      'company_email': companyEmail,
      'slug': slug,
      'logo': logo,
      'bio': bio,
      'rate': rate,
      'has_package': hasPackage,
      'counters': counters.toJson(),
    };
  }
}

/// Counters for company statistics
class ProjectCompanyCounters {
  final int allProperties;
  final int forSaleProperties;
  final int forRentProperties;
  final int allProjects;
  final int allJobs;

  const ProjectCompanyCounters({
    required this.allProperties,
    required this.forSaleProperties,
    required this.forRentProperties,
    required this.allProjects,
    required this.allJobs,
  });

  factory ProjectCompanyCounters.fromJson(Map<String, dynamic> json) {
    return ProjectCompanyCounters(
      allProperties: json['all_properties'] as int? ?? 0,
      forSaleProperties: json['for_sale_properties'] as int? ?? 0,
      forRentProperties: json['for_rent_properties'] as int? ?? 0,
      allProjects: json['all_projects'] as int? ?? 0,
      allJobs: json['all_jobs'] as int? ?? 0,
    );
  }

  /// Convert to JSON for local storage
  Map<String, dynamic> toJson() {
    return {
      'all_properties': allProperties,
      'for_sale_properties': forSaleProperties,
      'for_rent_properties': forRentProperties,
      'all_projects': allProjects,
      'all_jobs': allJobs,
    };
  }
}
