import 'package:amtalek_new/core/models/property_card_model.dart';
import 'package:amtalek_new/features/profile/data/models/pagination_meta.dart';

abstract class MyFavouritePropertiesState {}

class MyFavouritePropertiesInitial extends MyFavouritePropertiesState {}

class MyFavouritePropertiesLoading extends MyFavouritePropertiesState {}

class MyFavouritePropertiesSuccess extends MyFavouritePropertiesState {
  final List<PropertyCardModel> properties;
  final PaginationMeta meta;
  final bool isLoadingMore;

  MyFavouritePropertiesSuccess({
    required this.properties,
    required this.meta,
    this.isLoadingMore = false,
  });

  MyFavouritePropertiesSuccess copyWith({
    List<PropertyCardModel>? properties,
    PaginationMeta? meta,
    bool? isLoadingMore,
  }) {
    return MyFavouritePropertiesSuccess(
      properties: properties ?? this.properties,
      meta: meta ?? this.meta,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }
}

class MyFavouritePropertiesError extends MyFavouritePropertiesState {
  final String message;

  MyFavouritePropertiesError(this.message);
}
