import 'package:equatable/equatable.dart';
import '../../../../core/models/property_card_model.dart';

abstract class SimilarPropertiesState extends Equatable {
  const SimilarPropertiesState();

  @override
  List<Object> get props => [];
}

class SimilarPropertiesInitial extends SimilarPropertiesState {}

class SimilarPropertiesLoading extends SimilarPropertiesState {}

class SimilarPropertiesLoaded extends SimilarPropertiesState {
  final List<PropertyCardModel> properties;

  const SimilarPropertiesLoaded(this.properties);

  @override
  List<Object> get props => [properties];
}

class SimilarPropertiesError extends SimilarPropertiesState {
  final String message;

  const SimilarPropertiesError(this.message);

  @override
  List<Object> get props => [message];
}
