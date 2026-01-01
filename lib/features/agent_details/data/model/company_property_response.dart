import '../../../agents/data/models/agents.dart';

class CompanyPropertyResponse {
  final List<CompanyProperty> properties;
  final PropertyMeta meta;

  CompanyPropertyResponse({
    required this.properties,
    required this.meta,
  });

  factory CompanyPropertyResponse.fromJson(Map<String, dynamic> json) {
    return CompanyPropertyResponse(
      properties: (json['data'] as List)
          .map((item) => CompanyProperty.fromJson(item))
          .toList(),
      meta: PropertyMeta.fromJson(json['meta']),
    );
  }
}

class CompanyProperty {
  final int id;
  final int views;
  final bool isFav;
  final String listingNumber;
  final String title;
  final String slug;
  final String primaryImage;
  final String priority;
  final String address;
  final String country;
  final String city;
  final String region;
  final String subRegion;
  final String forWhat;
  final double? rentPrice;
  final double? salePrice;
  final String currency;
  final String propertyType;
  final Agent owner;
  final int imagesCount;
  final String createdDate;
  final String createdTime;

  CompanyProperty({
    required this.id,
    required this.views,
    required this.isFav,
    required this.listingNumber,
    required this.title,
    required this.slug,
    required this.primaryImage,
    required this.priority,
    required this.address,
    required this.country,
    required this.city,
    required this.region,
    required this.subRegion,
    required this.forWhat,
    this.rentPrice,
    this.salePrice,
    required this.currency,
    required this.propertyType,
    required this.owner,
    required this.imagesCount,
    required this.createdDate,
    required this.createdTime,
  });

  factory CompanyProperty.fromJson(Map<String, dynamic> json) {
    return CompanyProperty(
      id: json['id'] ?? 0,
      views: json['views'] ?? 0,
      isFav: json['is_fav'] ?? false,
      listingNumber: json['listing_number'] ?? '',
      title: json['title'] ?? '',
      slug: json['slug'] ?? '',
      primaryImage: json['primary_image'] ?? '',
      priority: json['priority'] ?? '',
      address: json['address'] ?? '',
      country: json['country'] ?? '',
      city: json['city'] ?? '',
      region: json['region'] ?? '',
      subRegion: json['sub_region'] ?? '',
      forWhat: json['for_what'] ?? '',
      rentPrice: json['rent_price']?.toDouble(),
      salePrice: json['sale_price']?.toDouble(),
      currency: json['currency'] ?? '',
      propertyType: json['property_type'] ?? '',
      owner: Agent.fromJson(json['owner']),
      imagesCount: json['images_count'] ?? 0,
      createdDate: json['created_date'] ?? '',
      createdTime: json['created_time'] ?? '',
    );
  }
}

class PropertyMeta {
  final int currentPage;
  final int lastPage;
  final int total;
  final int perPage;

  PropertyMeta({
    required this.currentPage,
    required this.lastPage,
    required this.total,
    required this.perPage,
  });

  factory PropertyMeta.fromJson(Map<String, dynamic> json) {
    return PropertyMeta(
      currentPage: json['current_page'] ?? 1,
      lastPage: json['last_page'] ?? 1,
      total: json['total'] ?? 0,
      perPage: json['per_page'] ?? 10,
    );
  }
}
