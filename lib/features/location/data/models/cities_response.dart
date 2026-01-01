import 'city_model.dart';
import 'countries_response.dart';

class CitiesResponse {
  final List<CityModel> cities;
  final PaginationMeta meta;

  const CitiesResponse({
    required this.cities,
    required this.meta,
  });

  factory CitiesResponse.fromJson(Map<String, dynamic> json) {
    final data = json['data'] as Map<String, dynamic>?;
    final citiesList = data?['data'] as List<dynamic>? ?? [];
    final metaJson = data?['meta'] as Map<String, dynamic>? ?? {};

    return CitiesResponse(
      cities: citiesList
          .map((e) => CityModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      meta: PaginationMeta.fromJson(metaJson),
    );
  }
}
