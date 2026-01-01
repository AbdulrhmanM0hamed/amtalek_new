import 'package:amtalek_new/features/agent_details/data/repo/agents_details_repos.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'company_projects_state.dart';

class CompanyProjectsCubit extends Cubit<CompanyProjectsState> {
  final AgentsDetailsRepository _repository;

  CompanyProjectsCubit(this._repository) : super(CompanyProjectsInitial());

  Future<void> fetchProjects({
    required int vendorId,
    String? forWhat,
    int? regionId,
    int limit = 10,
    int page = 1,
  }) async {
    emit(CompanyProjectsLoading());

    final result = await _repository.getCompanyProjects(
      vendorId: vendorId,
      forWhat: forWhat,
      regionId: regionId,
      limit: limit,
      page: page,
    );

    result.when(
      success: (response) {
        emit(CompanyProjectsLoaded(
          projects: response.projects,
          meta: response.meta,
        ));
      },
      failure: (exception) {
        emit(CompanyProjectsError(exception));
      },
    );
  }
}
