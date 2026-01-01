import '../../../../core/models/property_card_model.dart';

/// Response model for project properties API: /project/{id}/properties
class ProjectPropertiesResponse {
  final int status;
  final String message;
  final List<PropertyCardModel> properties;
  final ProjectPropertiesMeta meta;
  final double? minimizedSalePrice;

  const ProjectPropertiesResponse({
    required this.status,
    required this.message,
    required this.properties,
    required this.meta,
    this.minimizedSalePrice,
  });

  factory ProjectPropertiesResponse.fromJson(Map<String, dynamic> json) {
    final data = json['data'] as Map<String, dynamic>? ?? {};
    final propertiesList = data['properties_list'] as Map<String, dynamic>? ?? {};
    final dataList = propertiesList['data'] as List<dynamic>? ?? [];
    final metaJson = propertiesList['meta'] as Map<String, dynamic>? ?? {};
    
    return ProjectPropertiesResponse(
      status: json['status'] as int? ?? 0,
      message: json['message'] as String? ?? '',
      properties: dataList
          .map((e) => PropertyCardModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      meta: ProjectPropertiesMeta.fromJson(metaJson),
      minimizedSalePrice: (data['minimized_sale_price'] as num?)?.toDouble(),
    );
  }

  bool get isSuccess => status == 1;
  bool get hasProperties => properties.isNotEmpty;
  bool get hasMorePages => meta.currentPage < meta.lastPage;
}

class ProjectPropertiesMeta {
  final int currentPage;
  final int lastPage;
  final int total;
  final int perPage;

  const ProjectPropertiesMeta({
    required this.currentPage,
    required this.lastPage,
    required this.total,
    required this.perPage,
  });

  factory ProjectPropertiesMeta.fromJson(Map<String, dynamic> json) {
    return ProjectPropertiesMeta(
      currentPage: json['current_page'] as int? ?? 1,
      lastPage: json['last_page'] as int? ?? 1,
      total: json['total'] as int? ?? 0,
      perPage: json['per_page'] as int? ?? 10,
    );
  }
}
