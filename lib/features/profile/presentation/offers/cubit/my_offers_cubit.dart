import 'package:amtalek_new/core/errors/api_error_type.dart';
import 'package:amtalek_new/core/errors/api_exception.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repo/profile_repository.dart';
import 'my_offers_state.dart';

class MyOffersCubit extends Cubit<MyOffersState> {
  final ProfileRepository _repository;

  MyOffersCubit(this._repository) : super(const MyOffersInitial());

  Future<void> loadOffers({int page = 1}) async {
    if (page == 1) {
      emit(const MyOffersLoading());
    } else {
      if (state is MyOffersSuccess) {
        final currentState = state as MyOffersSuccess;
        emit(currentState.copyWith(isLoadingMore: true));
      }
    }

    final result = await _repository.getMyOffersList(page: page, perPage: 10);

    if (result.isSuccess && result.data != null) {
      final response = result.data!;

      if (page == 1) {
        emit(MyOffersSuccess(offers: response.offers, meta: response.meta));
      } else {
        if (state is MyOffersSuccess) {
          final currentState = state as MyOffersSuccess;
          emit(
            MyOffersSuccess(
              offers: [...currentState.offers, ...response.offers],
              meta: response.meta,
              isLoadingMore: false,
            ),
          );
        }
      }
    } else {
      emit(MyOffersError(
        result.error ?? const ApiException(
          errorType: ApiErrorType.unknown,
          message: 'Failed to load offers',
        ),
      ));
    }
  }

  Future<void> loadMore() async {
    if (state is MyOffersSuccess) {
      final currentState = state as MyOffersSuccess;
      if (currentState.meta.hasMore && !currentState.isLoadingMore) {
        await loadOffers(page: currentState.meta.currentPage + 1);
      }
    }
  }
}
