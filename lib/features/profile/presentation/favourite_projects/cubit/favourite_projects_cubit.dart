import 'package:amtalek_new/features/profile/data/models/pagination_meta.dart';
import 'package:amtalek_new/features/profile/data/repo/profile_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'favourite_projects_state.dart';

class FavouriteProjectsCubit extends Cubit<FavouriteProjectsState> {
  final ProfileRepository _repository;
  int currentPage = 1;
  bool hasMore = true;
  bool isLoadingMore = false;

  FavouriteProjectsCubit(this._repository) : super(FavouriteProjectsInitial());

  Future<void> loadProjects() async {
    if (state is FavouriteProjectsLoading) return;

    emit(FavouriteProjectsLoading());
    currentPage = 1;
    hasMore = true;

    final result = await _repository.getMyFavouriteProjectsList(
      page: currentPage,
    );

    result.when(
      success: (data) {
        hasMore = data.meta.hasMore;
        emit(
          FavouriteProjectsSuccess(
            projects: data.projects,
            meta: data.meta,
          ),
        );
      },
      failure: (error) {
        emit(FavouriteProjectsError(error.message));
      },
    );
  }

  Future<void> loadMore() async {
    if (!hasMore || isLoadingMore) return;

    final currentState = state;
    if (currentState is! FavouriteProjectsSuccess) return;

    isLoadingMore = true;
    emit(currentState.copyWith(isLoadingMore: true));

    currentPage++;

    final result = await _repository.getMyFavouriteProjectsList(
      page: currentPage,
    );

    result.when(
      success: (data) {
        hasMore = data.meta.hasMore;
        isLoadingMore = false;

        emit(
          FavouriteProjectsSuccess(
            projects: [...currentState.projects, ...data.projects],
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

  /// Remove project from list locally (without API call - API is handled by ProjectWishlistCubit)
  void removeProjectLocally(int projectId) {
    final currentState = state;
    if (currentState is! FavouriteProjectsSuccess) return;

    final updatedProjects = currentState.projects
        .where((project) => project.id != projectId)
        .toList();

    final updatedMeta = PaginationMeta(
      total: currentState.meta.total - 1,
      currentPage: currentState.meta.currentPage,
      lastPage: currentState.meta.lastPage,
      perPage: currentState.meta.perPage,
    );

    emit(currentState.copyWith(
      projects: updatedProjects,
      meta: updatedMeta,
    ));
  }
}
