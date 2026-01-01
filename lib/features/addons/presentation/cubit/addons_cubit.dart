import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/models/addon_model.dart';
import '../../data/repo/addons_repository.dart';
import 'addons_state.dart';

class AddonsCubit extends Cubit<AddonsState> {
  final AddonsRepository _repository;

  AddonsCubit(this._repository) : super(AddonsInitial());

  Future<void> loadAddons() async {
    emit(AddonsLoading());

    final result = await _repository.getAddons();

    result.when(
      success: (response) {
        emit(AddonsLoaded(addons: response.data));
      },
      failure: (exception) {
        emit(AddonsError(exception));
      },
    );
  }

  void updateQuantity(int addonId, int quantity) {
    final currentState = state;
    if (currentState is AddonsLoaded) {
      final newCart = Map<int, int>.from(currentState.cart);
      if (quantity <= 0) {
        newCart.remove(addonId);
      } else {
        newCart[addonId] = quantity;
      }
      emit(currentState.copyWith(cart: newCart));
    }
  }

  void incrementQuantity(int addonId) {
    final currentState = state;
    if (currentState is AddonsLoaded) {
      final currentQty = currentState.cart[addonId] ?? 0;
      updateQuantity(addonId, currentQty + 1);
    }
  }

  void decrementQuantity(int addonId) {
    final currentState = state;
    if (currentState is AddonsLoaded) {
      final currentQty = currentState.cart[addonId] ?? 0;
      if (currentQty > 0) {
        updateQuantity(addonId, currentQty - 1);
      }
    }
  }

  void clearCart() {
    final currentState = state;
    if (currentState is AddonsLoaded) {
      emit(currentState.copyWith(cart: {}));
    }
  }

  Future<void> checkout(String paymentType) async {
    final currentState = state;
    if (currentState is AddonsLoaded && currentState.cart.isNotEmpty) {
      emit(AddonsCheckoutLoading(
        addons: currentState.addons,
        cart: currentState.cart,
      ));

      final cartItems = currentState.cart.entries
          .map((e) => AddonCartItem(id: e.key, quantity: e.value))
          .toList();

      final request = AddonCheckoutRequest(
        addons: cartItems,
        actualPayment: currentState.totalPrice,
        paymentType: paymentType,
      );

      final result = await _repository.checkoutAddons(request);

      result.when(
        success: (response) {
          final message = response['message'] as String? ?? 'Success';
          emit(AddonsCheckoutSuccess(message));
        },
        failure: (exception) {
          emit(AddonsCheckoutError(
            exception: exception,
            addons: currentState.addons,
            cart: currentState.cart,
          ));
        },
      );
    }
  }

  void retry() {
    loadAddons();
  }
}
