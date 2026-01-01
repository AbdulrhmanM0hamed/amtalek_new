import 'package:flutter_bloc/flutter_bloc.dart';
import 'dart:developer' as developer;
import '../../data/repo/project_details_repository.dart';
import 'project_properties_state.dart';

class ProjectPropertiesCubit extends Cubit<ProjectPropertiesState> {
  final ProjectDetailsRepository _repository;
  int? _currentProjectId;

  ProjectPropertiesCubit(this._repository) : super(ProjectPropertiesInitial());

  Future<void> loadProjectProperties(int projectId) async {
    _currentProjectId = projectId;
    emit(ProjectPropertiesLoading());

    developer.log(
      '[ProjectPropertiesCubit] Loading properties for project ID: $projectId',
      name: 'ProjectPropertiesCubit',
    );

    final result = await _repository.getProjectProperties(projectId, page: 1);

    result.when(
      success: (response) {
        developer.log(
          '[ProjectPropertiesCubit] Loaded ${response.properties.length} properties (page ${response.meta.currentPage}/${response.meta.lastPage})',
          name: 'ProjectPropertiesCubit',
        );
        emit(ProjectPropertiesLoaded(
          properties: response.properties,
          meta: response.meta,
        ));
      },
      failure: (exception) {
        developer.log(
          '[ProjectPropertiesCubit] Error: ${exception.message}',
          name: 'ProjectPropertiesCubit',
        );
        emit(ProjectPropertiesError(exception));
      },
    );
  }

  Future<void> loadMoreProperties() async {
    final currentState = state;
    if (currentState is! ProjectPropertiesLoaded) return;
    if (!currentState.hasMorePages) return;
    if (currentState.isLoadingMore) return;
    if (_currentProjectId == null) return;

    emit(currentState.copyWith(isLoadingMore: true));

    final nextPage = currentState.meta.currentPage + 1;
    developer.log(
      '[ProjectPropertiesCubit] Loading more properties (page $nextPage)',
      name: 'ProjectPropertiesCubit',
    );

    final result = await _repository.getProjectProperties(
      _currentProjectId!,
      page: nextPage,
    );

    result.when(
      success: (response) {
        developer.log(
          '[ProjectPropertiesCubit] Loaded ${response.properties.length} more properties',
          name: 'ProjectPropertiesCubit',
        );
        emit(ProjectPropertiesLoaded(
          properties: [...currentState.properties, ...response.properties],
          meta: response.meta,
        ));
      },
      failure: (exception) {
        developer.log(
          '[ProjectPropertiesCubit] Error loading more: ${exception.message}',
          name: 'ProjectPropertiesCubit',
        );
        emit(currentState.copyWith(isLoadingMore: false));
      },
    );
  }

  void retry() {
    if (_currentProjectId != null) {
      loadProjectProperties(_currentProjectId!);
    }
  }
}
