import 'agents.dart';

class CompaniesResponse {
  final int status;
  final String message;
  final CompaniesData data;

  const CompaniesResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory CompaniesResponse.fromJson(Map<String, dynamic> json) {
    return CompaniesResponse(
      status: json['status'] as int,
      message: json['message'] as String,
      data: CompaniesData.fromJson(json['data'] as Map<String, dynamic>),
    );
  }
}

class CompaniesData {
  final List<Agent> companies;
  final PaginationMeta meta;

  const CompaniesData({
    required this.companies,
    required this.meta,
  });

  factory CompaniesData.fromJson(Map<String, dynamic> json) {
    return CompaniesData(
      companies: (json['data'] as List<dynamic>)
          .map((item) => Agent.fromJson(item as Map<String, dynamic>))
          .toList(),
      meta: PaginationMeta.fromJson(json['meta'] as Map<String, dynamic>),
    );
  }
}

class PaginationMeta {
  final int currentPage;
  final int lastPage;
  final int total;
  final int perPage;

  const PaginationMeta({
    required this.currentPage,
    required this.lastPage,
    required this.total,
    required this.perPage,
  });

  factory PaginationMeta.fromJson(Map<String, dynamic> json) {
    return PaginationMeta(
      currentPage: json['current_page'] as int,
      lastPage: json['last_page'] as int,
      total: json['total'] as int,
      perPage: json['per_page'] as int,
    );
  }

  bool get hasMore => currentPage < lastPage;
}
