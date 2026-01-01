class Agent {
  final int id;
  final String vendorType;
  final String companyName;
  final String? companyPhone;
  final String? companyEmail;
  final String slug;
  final String logo;
  final String? bio;
  final double? rate;
  final String hasPackage;
  final AgentCounters counters;
  final bool isFavorite;

  const Agent({
    required this.id,
    required this.vendorType,
    required this.companyName,
    this.companyPhone,
    this.companyEmail,
    required this.slug,
    required this.logo,
    this.bio,
    this.rate,
    required this.hasPackage,
    required this.counters,
    required this.isFavorite,
  });

  factory Agent.fromJson(Map<String, dynamic> json) {
    // Check if this is a user profile (company = null means user)
    final bool isUserProfile = json['company'] == null && 
                               json['vendor_type'] == null;
    
    // Handle counters - may be null for user profiles
    AgentCounters counters;
    if (json['counters'] != null) {
      counters = AgentCounters.fromJson(json['counters'] as Map<String, dynamic>);
    } else {
      // Default counters for user profiles
      counters = const AgentCounters(
        allProperties: 0,
        forSaleProperties: 0,
        forRentProperties: 0,
        allProjects: 0,
        allJobs: 0,
      );
    }

    return Agent(
      id: json['id'] as int,
      // vendor_type may be null for user profiles - default to "user"
      vendorType: isUserProfile ? 'user' : (json['vendor_type'] as String? ?? 'broker'),
      companyName: json['company_name'] as String? ?? '',
      // company_phone may be null, also check for phone field
      companyPhone: json['company_phone'] as String? ?? json['phone'] as String?,
      // company_email may be null, also check for email field
      companyEmail: json['company_email'] as String? ?? json['email'] as String?,
      // slug may be null for user profiles - default to empty or company_slug
      slug: json['slug'] as String? ?? json['company_slug'] as String? ?? '',
      logo: json['logo'] as String? ?? '', 
      // bio may be in different fields
      bio: json['bio'] as String? ?? json['bio_en'] as String?,
      rate: json['rate'] != null ? (json['rate'] as num).toDouble() : null,
      hasPackage: json['has_package'] as String? ?? 'no',
      counters: counters,
      // is_fav may be null for user profiles - default to false
      isFavorite: json['is_fav'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'vendor_type': vendorType,
      'company_name': companyName,
      'company_phone': companyPhone,
      'company_email': companyEmail,
      'slug': slug,
      'logo': logo,
      'bio': bio,
      'rate': rate,
      'has_package': hasPackage,
      'counters': counters.toJson(),
      'is_fav': isFavorite,
    };
  }

  // Helper getters
  bool get isPremium => hasPackage == 'yes';
  bool get isBroker => vendorType == 'broker';
  bool get isDeveloper => vendorType == 'developer';
  bool get isUser => vendorType == 'user';
}

class AgentCounters {
  final int allProperties;
  final int forSaleProperties;
  final int forRentProperties;
  final int allProjects;
  final int allJobs;

  const AgentCounters({
    required this.allProperties,
    required this.forSaleProperties,
    required this.forRentProperties,
    required this.allProjects,
    required this.allJobs,
  });

  factory AgentCounters.fromJson(Map<String, dynamic> json) {
    return AgentCounters(
      allProperties: json['all_properties'] as int,
      forSaleProperties: json['for_sale_properties'] as int,
      forRentProperties: json['for_rent_properties'] as int,
      allProjects: json['all_projects'] as int,
      allJobs: json['all_jobs'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'all_properties': allProperties,
      'for_sale_properties': forSaleProperties,
      'for_rent_properties': forRentProperties,
      'all_projects': allProjects,
      'all_jobs': allJobs,
    };
  }
}
