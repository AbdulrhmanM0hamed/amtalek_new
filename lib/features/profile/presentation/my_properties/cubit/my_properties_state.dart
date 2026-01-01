import 'package:amtalek_new/core/models/property_card_model.dart';
import 'package:amtalek_new/features/profile/data/models/pagination_meta.dart';

abstract class MyPropertiesState {}

class MyPropertiesInitial extends MyPropertiesState {}

class MyPropertiesLoading extends MyPropertiesState {}

class MyPropertiesSuccess extends MyPropertiesState {
  final List<PropertyCardModel> properties;
  final PaginationMeta meta;
  final bool isLoadingMore;

  MyPropertiesSuccess({
    required this.properties,
    required this.meta,
    this.isLoadingMore = false,
  });

  MyPropertiesSuccess copyWith({
    List<PropertyCardModel>? properties,
    PaginationMeta? meta,
    bool? isLoadingMore,
  }) {
    return MyPropertiesSuccess(
      properties: properties ?? this.properties,
      meta: meta ?? this.meta,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }
}

class MyPropertiesError extends MyPropertiesState {
  final String message;

  MyPropertiesError(this.message);
}
