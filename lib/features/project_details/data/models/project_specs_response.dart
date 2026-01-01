/// Response model for project specs API: /project/{id}/specs
class ProjectSpecsResponse {
  final int status;
  final String message;
  final ProjectSpecsData data;

  const ProjectSpecsResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory ProjectSpecsResponse.fromJson(Map<String, dynamic> json) {
    return ProjectSpecsResponse(
      status: json['status'] as int? ?? 0,
      message: json['message'] as String? ?? '',
      data: ProjectSpecsData.fromJson(
        json['data'] is Map<String, dynamic> ? json['data'] : {},
      ),
    );
  }

  bool get isSuccess => status == 1;
}

class ProjectSpecsData {
  final List<MasterPlanImage> masterPlan;
  final List<ProjectAmenity> amenities;
  final List<PaymentPlan> paymentPlans;
  final ProjectSpecsCompanyData companyData;

  const ProjectSpecsData({
    required this.masterPlan,
    required this.amenities,
    required this.paymentPlans,
    required this.companyData,
  });

  factory ProjectSpecsData.fromJson(Map<String, dynamic> json) {
    return ProjectSpecsData(
      masterPlan: (json['master_plan'] as List<dynamic>?)
              ?.map((e) => MasterPlanImage.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      amenities: (json['amenities'] as List<dynamic>?)
              ?.map((e) => ProjectAmenity.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      paymentPlans: (json['payment_plans'] as List<dynamic>?)
              ?.map((e) => PaymentPlan.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      companyData: ProjectSpecsCompanyData.fromJson(
        json['company_data'] is Map<String, dynamic> ? json['company_data'] : {},
      ),
    );
  }
}

class MasterPlanImage {
  final int id;
  final String image;

  const MasterPlanImage({
    required this.id,
    required this.image,
  });

  factory MasterPlanImage.fromJson(Map<String, dynamic> json) {
    return MasterPlanImage(
      id: json['id'] as int? ?? 0,
      image: json['image'] as String? ?? '',
    );
  }
}

class ProjectAmenity {
  final int id;
  final String image;
  final String name;

  const ProjectAmenity({
    required this.id,
    required this.image,
    required this.name,
  });

  factory ProjectAmenity.fromJson(Map<String, dynamic> json) {
    return ProjectAmenity(
      id: json['id'] as int? ?? 0,
      image: json['image'] as String? ?? '',
      name: json['name'] as String? ?? '',
    );
  }
}

class PaymentPlan {
  final int id;
  final String downPayment;
  final String installmentYearsNumber;

  const PaymentPlan({
    required this.id,
    required this.downPayment,
    required this.installmentYearsNumber,
  });

  factory PaymentPlan.fromJson(Map<String, dynamic> json) {
    return PaymentPlan(
      id: json['id'] as int? ?? 0,
      downPayment: json['down_payment'] as String? ?? '0',
      installmentYearsNumber: json['installment_years_number'] as String? ?? '0',
    );
  }

  double get downPaymentPercentage => double.tryParse(downPayment) ?? 0;
  int get years => int.tryParse(installmentYearsNumber) ?? 0;
}

class ProjectSpecsCompanyData {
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
  final String? map;
  final String createdDate;
  final String createdTime;

  const ProjectSpecsCompanyData({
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
    this.map,
    required this.createdDate,
    required this.createdTime,
  });

  factory ProjectSpecsCompanyData.fromJson(Map<String, dynamic> json) {
    return ProjectSpecsCompanyData(
      id: json['id'] as int? ?? 0,
      isFav: json['is_fav'] as bool? ?? false,
      vendorType: json['vendor_type'] as String? ?? '',
      companyName: json['company_name'] as String? ?? '',
      companySlug: json['company_slug'] as String? ?? '',
      companyEmail: json['company_email'] as String? ?? '',
      companyPhone: json['company_phone'] as String? ?? '',
      logo: json['logo'] as String? ?? '',
      bio: json['bio'] as String? ?? '',
      hasPackage: json['has_package'] as String? ?? 'no',
      map: json['map'] as String?,
      createdDate: json['created_date'] as String? ?? '',
      createdTime: json['created_time'] as String? ?? '',
    );
  }

  bool get isPremium => hasPackage == 'yes';
}
