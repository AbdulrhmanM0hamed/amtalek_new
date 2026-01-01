import '../../../agents/data/models/agents.dart';

class CompanyProjectResponse {
  final List<CompanyProject> projects;
  final ProjectMeta meta;

  CompanyProjectResponse({
    required this.projects,
    required this.meta,
  });

  factory CompanyProjectResponse.fromJson(Map<String, dynamic> json) {
    return CompanyProjectResponse(
      projects: (json['data'] as List)
          .map((item) => CompanyProject.fromJson(item))
          .toList(),
      meta: ProjectMeta.fromJson(json['meta']),
    );
  }
}

class CompanyProject {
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
  final Agent companyData;
  final String createdDate;
  final String createdTime;

  CompanyProject({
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

  factory CompanyProject.fromJson(Map<String, dynamic> json) {
    return CompanyProject(
      id: json['id'] ?? 0,
      isFav: json['is_fav'] ?? false,
      listingNumber: json['listing_number'] ?? '',
      name: json['name'] ?? '',
      slug: json['slug'] ?? '',
      primaryImage: json['primary_image'] ?? '',
      views: json['views'] ?? 0,
      developerStartPrice: json['developer_start_price'] ?? '0',
      resaleStartPrice: json['resale_start_price'] ?? '0',
      country: json['country'] ?? '',
      city: json['city'] ?? '',
      region: json['region'] ?? '',
      subRegion: json['sub_region'] ?? '',
      propertiesCount: json['properties_count'] ?? 0,
      companyData: Agent.fromJson(json['company_data']),
      createdDate: json['created_date'] ?? '',
      createdTime: json['created_time'] ?? '',
    );
  }
}

class ProjectMeta {
  final int currentPage;
  final int lastPage;
  final int total;
  final int perPage;

  ProjectMeta({
    required this.currentPage,
    required this.lastPage,
    required this.total,
    required this.perPage,
  });

  factory ProjectMeta.fromJson(Map<String, dynamic> json) {
    return ProjectMeta(
      currentPage: json['current_page'] ?? 1,
      lastPage: json['last_page'] ?? 1,
      total: json['total'] ?? 0,
      perPage: json['per_page'] ?? 10,
    );
  }
}
