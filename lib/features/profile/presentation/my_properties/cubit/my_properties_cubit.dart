import 'package:amtalek_new/features/profile/data/repo/profile_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'my_properties_state.dart';

class MyPropertiesCubit extends Cubit<MyPropertiesState> {
  final ProfileRepository _repository;
  int currentPage = 1;
  bool hasMore = true;
  bool isLoadingMore = false;

  MyPropertiesCubit(this._repository) : super(MyPropertiesInitial());

  Future<void> loadProperties() async {
    if (state is MyPropertiesLoading) return;

    emit(MyPropertiesLoading());
    currentPage = 1;
    hasMore = true;

    final result = await _repository.getMyPropertiesList(page: currentPage);

    result.when(
      success: (data) {
        hasMore = data.meta.hasMore;
        emit(MyPropertiesSuccess(properties: data.properties, meta: data.meta));
      },
      failure: (error) {
        emit(MyPropertiesError(error.message));
      },
    );
  }

  Future<void> loadMore() async {
    if (!hasMore || isLoadingMore) return;

    final currentState = state;
    if (currentState is! MyPropertiesSuccess) return;

    isLoadingMore = true;
    emit(currentState.copyWith(isLoadingMore: true));

    currentPage++;

    final result = await _repository.getMyPropertiesList(page: currentPage);

    result.when(
      success: (data) {
        hasMore = data.meta.hasMore;
        isLoadingMore = false;

        emit(
          MyPropertiesSuccess(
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
}
