/// Model موحد لعرض كروت العقارات في جميع أنحاء التطبيق
/// يستخدم في PropertyCardNew

/// Model for property input (specs like area, rooms, etc.)
class PropertyInputModel {
  final int id;
  final String image;
  final String key;
  final String value;

  const PropertyInputModel({
    required this.id,
    required this.image,
    required this.key,
    required this.value,
  });

  factory PropertyInputModel.fromJson(Map<String, dynamic> json) {
    return PropertyInputModel(
      id: json['id'] ?? 0,
      image: json['image'] ?? '',
      key: json['key'] ?? '',
      value: json['value']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'image': image,
      'key': key,
      'value': value,
    };
  }
}

class PropertyCardModel {
  final String id;
  final String title;
  final String address;
  final String location;
  final double price;
  final String propertyType;
  final String listingType; // 'for_sale', 'for_rent', 'for_both'
  final int bedrooms;
  final int bathrooms;
  final double area;
  final String imageUrl;
  final String subRegion;
  final String region;
  final String city;
  final String agencyLogo;
  final String agencyName;
  final bool isFeatured;
  final bool isFav;
  final String currency;
  final double? salePrice;
  final double? rentPrice;
  final List<PropertyInputModel>? inputs;

  const PropertyCardModel({
    required this.id,
    required this.title,
    required this.address,
    required this.location,
    required this.price,
    required this.propertyType,
    required this.listingType,
    required this.bedrooms,
    required this.bathrooms,
    required this.subRegion,
    required this.region,
    required this.city,
    required this.area,
    required this.imageUrl,
    required this.agencyLogo,
    required this.agencyName,
    required this.isFeatured,
    this.isFav = false,
    this.currency = 'EGP',
    this.salePrice,
    this.rentPrice,
    this.inputs,
  });

  /// Create a copy with updated isFav
  PropertyCardModel copyWith({bool? isFav}) {
    return PropertyCardModel(
      id: id,
      title: title,
      address: address,
      location: location,
      price: price,
      propertyType: propertyType,
      listingType: listingType,
      bedrooms: bedrooms,
      bathrooms: bathrooms,
      subRegion: subRegion,
      region: region,
      city: city,
      area: area,
      imageUrl: imageUrl,
      agencyLogo: agencyLogo,
      agencyName: agencyName,
      isFeatured: isFeatured,
      isFav: isFav ?? this.isFav,
      currency: currency,
      salePrice: salePrice,
      rentPrice: rentPrice,
      inputs: inputs,
    );
  }

  /// Convert to JSON for local storage
  Map<String, dynamic> toJson() {
    return {
      'id': int.tryParse(id) ?? 0,
      'title': title,
      'address': address,
      'region': region,
      'city': city,
      'sub_region': subRegion,
      'sale_price': salePrice,
      'rent_price': rentPrice,
      'property_type': propertyType,
      'for_what': listingType,
      'bedrooms': bedrooms,
      'bathrooms': bathrooms,
      'area': area,
      'primary_image': imageUrl,
      'owner': {
        'logo': agencyLogo,
        'company_name': agencyName,
      },
      'priority': isFeatured ? 'featured' : 'normal',
      'is_fav': isFav,
      'currency': currency,
      'inputs': inputs?.map((e) => e.toJson()).toList(),
    };
  }

  /// إنشاء PropertyCardModel من JSON للاستخدام المباشر
  factory PropertyCardModel.fromJson(Map<String, dynamic> json) {
    final owner = json['owner'] as Map<String, dynamic>?;
    final forWhat = json['for_what'] as String?;
    
    // Parse inputs
    List<PropertyInputModel>? inputsList;
    if (json['inputs'] != null) {
      inputsList = (json['inputs'] as List)
          .map((e) => PropertyInputModel.fromJson(e as Map<String, dynamic>))
          .toList();
    }

    return PropertyCardModel(
      region: json['region'] ?? '',
      city: json['city'] ?? '',
      id: json['id']?.toString() ?? '',
      title: json['title'] ?? '',
      address: json['address'] ?? '',
      location: json['region'] ?? '',
      subRegion: json['sub_region'] ?? '',
      price: _getPrice(json, forWhat),
      propertyType: json['property_type'] ?? '',
      listingType: _getListingType(forWhat),
      bedrooms: json['bedrooms'] ?? 3, // Default values
      bathrooms: json['bathrooms'] ?? 2,
      area: json['area']?.toDouble() ?? 150.0,
      imageUrl: json['primary_image'] ?? '',
      agencyLogo: owner?['logo'] ?? '',
      agencyName: owner?['company_name'] ?? '',
      isFeatured: json['priority'] == 'featured',
      isFav: json['is_fav'] == true,
      currency: json['currency'] ?? 'EGP',
      salePrice: (json['sale_price'] as num?)?.toDouble(),
      rentPrice: (json['rent_price'] as num?)?.toDouble(),
      inputs: inputsList,
    );
  }

  /// إنشاء PropertyCardModel من CompanyProperty (من API الوكلاء)
  factory PropertyCardModel.fromCompanyProperty(dynamic companyProperty) {
    // Parse inputs if available
    List<PropertyInputModel>? inputsList;
    if (companyProperty.inputs != null) {
      try {
        inputsList = (companyProperty.inputs as List)
            .map((e) => PropertyInputModel.fromJson(e is Map<String, dynamic> ? e : {}))
            .toList();
      } catch (_) {
        inputsList = null;
      }
    }
    
    return PropertyCardModel(
      region: companyProperty.region,
      city: companyProperty.city,
      subRegion: companyProperty.subRegion,
      id: companyProperty.id.toString(),
      title: companyProperty.title,
      address:
          '${companyProperty.subRegion}, ${companyProperty.region}, ${companyProperty.city}',
      location: companyProperty.region,
      price: companyProperty.forWhat == 'for_sale'
          ? (companyProperty.salePrice ?? 0)
          : (companyProperty.rentPrice ?? 0),
      propertyType: companyProperty.propertyType,
      listingType: companyProperty.forWhat ?? 'for_sale',
      bedrooms: 3, // Default - not available in CompanyProperty
      bathrooms: 2, // Default - not available in CompanyProperty
      area: 150.0, // Default - not available in CompanyProperty
      imageUrl: companyProperty.primaryImage,
      agencyLogo: companyProperty.owner.logo,
      agencyName: companyProperty.owner.companyName,
      isFeatured: companyProperty.priority == 'featured',
      currency: companyProperty.currency,
      salePrice: companyProperty.forWhat == 'for_sale'
          ? (companyProperty.salePrice ?? 0)
          : null,
      rentPrice: companyProperty.forWhat == 'for_rent'
          ? (companyProperty.rentPrice ?? 0)
          : null,
      inputs: inputsList,
    );
  }

  /// إنشاء PropertyCardModel من PropertyModel (الموديل القديم)
  factory PropertyCardModel.fromPropertyModel(dynamic propertyModel) {
    return PropertyCardModel(
      id: propertyModel.id,
      title: propertyModel.name,
      address: propertyModel.address,
      location: propertyModel.location,
      price: propertyModel.price,
      propertyType: propertyModel.propertyType,
      listingType: _normalizeListingType(propertyModel.listingType),
      bedrooms: propertyModel.bedrooms,
      bathrooms: propertyModel.bathrooms,
      area: propertyModel.area,
      imageUrl: propertyModel.imageUrl,
      agencyLogo: propertyModel.agencyLogo,
      region: '', // PropertyModel لا يحتوي على region
      city: '', // PropertyModel لا يحتوي على city
      subRegion: '', // PropertyModel لا يحتوي على subRegion
      agencyName: propertyModel.agencyName,
      isFeatured: propertyModel.isFeatured,
      currency: 'EGP',
      salePrice: null, // Not available in old model
      rentPrice: null,
    );
  }

  static String _normalizeListingType(String type) {
    if (type == 'sale' || type == 'بيع' || type == 'for_sale') {
      return 'for_sale';
    }
    if (type == 'rent' || type == 'إيجار' || type == 'for_rent') {
      return 'for_rent';
    }
    if (type == 'both' || type == 'for_both') {
      return 'for_both';
    }
    return 'for_sale'; // Default
  }

  static double _getPrice(Map<String, dynamic> json, String? forWhat) {
    if (forWhat == 'for_sale') {
      return (json['sale_price'] as num?)?.toDouble() ?? 0.0;
    } else if (forWhat == 'for_rent') {
      return (json['rent_price'] as num?)?.toDouble() ?? 0.0;
    }
    return 0.0;
  }

  static String _getListingType(String? forWhat) {
    if (forWhat == 'for_sale') return 'for_sale';
    if (forWhat == 'for_rent') return 'for_rent';
    if (forWhat == 'for_both') return 'for_both';
    return 'for_sale';
  }
}
