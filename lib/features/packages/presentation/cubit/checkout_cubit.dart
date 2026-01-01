import 'package:flutter_bloc/flutter_bloc.dart';
import 'dart:developer' as developer;
import '../../data/repo/packages_repository.dart';
import '../../data/models/checkout_response.dart';
import 'checkout_state.dart';

class CheckoutCubit extends Cubit<CheckoutState> {
  final PackagesRepository _repository;
  
  // Store validated promo code data
  PromoCodeData? _validatedPromoCode;
  double _currentDiscount = 0;

  CheckoutCubit(this._repository) : super(CheckoutInitial());

  PromoCodeData? get validatedPromoCode => _validatedPromoCode;
  double get currentDiscount => _currentDiscount;

  Future<void> validatePromoCode({
    required String promoCode,
    required int packageId,
    required String packageDuration,
    required double originalPrice,
  }) async {
    if (promoCode.trim().isEmpty) {
      emit(PromoCodeInvalid('الرجاء إدخال كود الخصم'));
      return;
    }

    developer.log(
      '[CheckoutCubit] Validating promo code: $promoCode for package $packageId ($packageDuration)',
      name: 'CheckoutCubit',
    );

    emit(PromoCodeValidating());

    final request = PromoCodeRequest(
      title: promoCode.trim(),
      packageId: packageId,
      packageDuration: packageDuration,
    );

    final result = await _repository.validatePromoCode(request: request);

    result.when(
      success: (response) {
        if (response.isSuccess && response.data != null) {
          final promoData = response.data!;
          final discount = promoData.calculateDiscount(originalPrice);
          final finalPrice = promoData.calculateFinalPrice(originalPrice);
          
          _validatedPromoCode = promoData;
          _currentDiscount = discount;

          developer.log(
            '[CheckoutCubit] Promo code valid: ${promoData.title}, type=${promoData.type}, value=${promoData.value}, discount=$discount',
            name: 'CheckoutCubit',
          );

          emit(PromoCodeValid(
            promoData: promoData,
            discount: discount,
            finalPrice: finalPrice,
          ));
        } else {
          _validatedPromoCode = null;
          _currentDiscount = 0;
          emit(PromoCodeInvalid(response.message.isNotEmpty 
              ? response.message 
              : 'كود الخصم غير صالح'));
        }
      },
      failure: (exception) {
        developer.log(
          '[CheckoutCubit] Promo code validation error: ${exception.message}',
          name: 'CheckoutCubit',
        );
        _validatedPromoCode = null;
        _currentDiscount = 0;
        emit(PromoCodeInvalid(exception.message));
      },
    );
  }

  void clearPromoCode() {
    _validatedPromoCode = null;
    _currentDiscount = 0;
    emit(PromoCodeCleared());
  }

  Future<void> checkout({
    required int packageId,
    required String packageName,
    required String packageType,
    required String paymentType,
    required double actualPayment,
    String? promocode,
  }) async {
    // Use the discounted price if promo code is applied
    final finalPayment = _currentDiscount > 0 
        ? (actualPayment - _currentDiscount).clamp(0.0, double.infinity)
        : actualPayment;

    developer.log(
      '[CheckoutCubit] Starting checkout: packageId=$packageId, type=$packageType, payment=$paymentType, amount=$finalPayment (original: $actualPayment, discount: $_currentDiscount)',
      name: 'CheckoutCubit',
    );

    emit(CheckoutLoading());

    final request = CheckoutRequest(
      packageId: packageId,
      packageType: packageType,
      paymentType: paymentType,
      actualPayment: finalPayment,
      promocode: _validatedPromoCode?.title ?? promocode,
    );

    final result = await _repository.checkoutPackage(request: request);

    result.when(
      success: (response) {
        developer.log(
          '[CheckoutCubit] Checkout success: orderId=${response.data.id}, status=${response.data.status}',
          name: 'CheckoutCubit',
        );
        // Clear promo code after successful checkout
        _validatedPromoCode = null;
        _currentDiscount = 0;
        emit(CheckoutSuccess(
          response: response,
          packageName: packageName,
        ));
      },
      failure: (exception) {
        developer.log(
          '[CheckoutCubit] Checkout error: ${exception.message}',
          name: 'CheckoutCubit',
        );
        emit(CheckoutError(exception));
      },
    );
  }

  void reset() {
    _validatedPromoCode = null;
    _currentDiscount = 0;
    emit(CheckoutInitial());
  }
}
