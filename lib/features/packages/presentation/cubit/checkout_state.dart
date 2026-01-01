import '../../../../core/errors/api_exception.dart';
import '../../data/models/checkout_response.dart';

abstract class CheckoutState {}

class CheckoutInitial extends CheckoutState {}

class CheckoutLoading extends CheckoutState {}

class CheckoutSuccess extends CheckoutState {
  final CheckoutResponse response;
  final String packageName;

  CheckoutSuccess({
    required this.response,
    required this.packageName,
  });
}

class CheckoutError extends CheckoutState {
  final ApiException exception;

  CheckoutError(this.exception);
}

/// State for promo code validation
class PromoCodeValidating extends CheckoutState {}

class PromoCodeValid extends CheckoutState {
  final PromoCodeData promoData;
  final double discount;
  final double finalPrice;

  PromoCodeValid({
    required this.promoData,
    required this.discount,
    required this.finalPrice,
  });
}

class PromoCodeInvalid extends CheckoutState {
  final String message;

  PromoCodeInvalid(this.message);
}

class PromoCodeCleared extends CheckoutState {}
