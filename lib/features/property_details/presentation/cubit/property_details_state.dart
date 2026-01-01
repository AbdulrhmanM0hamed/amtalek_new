import 'package:equatable/equatable.dart';
import '../../../../core/errors/api_exception.dart';
import '../../data/models/property_details_model.dart';

abstract class PropertyDetailsState extends Equatable {
  const PropertyDetailsState();

  @override
  List<Object?> get props => [];
}

class PropertyDetailsInitial extends PropertyDetailsState {}

class PropertyDetailsLoading extends PropertyDetailsState {}

class PropertyDetailsLoaded extends PropertyDetailsState {
  final PropertyDetailsModel property;

  const PropertyDetailsLoaded({required this.property});

  @override
  List<Object?> get props => [property];
}

class PropertyDetailsError extends PropertyDetailsState {
  final ApiException exception;

  const PropertyDetailsError(this.exception);

  @override
  List<Object?> get props => [exception];
}

// Offer States
class PropertyOfferSubmitting extends PropertyDetailsState {}

class PropertyOfferSuccess extends PropertyDetailsState {
  final String message;

  const PropertyOfferSuccess(this.message);

  @override
  List<Object?> get props => [message];
}

class PropertyOfferError extends PropertyDetailsState {
  final String message;

  const PropertyOfferError(this.message);

  @override
  List<Object?> get props => [message];
}

// Message States
class PropertyMessageSubmitting extends PropertyDetailsState {}

class PropertyMessageSuccess extends PropertyDetailsState {
  final String message;

  const PropertyMessageSuccess(this.message);

  @override
  List<Object?> get props => [message];
}

class PropertyMessageError extends PropertyDetailsState {
  final String message;

  const PropertyMessageError(this.message);

  @override
  List<Object?> get props => [message];
}
