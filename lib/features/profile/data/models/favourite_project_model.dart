/// Model for favourite project from API
class FavouriteProjectModel {
  final int id;
  final bool isFav;
  final String listingNumber;
  final String name;
  final String slug;
  final String primaryImage;
  final int views;
  final String developerStartPrice;
  final String resaleStartPrice;
  final String? country;
  final String? city;
  final String region;
  final String subRegion;
  final int propertiesCount;
  final ProjectCompanyData companyData;
  final String createdDate;
  final String createdTime;

  const FavouriteProjectModel({
    required this.id,
    required this.isFav,
    required this.listingNumber,
    required this.name,
    required this.slug,
    required this.primaryImage,
    required this.views,
    required this.developerStartPrice,
    required this.resaleStartPrice,
    this.country,
    this.city,
    required this.region,
    required this.subRegion,
    required this.propertiesCount,
    required this.companyData,
    required this.createdDate,
    required this.createdTime,
  });

  factory FavouriteProjectModel.fromJson(Map<String, dynamic> json) {
    return FavouriteProjectModel(
      id: json['id'] ?? 0,
      isFav: json['is_fav'] ?? false,
      listingNumber: json['listing_number'] ?? '',
      name: json['name'] ?? '',
      slug: json['slug'] ?? '',
      primaryImage: json['primary_image'] ?? '',
      views: json['views'] ?? 0,
      developerStartPrice: json['developer_start_price']?.toString() ?? '0',
      resaleStartPrice: json['resale_start_price']?.toString() ?? '0',
      country: json['country'],
      city: json['city'],
      region: json['region'] ?? '',
      subRegion: json['sub_region'] ?? '',
      propertiesCount: json['properties_count'] ?? 0,
      companyData: ProjectCompanyData.fromJson(json['company_data'] ?? {}),
      createdDate: json['created_date'] ?? '',
      createdTime: json['created_time'] ?? '',
    );
  }

  String get location {
    final parts = <String>[];
    if (subRegion.isNotEmpty) parts.add(subRegion);
    if (region.isNotEmpty) parts.add(region);
    if (city != null && city!.isNotEmpty) parts.add(city!);
    return parts.join(', ');
  }

  double get developerPrice => double.tryParse(developerStartPrice) ?? 0;
  double get resalePrice => double.tryParse(resaleStartPrice) ?? 0;
}

class ProjectCompanyData {
  final int? id;
  final String companyName;
  final String? logo;

  const ProjectCompanyData({
    this.id,
    required this.companyName,
    this.logo,
  });

  factory ProjectCompanyData.fromJson(Map<String, dynamic> json) {
    return ProjectCompanyData(
      id: json['id'],
      companyName: json['company_name'] ?? 'Amtalek',
      logo: json['logo'],
    );
  }
}
