/// Model for the current package API response
class CurrentPackageResponse {
  final int status;
  final String message;
  final List<CurrentPackageModel> data;

  CurrentPackageResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory CurrentPackageResponse.fromJson(Map<String, dynamic> json) {
    final dataList = json['data'] as List<dynamic>? ?? [];
    return CurrentPackageResponse(
      status: json['status'] as int? ?? 0,
      message: json['message'] as String? ?? '',
      data: dataList
          .map((e) => CurrentPackageModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  bool get hasPackage => data.isNotEmpty;
  CurrentPackageModel? get currentPackage => hasPackage ? data.first : null;
}

/// Main package model
class CurrentPackageModel {
  final int id;
  final String orderNumber;
  final String actorType;
  final ActorData actorData;
  final String actualPayment;
  final String status;
  final String startAt;
  final String paymentType;
  final String validUntil;
  final PackageInfo packageInfo;
  final List<PackageUsageDetail> packageUsageDetails;

  CurrentPackageModel({
    required this.id,
    required this.orderNumber,
    required this.actorType,
    required this.actorData,
    required this.actualPayment,
    required this.status,
    required this.startAt,
    required this.paymentType,
    required this.validUntil,
    required this.packageInfo,
    required this.packageUsageDetails,
  });

  factory CurrentPackageModel.fromJson(Map<String, dynamic> json) {
    final usageList = json['package_usage_details'] as List<dynamic>? ?? [];
    return CurrentPackageModel(
      id: json['id'] as int? ?? 0,
      orderNumber: json['order_number'] as String? ?? '',
      actorType: json['actor_type'] as String? ?? '',
      actorData: ActorData.fromJson(
        json['actor_data'] as Map<String, dynamic>? ?? {},
      ),
      actualPayment: json['actual_payment'] as String? ?? '0',
      status: json['status'] as String? ?? '',
      startAt: json['start_at'] as String? ?? '',
      paymentType: json['payment_type'] as String? ?? '',
      validUntil: json['valid_until'] as String? ?? '',
      packageInfo: PackageInfo.fromJson(
        json['package_info'] as Map<String, dynamic>? ?? {},
      ),
      packageUsageDetails: usageList
          .map((e) => PackageUsageDetail.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  /// Calculate remaining days until package expires
  int get remainingDays {
    try {
      final validDate = DateTime.parse(validUntil);
      final now = DateTime.now();
      return validDate.difference(now).inDays;
    } catch (_) {
      return 0;
    }
  }

  /// Check if package is expired
  bool get isExpired => remainingDays < 0;

  /// Check if package is about to expire (less than 7 days)
  bool get isAboutToExpire => remainingDays >= 0 && remainingDays <= 7;
}

/// Actor data model
class ActorData {
  final int id;
  final String companyName;
  final String email;
  final String hasPackage;
  final String logo;

  ActorData({
    required this.id,
    required this.companyName,
    required this.email,
    required this.hasPackage,
    required this.logo,
  });

  factory ActorData.fromJson(Map<String, dynamic> json) {
    return ActorData(
      id: json['id'] as int? ?? 0,
      companyName: json['company_name'] as String? ?? '',
      email: json['email'] as String? ?? '',
      hasPackage: json['has_package'] as String? ?? 'no',
      logo: json['logo'] as String? ?? '',
    );
  }
}

/// Package info model
class PackageInfo {
  final int id;
  final String nameEn;
  final String nameAr;
  final String name;
  final String subTitleEn;
  final String subTitleAr;
  final String subTitle;
  final int arrange;
  final String priceType;
  final List<PackageAddon> addons;
  final String priceMonthly;
  final String priceYearly;
  final String featuredPackage;
  final String type;
  final String createdDate;

  PackageInfo({
    required this.id,
    required this.nameEn,
    required this.nameAr,
    required this.name,
    required this.subTitleEn,
    required this.subTitleAr,
    required this.subTitle,
    required this.arrange,
    required this.priceType,
    required this.addons,
    required this.priceMonthly,
    required this.priceYearly,
    required this.featuredPackage,
    required this.type,
    required this.createdDate,
  });

  factory PackageInfo.fromJson(Map<String, dynamic> json) {
    final addonsList = json['addons'] as List<dynamic>? ?? [];
    return PackageInfo(
      id: json['id'] as int? ?? 0,
      nameEn: json['name_en'] as String? ?? '',
      nameAr: json['name_ar'] as String? ?? '',
      name: json['name'] as String? ?? '',
      subTitleEn: json['sub_title_en'] as String? ?? '',
      subTitleAr: json['sub_title_ar'] as String? ?? '',
      subTitle: json['sub_title'] as String? ?? '',
      arrange: json['arrange'] as int? ?? 0,
      priceType: json['price_type'] as String? ?? '',
      addons: addonsList
          .map((e) => PackageAddon.fromJson(e as Map<String, dynamic>))
          .toList(),
      priceMonthly: json['price_monthly'] as String? ?? '0',
      priceYearly: json['price_yearly'] as String? ?? '0',
      featuredPackage: json['featured_package'] as String? ?? 'no',
      type: json['type'] as String? ?? '',
      createdDate: json['created_date'] as String? ?? '',
    );
  }

  bool get isFeatured => featuredPackage == 'yes';
  bool get isPaid => priceType == 'payed';
}

/// Package addon model
class PackageAddon {
  final int id;
  final String titleEn;
  final String titleAr;
  final String title;
  final String monthlyPrice;
  final String quantity;
  final int used;

  PackageAddon({
    required this.id,
    required this.titleEn,
    required this.titleAr,
    required this.title,
    required this.monthlyPrice,
    required this.quantity,
    required this.used,
  });

  factory PackageAddon.fromJson(Map<String, dynamic> json) {
    return PackageAddon(
      id: json['id'] as int? ?? 0,
      titleEn: json['title_en'] as String? ?? '',
      titleAr: json['title_ar'] as String? ?? '',
      title: json['title'] as String? ?? '',
      monthlyPrice: json['monthly_price'] as String? ?? '0',
      quantity: json['quantity'] as String? ?? '0',
      used: json['used'] as int? ?? 0,
    );
  }

  int get quantityInt => int.tryParse(quantity) ?? 0;
}

/// Package usage detail model - for displaying progress bars
class PackageUsageDetail {
  final String titleEn;
  final String titleAr;
  final String title;
  final dynamic quantity;
  final int usage;

  PackageUsageDetail({
    required this.titleEn,
    required this.titleAr,
    required this.title,
    required this.quantity,
    required this.usage,
  });

  factory PackageUsageDetail.fromJson(Map<String, dynamic> json) {
    // Handle usage which can be String or int
    int usageValue = 0;
    final rawUsage = json['usage'];
    if (rawUsage is int) {
      usageValue = rawUsage;
    } else if (rawUsage is String) {
      usageValue = int.tryParse(rawUsage) ?? 0;
    }
    
    return PackageUsageDetail(
      titleEn: json['title_en'] as String? ?? '',
      titleAr: json['title_ar'] as String? ?? '',
      title: json['title'] as String? ?? '',
      quantity: json['quantity'],
      usage: usageValue,
    );
  }

  /// Get quantity as integer
  int get quantityInt {
    if (quantity is int) return quantity;
    if (quantity is String) return int.tryParse(quantity) ?? 0;
    return 0;
  }

  /// Get remaining quota
  int get remaining => quantityInt - usage;

  /// Get usage percentage (0.0 to 1.0)
  double get usagePercentage {
    if (quantityInt <= 0) return 0.0;
    return (usage / quantityInt).clamp(0.0, 1.0);
  }

  /// Check if quota is exhausted
  bool get isExhausted => quantityInt > 0 && usage >= quantityInt;

  /// Check if quota is running low (>80% used)
  bool get isRunningLow => quantityInt > 0 && usagePercentage >= 0.8;

  /// Get localized title based on language code
  String getLocalizedTitle(String languageCode) {
    if (languageCode == 'ar' && titleAr.isNotEmpty) return titleAr;
    if (languageCode == 'en' && titleEn.isNotEmpty) return titleEn;
    return title;
  }
}
