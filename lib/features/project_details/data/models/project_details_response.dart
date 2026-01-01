/// Response model for project details API: /project/{id}
class ProjectDetailsResponse {
  final int status;
  final String message;
  final ProjectDetailsData data;

  const ProjectDetailsResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory ProjectDetailsResponse.fromJson(Map<String, dynamic> json) {
    return ProjectDetailsResponse(
      status: json['status'] as int? ?? 0,
      message: json['message'] as String? ?? '',
      data: ProjectDetailsData.fromJson(
        json['data'] is Map<String, dynamic> ? json['data'] : {},
      ),
    );
  }

  bool get isSuccess => status == 1;
}

class ProjectDetailsData {
  final int id;
  final bool isFav;
  final String listingNumber;
  final String primaryImage;
  final String name;
  final String slug;
  final String? description;
  final String address;
  final int views;
  final String totalUnits;
  final String developerStartPrice;
  final String resaleStartPrice;
  final String? greenArea;
  final String status;
  final String? deliveryDate;
  final ProjectCompanyInfo companyData;
  final int propertiesCount;
  final String country;
  final String city;
  final String region;
  final String subRegion;
  final String createdDate;
  final String createdTime;

  const ProjectDetailsData({
    required this.id,
    required this.isFav,
    required this.listingNumber,
    required this.primaryImage,
    required this.name,
    required this.slug,
    this.description,
    required this.address,
    required this.views,
    required this.totalUnits,
    required this.developerStartPrice,
    required this.resaleStartPrice,
    this.greenArea,
    required this.status,
    this.deliveryDate,
    required this.companyData,
    required this.propertiesCount,
    required this.country,
    required this.city,
    required this.region,
    required this.subRegion,
    required this.createdDate,
    required this.createdTime,
  });

  factory ProjectDetailsData.fromJson(Map<String, dynamic> json) {
    return ProjectDetailsData(
      id: json['id'] as int? ?? 0,
      isFav: json['is_fav'] as bool? ?? false,
      listingNumber: json['listing_number'] as String? ?? '',
      primaryImage: json['primary_image'] as String? ?? '',
      name: json['name'] as String? ?? '',
      slug: json['slug'] as String? ?? '',
      description: json['description'] as String?,
      address: json['address'] as String? ?? '',
      views: json['views'] as int? ?? 0,
      totalUnits: json['total_units'] as String? ?? '0',
      developerStartPrice: json['developer_start_price'] as String? ?? '0',
      resaleStartPrice: json['resale_start_price'] as String? ?? '0',
      greenArea: json['green_area'] as String?,
      status: json['status'] as String? ?? '',
      deliveryDate: json['delivery_date'] as String?,
      companyData: ProjectCompanyInfo.fromJson(
        json['company_data'] is Map<String, dynamic> ? json['company_data'] : {},
      ),
      propertiesCount: json['properties_count'] as int? ?? 0,
      country: json['country'] as String? ?? '',
      city: json['city'] as String? ?? '',
      region: json['region'] as String? ?? '',
      subRegion: json['sub_region'] as String? ?? '',
      createdDate: json['created_date'] as String? ?? '',
      createdTime: json['created_time'] as String? ?? '',
    );
  }

  double get developerPrice => double.tryParse(developerStartPrice) ?? 0;
  double get resalePrice => double.tryParse(resaleStartPrice) ?? 0;
  int get unitsCount => int.tryParse(totalUnits) ?? 0;
  String get fullLocation => '$region, $city, $country';
}

class ProjectCompanyInfo {
  final int id;
  final String slug;
  final String name;
  final String logo;

  const ProjectCompanyInfo({
    required this.id,
    required this.slug,
    required this.name,
    required this.logo,
  });

  factory ProjectCompanyInfo.fromJson(Map<String, dynamic> json) {
    return ProjectCompanyInfo(
      id: json['id'] as int? ?? 0,
      slug: json['slug'] as String? ?? '',
      name: json['name'] as String? ?? '',
      logo: json['logo'] as String? ?? '',
    );
  }
}
