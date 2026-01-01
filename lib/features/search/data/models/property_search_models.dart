import '../../../../core/models/property_card_model.dart';
import 'search_filter_models.dart';

/// Response model for /search-properties endpoint
class PropertySearchResponse {
  final int status;
  final String message;
  final PropertySearchData data;

  PropertySearchResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory PropertySearchResponse.fromJson(Map<String, dynamic> json) {
    return PropertySearchResponse(
      status: json['status'] ?? 0,
      message: json['message'] ?? '',
      data: PropertySearchData.fromJson(json['data'] ?? {}),
    );
  }
}

class PropertySearchData {
  final PropertySearchStatistics statistics;
  final List<PropertyCardModel> properties;
  final PropertySearchMeta? meta;

  PropertySearchData({
    required this.statistics,
    required this.properties,
    this.meta,
  });

  factory PropertySearchData.fromJson(Map<String, dynamic> json) {
    // Parse statistics
    final statsJson = json['statistics'] as Map<String, dynamic>? ?? {};
    
    // Parse search_result
    final searchResult = json['search_result'] as Map<String, dynamic>? ?? {};
    final dataList = searchResult['data'] as List<dynamic>? ?? [];
    final metaJson = searchResult['meta'] as Map<String, dynamic>?;
    
    return PropertySearchData(
      statistics: PropertySearchStatistics.fromJson(statsJson),
      properties: dataList
          .map((item) => PropertyCardModel.fromJson(item as Map<String, dynamic>))
          .toList(),
      meta: metaJson != null ? PropertySearchMeta.fromJson(metaJson) : null,
    );
  }
}

class PropertySearchStatistics {
  final int featuredCount;
  final int normalCount;
  final int totalCount;

  PropertySearchStatistics({
    required this.featuredCount,
    required this.normalCount,
    required this.totalCount,
  });

  factory PropertySearchStatistics.fromJson(Map<String, dynamic> json) {
    return PropertySearchStatistics(
      featuredCount: json['featured_count'] ?? 0,
      normalCount: json['normal_count'] ?? 0,
      totalCount: json['total_count'] ?? 0,
    );
  }
}

class PropertySearchMeta {
  final int currentPage;
  final int lastPage;
  final int perPage;
  final int total;

  PropertySearchMeta({
    required this.currentPage,
    required this.lastPage,
    required this.perPage,
    required this.total,
  });

  factory PropertySearchMeta.fromJson(Map<String, dynamic> json) {
    return PropertySearchMeta(
      currentPage: json['current_page'] ?? 1,
      lastPage: json['last_page'] ?? 1,
      perPage: json['per_page'] ?? 10,
      total: json['total'] ?? 0,
    );
  }

  bool get hasMorePages => currentPage < lastPage;
}


/// Extension to convert filter metas to PropertySearchMeta
extension PropertyTypesMetaExtension on PropertyTypesMeta {
  PropertySearchMeta toSearchMeta() {
    return PropertySearchMeta(
      currentPage: currentPage,
      lastPage: lastPage,
      perPage: perPage,
      total: total,
    );
  }
}

extension RegionsMetaExtension on RegionsMeta {
  PropertySearchMeta toSearchMeta() {
    return PropertySearchMeta(
      currentPage: currentPage,
      lastPage: lastPage,
      perPage: perPage,
      total: total,
    );
  }
}

extension AmenitiesMetaExtension on AmenitiesMeta {
  PropertySearchMeta toSearchMeta() {
    return PropertySearchMeta(
      currentPage: currentPage,
      lastPage: lastPage,
      perPage: perPage,
      total: total,
    );
  }
}
