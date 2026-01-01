import 'package:amtalek_new/features/profile/data/models/pagination_meta.dart';
import 'package:amtalek_new/features/profile/data/repo/profile_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'favourite_vendors_state.dart';

class FavouriteVendorsCubit extends Cubit<FavouriteVendorsState> {
  final ProfileRepository _repository;
  int currentPage = 1;
  bool hasMore = true;
  bool isLoadingMore = false;

  FavouriteVendorsCubit(this._repository) : super(FavouriteVendorsInitial());

  Future<void> loadVendors() async {
    if (state is FavouriteVendorsLoading) return;

    emit(FavouriteVendorsLoading());
    currentPage = 1;
    hasMore = true;

    final result = await _repository.getMyFavouriteVendorsList(
      page: currentPage,
    );

    result.when(
      success: (data) {
        hasMore = data.meta.hasMore;
        emit(
          FavouriteVendorsSuccess(
            vendors: data.vendors,
            meta: data.meta,
          ),
        );
      },
      failure: (error) {
        emit(FavouriteVendorsError(error.message));
      },
    );
  }

  Future<void> loadMore() async {
    if (!hasMore || isLoadingMore) return;

    final currentState = state;
    if (currentState is! FavouriteVendorsSuccess) return;

    isLoadingMore = true;
    emit(currentState.copyWith(isLoadingMore: true));

    currentPage++;

    final result = await _repository.getMyFavouriteVendorsList(
      page: currentPage,
    );

    result.when(
      success: (data) {
        hasMore = data.meta.hasMore;
        isLoadingMore = false;

        emit(
          FavouriteVendorsSuccess(
            vendors: [...currentState.vendors, ...data.vendors],
            meta: data.meta,
            isLoadingMore: false,
          ),
        );
      },
      failure: (error) {
        currentPage--;
        isLoadingMore = false;
        emit(currentState.copyWith(isLoadingMore: false));
      },
    );
  }

  /// Remove vendor from list locally (without API call)
  void removeVendorLocally(int vendorId) {
    final currentState = state;
    if (currentState is! FavouriteVendorsSuccess) return;

    final updatedVendors = currentState.vendors
        .where((vendor) => vendor.id != vendorId)
        .toList();

    final updatedMeta = PaginationMeta(
      total: currentState.meta.total - 1,
      currentPage: currentState.meta.currentPage,
      lastPage: currentState.meta.lastPage,
      perPage: currentState.meta.perPage,
    );

    emit(currentState.copyWith(
      vendors: updatedVendors,
      meta: updatedMeta,
    ));
  }
}
