import 'package:amtalek_new/features/agent_details/data/repo/agents_details_repos.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'project_regions_state.dart';

class ProjectRegionsCubit extends Cubit<ProjectRegionsState> {
  final AgentsDetailsRepository _repository;

  ProjectRegionsCubit(this._repository) : super(ProjectRegionsInitial());

  Future<void> fetchRegions({required int vendorId}) async {
    emit(ProjectRegionsLoading());

    final result = await _repository.getCompanyProjectsRegions(
      vendorId: vendorId,
    );

    result.when(
      success: (response) {
        emit(ProjectRegionsLoaded(regions: response.regions));
      },
      failure: (exception) {
        emit(ProjectRegionsError(exception));
      },
    );
  }
}
