import 'package:equatable/equatable.dart';
import '../../../../core/models/property_card_model.dart';
import '../../../../core/errors/api_exception.dart';

abstract class PropertyOffersState extends Equatable {
  const PropertyOffersState();

  @override
  List<Object?> get props => [];
}

class PropertyOffersInitial extends PropertyOffersState {}

class PropertyOffersLoading extends PropertyOffersState {}

class PropertyOffersLoaded extends PropertyOffersState {
  final List<PropertyCardModel> properties;
  final bool hasMore;
  final int currentPage;
  final String currentFilter;

  const PropertyOffersLoaded({
    required this.properties,
    required this.hasMore,
    required this.currentPage,
    required this.currentFilter,
  });

  @override
  List<Object?> get props => [properties, hasMore, currentPage, currentFilter];

  PropertyOffersLoaded copyWith({
    List<PropertyCardModel>? properties,
    bool? hasMore,
    int? currentPage,
    String? currentFilter,
  }) {
    return PropertyOffersLoaded(
      properties: properties ?? this.properties,
      hasMore: hasMore ?? this.hasMore,
      currentPage: currentPage ?? this.currentPage,
      currentFilter: currentFilter ?? this.currentFilter,
    );
  }
}

class PropertyOffersLoadingMore extends PropertyOffersState {
  final List<PropertyCardModel> properties;
  final String currentFilter;

  const PropertyOffersLoadingMore({
    required this.properties,
    required this.currentFilter,
  });

  @override
  List<Object?> get props => [properties, currentFilter];
}

class PropertyOffersError extends PropertyOffersState {
  final ApiException exception;

  const PropertyOffersError(this.exception);

  @override
  List<Object?> get props => [exception];
}
