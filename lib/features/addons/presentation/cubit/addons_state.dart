import '../../../../core/errors/api_exception.dart';
import '../../data/models/addon_model.dart';

abstract class AddonsState {}

class AddonsInitial extends AddonsState {}

class AddonsLoading extends AddonsState {}

class AddonsLoaded extends AddonsState {
  final List<AddonModel> addons;
  final Map<int, int> cart; // addonId -> quantity

  AddonsLoaded({
    required this.addons,
    this.cart = const {},
  });

  double get totalPrice {
    double total = 0;
    for (final entry in cart.entries) {
      final addon = addons.firstWhere((a) => a.id == entry.key);
      total += addon.priceDouble * entry.value;
    }
    return total;
  }

  int get totalItems => cart.values.fold(0, (sum, qty) => sum + qty);

  AddonsLoaded copyWith({
    List<AddonModel>? addons,
    Map<int, int>? cart,
  }) {
    return AddonsLoaded(
      addons: addons ?? this.addons,
      cart: cart ?? this.cart,
    );
  }
}

class AddonsError extends AddonsState {
  final ApiException exception;

  AddonsError(this.exception);
}

class AddonsCheckoutLoading extends AddonsState {
  final List<AddonModel> addons;
  final Map<int, int> cart;

  AddonsCheckoutLoading({required this.addons, required this.cart});
}

class AddonsCheckoutSuccess extends AddonsState {
  final String message;

  AddonsCheckoutSuccess(this.message);
}

class AddonsCheckoutError extends AddonsState {
  final ApiException exception;
  final List<AddonModel> addons;
  final Map<int, int> cart;

  AddonsCheckoutError({
    required this.exception,
    required this.addons,
    required this.cart,
  });
}
