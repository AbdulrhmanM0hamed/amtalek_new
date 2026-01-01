import 'country_model.dart';

class CountriesResponse {
  final List<CountryModel> countries;
  final PaginationMeta meta;

  const CountriesResponse({
    required this.countries,
    required this.meta,
  });

  factory CountriesResponse.fromJson(Map<String, dynamic> json) {
    final data = json['data'] as Map<String, dynamic>?;
    final countriesList = data?['data'] as List<dynamic>? ?? [];
    final metaJson = data?['meta'] as Map<String, dynamic>? ?? {};

    return CountriesResponse(
      countries: countriesList
          .map((e) => CountryModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      meta: PaginationMeta.fromJson(metaJson),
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
      currentPage: json['current_page'] as int? ?? 1,
      lastPage: json['last_page'] as int? ?? 1,
      total: json['total'] as int? ?? 0,
      perPage: json['per_page'] as int? ?? 10,
    );
  }

  bool get hasMore => currentPage < lastPage;
}
