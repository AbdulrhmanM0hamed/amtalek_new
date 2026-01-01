/// Model for favourite vendor from API
class FavouriteVendorModel {
  final int id;
  final bool isFav;
  final String vendorType;
  final String companyName;
  final String companySlug;
  final String companyEmail;
  final String companyPhone;
  final String logo;
  final String bio;
  final String hasPackage;
  final String createdDate;
  final String createdTime;
  final bool isFavorite;

  const FavouriteVendorModel({
    required this.id,
    required this.isFav,
    required this.vendorType,
    required this.companyName,
    required this.companySlug,
    required this.companyEmail,
    required this.companyPhone,
    required this.logo,
    required this.bio,
    required this.hasPackage,
    required this.createdDate,
    required this.createdTime,
    required this.isFavorite,
  });

  factory FavouriteVendorModel.fromJson(Map<String, dynamic> json) {
    return FavouriteVendorModel(
      id: json['id'] ?? 0,
      isFav: json['is_fav'] ?? false,
      vendorType: json['vendor_type'] ?? '',
      companyName: json['company_name'] ?? '',
      companySlug: json['company_slug'] ?? '',
      companyEmail: json['company_email'] ?? '',
      companyPhone: json['company_phone'] ?? '',
      logo: json['logo'] ?? '',
      bio: json['bio'] ?? '',
      hasPackage: json['has_package'] ?? 'no',
      createdDate: json['created_date'] ?? '',
      createdTime: json['created_time'] ?? '',
      isFavorite: json['is_fav'] ?? false,
    );
  }

  bool get isPremium => hasPackage == 'yes';
  bool get isBroker => vendorType == 'broker';
  bool get isDeveloper => vendorType == 'developer';
}
