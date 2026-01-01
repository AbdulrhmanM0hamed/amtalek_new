import 'package:amtalek_new/features/profile/data/models/favourite_vendor_model.dart';
import 'package:amtalek_new/features/profile/data/models/pagination_meta.dart';

class FavouriteVendorsResponse {
  final List<FavouriteVendorModel> vendors;
  final PaginationMeta meta;

  FavouriteVendorsResponse({required this.vendors, required this.meta});

  factory FavouriteVendorsResponse.fromJson(Map<String, dynamic> json) {
    var outerDataNode = json['data'];

    if (outerDataNode is List) {
      return FavouriteVendorsResponse(
        vendors: outerDataNode
            .map((e) => FavouriteVendorModel.fromJson(e))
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
    var innerDataNode = outerData?['data'];
    
    if (innerDataNode is List) {
      final metaData = outerData?['meta'] as Map<String, dynamic>?;
      return FavouriteVendorsResponse(
        vendors: innerDataNode
            .map((e) => FavouriteVendorModel.fromJson(e))
            .toList(),
        meta: metaData != null
            ? PaginationMeta.fromJson(metaData)
            : PaginationMeta(currentPage: 1, lastPage: 1, total: innerDataNode.length, perPage: 10),
      );
    }

    final innerData = innerDataNode as Map<String, dynamic>?;
    final vendorsData = innerData?['data'] as List?;
    final metaData = innerData?['meta'] as Map<String, dynamic>?;

    return FavouriteVendorsResponse(
      vendors: vendorsData
              ?.map((vendor) => FavouriteVendorModel.fromJson(vendor))
              .toList() ??
          [],
      meta: metaData != null
          ? PaginationMeta.fromJson(metaData)
          : PaginationMeta(currentPage: 1, lastPage: 1, total: 0, perPage: 10),
    );
  }
}
