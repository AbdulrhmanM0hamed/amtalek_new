/// Model for a single package addon
class PackageAddon {
  final int id;
  final String title;
  final String quantity;

  const PackageAddon({
    required this.id,
    required this.title,
    required this.quantity,
  });

  factory PackageAddon.fromJson(Map<String, dynamic> json) {
    return PackageAddon(
      id: json['id'] as int,
      title: json['title'] as String? ?? '',
      quantity: json['quantity']?.toString() ?? '0',
    );
  }

  int get quantityInt => int.tryParse(quantity) ?? 0;
  bool get isUnlimited => quantity.toLowerCase() == 'unlimited';
  bool get hasQuantity => quantityInt > 0 || isUnlimited;
}

/// Model for a single package
class PackageModel {
  final int id;
  final String name;
  final String subTitle;
  final String priceType;
  final int arrange;
  final List<PackageAddon> addons;
  final String priceMonthly;
  final String priceYearly;
  final String featuredPackage;
  final String type;
  final String createdDate;
  final String createdTime;

  const PackageModel({
    required this.id,
    required this.name,
    required this.subTitle,
    required this.priceType,
    required this.arrange,
    required this.addons,
    required this.priceMonthly,
    required this.priceYearly,
    required this.featuredPackage,
    required this.type,
    required this.createdDate,
    required this.createdTime,
  });

  factory PackageModel.fromJson(Map<String, dynamic> json) {
    return PackageModel(
      id: json['id'] as int,
      name: json['name'] as String? ?? '',
      subTitle: json['sub_title'] as String? ?? '',
      priceType: json['price_type'] as String? ?? 'payed',
      arrange: json['arrange'] as int? ?? 0,
      addons: (json['addons'] as List<dynamic>?)
              ?.map((e) => PackageAddon.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      priceMonthly: json['price_monthly']?.toString() ?? '0',
      priceYearly: json['price_yearly']?.toString() ?? '0',
      featuredPackage: json['featured_package'] as String? ?? 'no',
      type: json['type'] as String? ?? '',
      createdDate: json['created_date'] as String? ?? '',
      createdTime: json['created_time'] as String? ?? '',
    );
  }

  bool get isFree => priceType == 'free';
  bool get isFeatured => featuredPackage == 'yes';
  bool get isBasic => name.toLowerCase().contains('basic') || name.toLowerCase().contains('أساسي');
  bool get isPro => name.toLowerCase().contains('pro') || name.toLowerCase().contains('محترف');
  double get monthlyPrice => double.tryParse(priceMonthly) ?? 0;
  double get yearlyPrice => double.tryParse(priceYearly) ?? 0;
  
  /// Calculate savings percentage for yearly vs monthly
  double get yearlySavingsPercent {
    if (monthlyPrice <= 0) return 0;
    final monthlyTotal = monthlyPrice * 12;
    if (monthlyTotal <= 0) return 0;
    return ((monthlyTotal - yearlyPrice) / monthlyTotal * 100).clamp(0, 100);
  }
}
