import 'package:amtalek_new/core/errors/api_error_type.dart';
import 'package:amtalek_new/core/errors/api_exception.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repo/profile_repository.dart';
import 'received_offers_state.dart';

class ReceivedOffersCubit extends Cubit<ReceivedOffersState> {
  final ProfileRepository _repository;

  ReceivedOffersCubit(this._repository) : super(const ReceivedOffersInitial());

  Future<void> loadOffers({int page = 1}) async {
    if (page == 1) {
      emit(const ReceivedOffersLoading());
    } else {
      if (state is ReceivedOffersSuccess) {
        final currentState = state as ReceivedOffersSuccess;
        emit(currentState.copyWith(isLoadingMore: true));
      }
    }

    final result = await _repository.getReceivedOffersList(
      page: page,
      perPage: 10,
    );

    if (result.isSuccess && result.data != null) {
      final response = result.data!;

      if (page == 1) {
        emit(
          ReceivedOffersSuccess(offers: response.offers, meta: response.meta),
        );
      } else {
        if (state is ReceivedOffersSuccess) {
          final currentState = state as ReceivedOffersSuccess;
          emit(
            ReceivedOffersSuccess(
              offers: [...currentState.offers, ...response.offers],
              meta: response.meta,
              isLoadingMore: false,
            ),
          );
        }
      }
    } else {
      emit(
        ReceivedOffersError(
          result.error ?? const ApiException(
            errorType: ApiErrorType.unknown,
            message: 'Failed to load received offers',
          ),
        ),
      );
    }
  }

  Future<void> loadMore() async {
    if (state is ReceivedOffersSuccess) {
      final currentState = state as ReceivedOffersSuccess;
      if (currentState.meta.hasMore && !currentState.isLoadingMore) {
        await loadOffers(page: currentState.meta.currentPage + 1);
      }
    }
  }

  Future<void> convertOffer(int offerId) async {
    final result = await _repository.convertOfferToLead(offerId);
    if (result.isSuccess) {
      // Reload list to update the specific offer's visibility
      // Maintaining current page would be better but reloading page 1 is safer/easier
      loadOffers(page: 1);
    }
  }
}
