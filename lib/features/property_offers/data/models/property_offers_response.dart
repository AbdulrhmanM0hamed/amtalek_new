import '../../../../core/models/property_card_model.dart';

class PropertyOffersResponse {
  final int status;
  final String message;
  final PropertyOffersData data;

  PropertyOffersResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory PropertyOffersResponse.fromJson(Map<String, dynamic> json) {
    return PropertyOffersResponse(
      status: json['status'] ?? 0,
      message: json['message'] ?? '',
      data: PropertyOffersData.fromJson(json['data'] ?? {}),
    );
  }
}

class PropertyOffersData {
  final List<PropertyCardModel> properties;
  final PropertyOffersMeta? meta;

  PropertyOffersData({
    required this.properties,
    this.meta,
  });

  factory PropertyOffersData.fromJson(Map<String, dynamic> json) {
    final dataList = json['data'] as List<dynamic>? ?? [];
    return PropertyOffersData(
      properties: dataList
          .map((item) => PropertyCardModel.fromJson(item as Map<String, dynamic>))
          .toList(),
      meta: json['meta'] != null
          ? PropertyOffersMeta.fromJson(json['meta'] as Map<String, dynamic>)
          : null,
    );
  }
}

class PropertyOffersMeta {
  final int currentPage;
  final int lastPage;
  final int perPage;
  final int total;

  PropertyOffersMeta({
    required this.currentPage,
    required this.lastPage,
    required this.perPage,
    required this.total,
  });

  factory PropertyOffersMeta.fromJson(Map<String, dynamic> json) {
    return PropertyOffersMeta(
      currentPage: json['current_page'] ?? 1,
      lastPage: json['last_page'] ?? 1,
      perPage: json['per_page'] ?? 10,
      total: json['total'] ?? 0,
    );
  }

  bool get hasMorePages => currentPage < lastPage;
}
