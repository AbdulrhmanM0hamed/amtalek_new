import 'owner_model.dart';

class PropertyDetailsModel {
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
  final int? rentPrice;
  final int? salePrice;
  final String currency;
  final String propertyType;
  final OwnerModel owner;
  final String acceptance;
  final int imagesCount;
  final String createdDate;
  final String createdTime;

  PropertyDetailsModel({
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
    required this.acceptance,
    required this.imagesCount,
    required this.createdDate,
    required this.createdTime,
  });

  factory PropertyDetailsModel.fromJson(Map<String, dynamic> json) {
    return PropertyDetailsModel(
      id: json['id'] ?? 0,
      views: json['views'] ?? 0,
      isFav: json['is_fav'] ?? false,
      listingNumber: json['listing_number'] ?? '',
      title: json['title'] ?? '',
      slug: json['slug'] ?? '',
      primaryImage: json['primary_image'] ?? '',
      priority: json['priority'] ?? 'normal',
      address: json['address'] ?? '',
      country: json['country'] ?? '',
      city: json['city'] ?? '',
      region: json['region'] ?? '',
      subRegion: json['sub_region'] ?? '',
      forWhat: json['for_what'] ?? '',
      rentPrice: json['rent_price'],
      salePrice: json['sale_price'],
      currency: json['currency'] ?? '',
      propertyType: json['property_type'] ?? '',
      owner: OwnerModel.fromJson(json['owner'] ?? {}),
      acceptance: json['acceptance'] ?? '',
      imagesCount: json['images_count'] ?? 0,
      createdDate: json['created_date'] ?? '',
      createdTime: json['created_time'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'views': views,
      'is_fav': isFav,
      'listing_number': listingNumber,
      'title': title,
      'slug': slug,
      'primary_image': primaryImage,
      'priority': priority,
      'address': address,
      'country': country,
      'city': city,
      'region': region,
      'sub_region': subRegion,
      'for_what': forWhat,
      'rent_price': rentPrice,
      'sale_price': salePrice,
      'currency': currency,
      'property_type': propertyType,
      'owner': owner.toJson(),
      'acceptance': acceptance,
      'images_count': imagesCount,
      'created_date': createdDate,
      'created_time': createdTime,
    };
  }
}
