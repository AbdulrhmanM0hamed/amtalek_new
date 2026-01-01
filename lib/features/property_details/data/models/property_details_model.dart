import '../../../../core/models/property_card_model.dart';

class PropertyDetailsModel {
  final int id;
  final String listingNumber;
  final String slug;
  final String priority;
  final String address;
  final String forWhat;
  final double? rentPrice;
  final double? salePrice;
  final String currency;
  final int views;
  final String acceptance;
  final String onSite;
  final String? rentDuration;
  final String? calcRoi;
  final double? roi;
  final double? forRentPriceRoi;
  final double? salePriceRoi;
  final String? video;
  final String? location;
  final String createdDate;
  final String createdTime;
  final bool isFav;
  final String title;
  final String primaryImage;
  final String country;
  final String city;
  final String region;
  final String? subRegion;
  final List<PropertySlider> sliders;
  final PropertyOwner? owner;
  final int imagesCount;
  final String? description;
  final List<PropertyFeature>? features;
  final PropertySpecs? specs;
  final List<PropertyInput>? inputs;
  final List<PropertyAmenity>? amenities;
  final PropertyCategory? category;
  final PropertyType? propertyType;
  final List<PropertyAutocad>? autocads;

  PropertyDetailsModel({
    required this.id,
    required this.listingNumber,
    required this.slug,
    required this.priority,
    required this.address,
    required this.forWhat,
    this.rentPrice,
    this.salePrice,
    required this.currency,
    required this.views,
    required this.acceptance,
    required this.onSite,
    this.rentDuration,
    this.calcRoi,
    this.roi,
    this.forRentPriceRoi,
    this.salePriceRoi,
    this.video,
    this.location,
    required this.createdDate,
    required this.createdTime,
    required this.isFav,
    required this.title,
    required this.primaryImage,
    required this.country,
    required this.city,
    required this.region,
    this.subRegion,
    required this.sliders,
    this.owner,
    required this.imagesCount,
    this.description,
    this.features,
    this.specs,
    this.inputs,
    this.amenities,
    this.category,
    this.propertyType,
    this.autocads,
  });

  /// Factory constructor to parse from /property/{id} endpoint
  factory PropertyDetailsModel.fromJson(Map<String, dynamic> json) {
    return PropertyDetailsModel(
      id: json['id'] ?? 0,
      listingNumber: json['listing_number'] ?? '',
      slug: json['slug'] ?? '',
      priority: json['priority'] ?? 'normal',
      address: json['address'] ?? '',
      forWhat: json['for_what'] ?? 'for_sale',
      rentPrice: _parseDouble(json['rent_price']),
      salePrice: _parseDouble(json['sale_price']),
      currency: json['currency'] ?? 'EGP',
      views: json['views'] ?? 0,
      acceptance: json['acceptance'] ?? '',
      onSite: json['on_site'] ?? 'no',
      rentDuration: json['rent_duration'],
      calcRoi: json['calc_roi'],
      roi: _parseDouble(json['roi']),
      forRentPriceRoi: _parseDouble(json['for_rent_price_roi']),
      salePriceRoi: _parseDouble(json['sale_price_roi']),
      video: json['video'],
      location: json['location'],
      createdDate: json['created_date'] ?? '',
      createdTime: json['created_time'] ?? '',
      isFav: json['is_fav'] ?? false,
      title: json['title'] ?? '',
      primaryImage: json['primary_image'] ?? '',
      country: json['country'] ?? '',
      city: json['city'] ?? '',
      region: json['region'] ?? '',
      subRegion: json['sub_region'],
      imagesCount: json['images_count'] ?? 0,
      sliders: [],
    );
  }

  /// Create a copy with additional data from other endpoints
  PropertyDetailsModel copyWith({
    List<PropertySlider>? sliders,
    PropertyOwner? owner,
    String? description,
    List<PropertyFeature>? features,
    PropertySpecs? specs,
    List<PropertyInput>? inputs,
    List<PropertyAmenity>? amenities,
    PropertyCategory? category,
    PropertyType? propertyType,
    List<PropertyAutocad>? autocads,
  }) {
    return PropertyDetailsModel(
      id: id,
      listingNumber: listingNumber,
      slug: slug,
      priority: priority,
      address: address,
      forWhat: forWhat,
      rentPrice: rentPrice,
      salePrice: salePrice,
      currency: currency,
      views: views,
      acceptance: acceptance,
      onSite: onSite,
      rentDuration: rentDuration,
      calcRoi: calcRoi,
      roi: roi,
      forRentPriceRoi: forRentPriceRoi,
      salePriceRoi: salePriceRoi,
      video: video,
      location: location,
      createdDate: createdDate,
      createdTime: createdTime,
      isFav: isFav,
      title: title,
      primaryImage: primaryImage,
      country: country,
      city: city,
      region: region,
      subRegion: subRegion,
      imagesCount: imagesCount,
      sliders: sliders ?? this.sliders,
      owner: owner ?? this.owner,
      description: description ?? this.description,
      features: features ?? this.features,
      specs: specs ?? this.specs,
      inputs: inputs ?? this.inputs,
      amenities: amenities ?? this.amenities,
      category: category ?? this.category,
      propertyType: propertyType ?? this.propertyType,
      autocads: autocads ?? this.autocads,
    );
  }

  static double? _parseDouble(dynamic value) {
    if (value == null) return null;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) return double.tryParse(value);
    return null;
  }

  /// Convert to PropertyCardModel for guest favorites storage
  PropertyCardModel toPropertyCardModel() {
    return PropertyCardModel(
      id: id.toString(),
      title: title,
      address: address,
      location: region,
      region: region,
      city: city,
      subRegion: subRegion ?? '',
      price: forWhat == 'for_sale' ? (salePrice ?? 0) : (rentPrice ?? 0),
      propertyType: propertyType?.name ?? '',
      listingType: forWhat,
      bedrooms: specs?.bedrooms ?? 0,
      bathrooms: specs?.bathrooms ?? 0,
      area: specs?.area ?? 0,
      imageUrl: primaryImage,
      agencyLogo: owner?.image ?? '',
      agencyName: owner?.name ?? '',
      isFeatured: priority == 'featured',
      isFav: isFav,
      currency: currency,
      salePrice: salePrice,
      rentPrice: rentPrice,
    );
  }

  // Dummy data for testing
  static PropertyDetailsModel dummy() {
    return PropertyDetailsModel(
      id: 18,
      listingNumber: "PROP-249365",
      slug: "luxury-apartment-in-nasr-city-with-modern-amenities",
      priority: "featured",
      address: "123 Makram Ebeid Street, Nasr City, Cairo, Egypt",
      forWhat: "for_both",
      rentPrice: 25000,
      salePrice: 8500000,
      currency: "ج.م",
      views: 2,
      acceptance: "1",
      onSite: "yes",
      rentDuration: "شهرياً",
      calcRoi: "yes",
      roi: 0.294117647058819986494171416779863648116588592529296875,
      forRentPriceRoi: 30000,
      salePriceRoi: 9000000,
      video: "https://www.youtube.com/watch?v=dQw4w9WgXcQ",
      location: "<iframe src=\"https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3453.123456789!2d31.123456!3d30.123456!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x0%3A0x0!2zMzDCsDA3JzI0LjQiTiAzMcKwMDcnMjQuNCJF!5e0!3m2!1sen!2seg!4v1234567890123!5m2!1sen!2seg\" width=\"100%\" height=\"300\" style=\"border:0;\" allowfullscreen=\"\" loading=\"lazy\" referrerpolicy=\"no-referrer-when-downgrade\"></iframe>",
      createdDate: "2025-11-12",
      createdTime: "12:52:27",
      isFav: false,
      title: "شقة فاخرة في مدينة نصر مع وسائل الراحة الحديثة",
      primaryImage: "https://newdashboard.amtalek.com/public/images/properties/691466eb7619f_1762944747.png",
      country: "Egypt",
      city: "cairo",
      region: "Nasr City",
      subRegion: "macrame ebeid",
      sliders: [
        PropertySlider(
          id: 52,
          propertyId: 18,
          type: "slider",
          image: "https://newdashboard.amtalek.com/public/images/properties/691466eb84028_1762944747.png",
        ),
        PropertySlider(
          id: 53,
          propertyId: 18,
          type: "slider",
          image: "https://newdashboard.amtalek.com/public/images/properties/691466eb84fc9_1762944747.png",
        ),
        PropertySlider(
          id: 54,
          propertyId: 18,
          type: "slider",
          image: "https://newdashboard.amtalek.com/public/images/properties/691466eb85fad_1762944747.png",
        ),
      ],
      owner: PropertyOwner(
        id: 1,
        name: "أحمد محمد",
        email: "ahmed@amtalek.com",
        phone: "+20 123 456 7890",
        whatsapp: "+20 123 456 7890",
        image: "https://newdashboard.amtalek.com/public/images/properties/691466eb84028_1762944747.png",
        role: "وكيل عقاري",
      ),
      imagesCount: 3,
      description: "شقة فاخرة في قلب مدينة نصر، تتميز بتصميم عصري وموقع استراتيجي. الشقة مجهزة بالكامل بأحدث التقنيات والتشطيبات الفاخرة. تطل على منظر رائع للمدينة وقريبة من جميع الخدمات والمرافق الحيوية.",
      features: [
        PropertyFeature(icon: "parking", title: "موقف سيارات", value: "2"),
        PropertyFeature(icon: "pool", title: "حمام سباحة", value: "نعم"),
        PropertyFeature(icon: "gym", title: "صالة رياضية", value: "نعم"),
        PropertyFeature(icon: "security", title: "أمن وحراسة", value: "24/7"),
        PropertyFeature(icon: "elevator", title: "مصعد", value: "2"),
        PropertyFeature(icon: "garden", title: "حديقة", value: "نعم"),
      ],
      specs: PropertySpecs(
        bedrooms: 3,
        bathrooms: 2,
        area: 180,
        floor: 5,
        furnished: "نعم",
        propertyType: "شقة",
        finishingLevel: "سوبر لوكس",
        finishingType: "بورسلين",
      ),
    );
  }
}

class PropertySlider {
  final int id;
  final int propertyId;
  final String type;
  final String image;

  PropertySlider({
    required this.id,
    required this.propertyId,
    required this.type,
    required this.image,
  });

  factory PropertySlider.fromJson(Map<String, dynamic> json) {
    return PropertySlider(
      id: json['id'] ?? 0,
      propertyId: json['property_id'] ?? 0,
      type: json['type'] ?? 'slider',
      image: json['image'] ?? '',
    );
  }

  static List<PropertySlider> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => PropertySlider.fromJson(json)).toList();
  }
}

class PropertyOwner {
  final int id;
  final String name;
  final String email;
  final String phone;
  final String whatsapp;
  final String image;
  final String role;
  final bool isFav;
  final String vendorType;
  final String companySlug;
  final String? bio;
  final String hasPackage;
  final String? map;

  PropertyOwner({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.whatsapp,
    required this.image,
    required this.role,
    this.isFav = false,
    this.vendorType = 'broker',
    this.companySlug = '',
    this.bio,
    this.hasPackage = 'no',
    this.map,
  });

  factory PropertyOwner.fromJson(Map<String, dynamic> json) {
    return PropertyOwner(
      id: json['id'] ?? 0,
      name: json['company_name'] ?? '',
      email: json['company_email'] ?? '',
      phone: json['company_phone'] ?? '',
      whatsapp: json['company_phone'] ?? '',
      image: json['logo'] ?? '',
      role: json['vendor_type'] ?? 'broker',
      isFav: json['is_fav'] ?? false,
      vendorType: json['vendor_type'] ?? 'broker',
      companySlug: json['company_slug'] ?? '',
      bio: json['bio'],
      hasPackage: json['has_package'] ?? 'no',
      map: json['map'],
    );
  }
}

class PropertyFeature {
  final String icon;
  final String title;
  final String value;

  PropertyFeature({
    required this.icon,
    required this.title,
    required this.value,
  });
}

class PropertySpecs {
  final int bedrooms;
  final int bathrooms;
  final double area;
  final int floor;
  final String furnished;
  final String propertyType;
  final String finishingLevel;
  final String finishingType;

  PropertySpecs({
    required this.bedrooms,
    required this.bathrooms,
    required this.area,
    required this.floor,
    required this.furnished,
    required this.propertyType,
    required this.finishingLevel,
    required this.finishingType,
  });
}

/// Property input from /property/{id}/inputs endpoint
class PropertyInput {
  final int id;
  final String key;
  final String value;

  PropertyInput({
    required this.id,
    required this.key,
    required this.value,
  });

  factory PropertyInput.fromJson(Map<String, dynamic> json) {
    return PropertyInput(
      id: json['id'] ?? 0,
      key: json['key'] ?? '',
      value: json['value']?.toString() ?? '',
    );
  }

  static List<PropertyInput> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => PropertyInput.fromJson(json)).toList();
  }
}

/// Property amenity from /property/{id}/specs endpoint
class PropertyAmenity {
  final int id;
  final String name;
  final String image;

  PropertyAmenity({
    required this.id,
    required this.name,
    required this.image,
  });

  factory PropertyAmenity.fromJson(Map<String, dynamic> json) {
    return PropertyAmenity(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      image: json['image'] ?? '',
    );
  }

  static List<PropertyAmenity> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => PropertyAmenity.fromJson(json)).toList();
  }
}

/// Property category from /property/{id}/specs endpoint
class PropertyCategory {
  final int id;
  final String name;
  final String slug;
  final String image;
  final int propertiesCount;
  final String purpose;

  PropertyCategory({
    required this.id,
    required this.name,
    required this.slug,
    required this.image,
    required this.propertiesCount,
    required this.purpose,
  });

  factory PropertyCategory.fromJson(Map<String, dynamic> json) {
    return PropertyCategory(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      slug: json['slug'] ?? '',
      image: json['image'] ?? '',
      propertiesCount: json['properties_count'] ?? 0,
      purpose: json['purpose'] ?? '',
    );
  }
}

/// Property type from /property/{id}/specs endpoint
class PropertyType {
  final int id;
  final String type;
  final String name;
  final String slug;
  final String image;
  final int propertiesCount;
  final String category;

  PropertyType({
    required this.id,
    required this.type,
    required this.name,
    required this.slug,
    required this.image,
    required this.propertiesCount,
    required this.category,
  });

  factory PropertyType.fromJson(Map<String, dynamic> json) {
    return PropertyType(
      id: json['id'] ?? 0,
      type: json['type'] ?? '',
      name: json['name'] ?? '',
      slug: json['slug'] ?? '',
      image: json['image'] ?? '',
      propertiesCount: json['properties_count'] ?? 0,
      category: json['category'] ?? '',
    );
  }
}

/// Property autocad from /property/{id}/specs endpoint
class PropertyAutocad {
  final int id;
  final String image;

  PropertyAutocad({
    required this.id,
    required this.image,
  });

  factory PropertyAutocad.fromJson(Map<String, dynamic> json) {
    return PropertyAutocad(
      id: json['id'] ?? 0,
      image: json['image'] ?? '',
    );
  }

  static List<PropertyAutocad> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => PropertyAutocad.fromJson(json)).toList();
  }
}
