import 'package:amtalek_new/features/profile/data/models/pagination_meta.dart';
import 'package:amtalek_new/features/profile/data/repo/profile_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'my_favourite_properties_state.dart';

class MyFavouritePropertiesCubit extends Cubit<MyFavouritePropertiesState> {
  final ProfileRepository _repository;
  int currentPage = 1;
  bool hasMore = true;
  bool isLoadingMore = false;

  MyFavouritePropertiesCubit(this._repository)
    : super(MyFavouritePropertiesInitial());

  Future<void> loadProperties() async {
    if (state is MyFavouritePropertiesLoading) return;

    emit(MyFavouritePropertiesLoading());
    currentPage = 1;
    hasMore = true;

    final result = await _repository.getMyFavouritePropertiesList(
      page: currentPage,
    );

    result.when(
      success: (data) {
        hasMore = data.meta.hasMore;
        emit(
          MyFavouritePropertiesSuccess(
            properties: data.properties,
            meta: data.meta,
          ),
        );
      },
      failure: (error) {
        emit(MyFavouritePropertiesError(error.message));
      },
    );
  }

  Future<void> loadMore() async {
    if (!hasMore || isLoadingMore) return;

    final currentState = state;
    if (currentState is! MyFavouritePropertiesSuccess) return;

    isLoadingMore = true;
    emit(currentState.copyWith(isLoadingMore: true));

    currentPage++;

    final result = await _repository.getMyFavouritePropertiesList(
      page: currentPage,
    );

    result.when(
      success: (data) {
        hasMore = data.meta.hasMore;
        isLoadingMore = false;

        emit(
          MyFavouritePropertiesSuccess(
            properties: [...currentState.properties, ...data.properties],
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

  /// Remove property from list locally (without API call)
  void removePropertyLocally(int propertyId) {
    final currentState = state;
    if (currentState is! MyFavouritePropertiesSuccess) return;

    final updatedProperties = currentState.properties
        .where((property) => int.tryParse(property.id) != propertyId)
        .toList();

    final updatedMeta = PaginationMeta(
      total: currentState.meta.total - 1,
      currentPage: currentState.meta.currentPage,
      lastPage: currentState.meta.lastPage,
      perPage: currentState.meta.perPage,
    );

    emit(currentState.copyWith(
      properties: updatedProperties,
      meta: updatedMeta,
    ));
  }
}
