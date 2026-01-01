import 'offer_model.dart';
import 'pagination_meta.dart';

class OffersListResponse {
  final List<OfferModel> offers;
  final PaginationMeta meta;

  OffersListResponse({required this.offers, required this.meta});

  factory OffersListResponse.fromJson(Map<String, dynamic> json) {
    final data = json['data'] ?? {};
    final dataList = data['data'] as List? ?? [];
    final metaData = data['meta'] ?? {};

    return OffersListResponse(
      offers: dataList.map((item) => OfferModel.fromJson(item)).toList(),
      meta: PaginationMeta.fromJson(metaData),
    );
  }
}
