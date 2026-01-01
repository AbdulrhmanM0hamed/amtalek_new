import 'package:amtalek_new/core/models/property_card_model.dart';
import 'package:amtalek_new/features/profile/data/models/pagination_meta.dart';

class MyPropertiesResponse {
  final List<PropertyCardModel> properties;
  final PaginationMeta meta;

  MyPropertiesResponse({required this.properties, required this.meta});

  factory MyPropertiesResponse.fromJson(Map<String, dynamic> json) {
    var outerDataNode = json['data'];

    // Handle case where data is a List (e.g. empty array or direct list)
    if (outerDataNode is List) {
      return MyPropertiesResponse(
        properties: outerDataNode
            .map((e) => PropertyCardModel.fromJson(e))
            .toList(),
        meta: PaginationMeta(
          currentPage: 1,
          lastPage: 1,
          total: outerDataNode.length,
          perPage: 10,
        ),
      );
    }

    final outerData = outerDataNode as Map<String, dynamic>?;
    // ... rest of logic
    // Check if outerData['data'] is a List (direct list inside data object)
    var innerDataNode = outerData?['data'];
    if (innerDataNode is List) {
      return MyPropertiesResponse(
        properties: innerDataNode
            .map((e) => PropertyCardModel.fromJson(e))
            .toList(),
        meta: PaginationMeta(
          currentPage: 1,
          lastPage: 1,
          total: innerDataNode.length,
          perPage: 10,
        ),
      );
    }

    final innerData = innerDataNode as Map<String, dynamic>?;
    final propertiesData = innerData?['data'] as List?;
    final metaData = innerData?['meta'] as Map<String, dynamic>?;

    return MyPropertiesResponse(
      properties:
          propertiesData
              ?.map((property) => PropertyCardModel.fromJson(property))
              .toList() ??
          [],
      meta: metaData != null
          ? PaginationMeta.fromJson(metaData)
          : PaginationMeta(currentPage: 1, lastPage: 1, total: 0, perPage: 10),
    );
  }
}
