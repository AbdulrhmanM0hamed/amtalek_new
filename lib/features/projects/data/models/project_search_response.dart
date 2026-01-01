/// Response model for project search API
class ProjectSearchResponse {
  final int status;
  final String message;
  final ProjectSearchData data;

  const ProjectSearchResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory ProjectSearchResponse.fromJson(Map<String, dynamic> json) {
    return ProjectSearchResponse(
      status: json['status'] as int? ?? 0,
      message: json['message'] as String? ?? '',
      data: ProjectSearchData.fromJson(
        json['data'] is Map<String, dynamic> ? json['data'] : {},
      ),
    );
  }

  bool get isSuccess => status == 1;
}

class ProjectSearchData {
  final List<SearchProjectItem> projects;
  final ProjectSearchMeta? meta;

  const ProjectSearchData({
    required this.projects,
    this.meta,
  });

  factory ProjectSearchData.fromJson(Map<String, dynamic> json) {
    // API returns projects in 'data' key, not 'projects'
    final dataList = json['data'] as List<dynamic>? ?? [];
    
    return ProjectSearchData(
      projects: dataList
          .map((e) => SearchProjectItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      meta: json['meta'] != null
          ? ProjectSearchMeta.fromJson(json['meta'] as Map<String, dynamic>)
          : null,
    );
  }
}

class SearchProjectItem {
  final int id;
  final bool isFav;
  final String listingNumber;
  final String name;
  final String slug;
  final String primaryImage;
  final int views;
  final String developerStartPrice;
  final String resaleStartPrice;
  final String country;
  final String city;
  final String region;
  final String subRegion;
  final int propertiesCount;
  final SearchProjectCompanyData companyData;
  final String createdDate;
  final String createdTime;

  const SearchProjectItem({
    required this.id,
    required this.isFav,
    required this.listingNumber,
    required this.name,
    required this.slug,
    required this.primaryImage,
    required this.views,
    required this.developerStartPrice,
    required this.resaleStartPrice,
    required this.country,
    required this.city,
    required this.region,
    required this.subRegion,
    required this.propertiesCount,
    required this.companyData,
    required this.createdDate,
    required this.createdTime,
  });

  factory SearchProjectItem.fromJson(Map<String, dynamic> json) {
    return SearchProjectItem(
      id: json['id'] as int? ?? 0,
      isFav: json['is_fav'] as bool? ?? false,
      listingNumber: json['listing_number'] as String? ?? '',
      name: json['name'] as String? ?? '',
      slug: json['slug'] as String? ?? '',
      primaryImage: json['primary_image'] as String? ?? '',
      views: json['views'] as int? ?? 0,
      developerStartPrice: json['developer_start_price'] as String? ?? '0',
      resaleStartPrice: json['resale_start_price'] as String? ?? '0',
      country: json['country'] as String? ?? '',
      city: json['city'] as String? ?? '',
      region: json['region'] as String? ?? '',
      subRegion: json['sub_region'] as String? ?? '',
      propertiesCount: json['properties_count'] as int? ?? 0,
      companyData: SearchProjectCompanyData.fromJson(
        json['company_data'] is Map<String, dynamic> ? json['company_data'] : {},
      ),
      createdDate: json['created_date'] as String? ?? '',
      createdTime: json['created_time'] as String? ?? '',
    );
  }

  double get developerPrice => double.tryParse(developerStartPrice) ?? 0;
  double get resalePrice => double.tryParse(resaleStartPrice) ?? 0;
  double get startingPrice {
    final dev = developerPrice;
    final resale = resalePrice;
    if (dev <= 0) return resale;
    if (resale <= 0) return dev;
    return dev < resale ? dev : resale;
  }
  String get fullLocation => '$region, $city';
}

class SearchProjectCompanyData {
  final int id;
  final String companyName;
  final String logo;

  const SearchProjectCompanyData({
    required this.id,
    required this.companyName,
    required this.logo,
  });

  factory SearchProjectCompanyData.fromJson(Map<String, dynamic> json) {
    return SearchProjectCompanyData(
      id: json['id'] as int? ?? 0,
      companyName: json['company_name'] as String? ?? '',
      logo: json['logo'] as String? ?? '',
    );
  }
}

class ProjectSearchMeta {
  final int currentPage;
  final int lastPage;
  final int perPage;
  final int total;

  const ProjectSearchMeta({
    required this.currentPage,
    required this.lastPage,
    required this.perPage,
    required this.total,
  });

  factory ProjectSearchMeta.fromJson(Map<String, dynamic> json) {
    return ProjectSearchMeta(
      currentPage: json['current_page'] as int? ?? 1,
      lastPage: json['last_page'] as int? ?? 1,
      perPage: json['per_page'] as int? ?? 10,
      total: json['total'] as int? ?? 0,
    );
  }

  bool get hasMorePages => currentPage < lastPage;
}
