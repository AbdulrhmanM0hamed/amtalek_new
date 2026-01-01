import 'package:amtalek_new/features/profile/data/models/favourite_project_model.dart';
import 'package:amtalek_new/features/profile/data/models/pagination_meta.dart';

abstract class FavouriteProjectsState {}

class FavouriteProjectsInitial extends FavouriteProjectsState {}

class FavouriteProjectsLoading extends FavouriteProjectsState {}

class FavouriteProjectsSuccess extends FavouriteProjectsState {
  final List<FavouriteProjectModel> projects;
  final PaginationMeta meta;
  final bool isLoadingMore;

  FavouriteProjectsSuccess({
    required this.projects,
    required this.meta,
    this.isLoadingMore = false,
  });

  FavouriteProjectsSuccess copyWith({
    List<FavouriteProjectModel>? projects,
    PaginationMeta? meta,
    bool? isLoadingMore,
  }) {
    return FavouriteProjectsSuccess(
      projects: projects ?? this.projects,
      meta: meta ?? this.meta,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }
}

class FavouriteProjectsError extends FavouriteProjectsState {
  final String message;

  FavouriteProjectsError(this.message);
}
