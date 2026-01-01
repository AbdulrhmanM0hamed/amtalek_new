import '../../../../core/errors/api_exception.dart';
import '../../data/model/project_region_response.dart';

abstract class ProjectRegionsState {}

class ProjectRegionsInitial extends ProjectRegionsState {}

class ProjectRegionsLoading extends ProjectRegionsState {}

class ProjectRegionsLoaded extends ProjectRegionsState {
  final List<ProjectRegion> regions;

  ProjectRegionsLoaded({required this.regions});
}

class ProjectRegionsError extends ProjectRegionsState {
  final ApiException exception;

  ProjectRegionsError(this.exception);
}
