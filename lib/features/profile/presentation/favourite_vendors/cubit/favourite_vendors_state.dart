import 'package:amtalek_new/features/profile/data/models/favourite_vendor_model.dart';
import 'package:amtalek_new/features/profile/data/models/pagination_meta.dart';

abstract class FavouriteVendorsState {}

class FavouriteVendorsInitial extends FavouriteVendorsState {}

class FavouriteVendorsLoading extends FavouriteVendorsState {}

class FavouriteVendorsSuccess extends FavouriteVendorsState {
  final List<FavouriteVendorModel> vendors;
  final PaginationMeta meta;
  final bool isLoadingMore;

  FavouriteVendorsSuccess({
    required this.vendors,
    required this.meta,
    this.isLoadingMore = false,
  });

  FavouriteVendorsSuccess copyWith({
    List<FavouriteVendorModel>? vendors,
    PaginationMeta? meta,
    bool? isLoadingMore,
  }) {
    return FavouriteVendorsSuccess(
      vendors: vendors ?? this.vendors,
      meta: meta ?? this.meta,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }
}

class FavouriteVendorsError extends FavouriteVendorsState {
  final String message;

  FavouriteVendorsError(this.message);
}
