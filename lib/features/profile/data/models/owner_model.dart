class OwnerModel {
  final int id;
  final String companyName;
  final String hasPackage;
  final String logo;

  OwnerModel({
    required this.id,
    required this.companyName,
    required this.hasPackage,
    required this.logo,
  });

  factory OwnerModel.fromJson(Map<String, dynamic> json) {
    return OwnerModel(
      id: json['id'] ?? 0,
      companyName: json['company_name'] ?? '',
      hasPackage: json['has_package'] ?? 'no',
      logo: json['logo'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'company_name': companyName,
      'has_package': hasPackage,
      'logo': logo,
    };
  }
}
