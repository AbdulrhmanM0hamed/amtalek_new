import '../../../../core/errors/api_exception.dart';
import '../../data/model/company_project_response.dart';

abstract class CompanyProjectsState {}

class CompanyProjectsInitial extends CompanyProjectsState {}

class CompanyProjectsLoading extends CompanyProjectsState {}

class CompanyProjectsLoaded extends CompanyProjectsState {
  final List<CompanyProject> projects;
  final ProjectMeta meta;

  CompanyProjectsLoaded({
    required this.projects,
    required this.meta,
  });
}

class CompanyProjectsError extends CompanyProjectsState {
  final ApiException exception;

  CompanyProjectsError(this.exception);
}
