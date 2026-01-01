import 'package:amtalek_new/features/agent_details/data/repo/agents_details_repos.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'company_properties_state.dart';

class CompanyPropertiesCubit extends Cubit<CompanyPropertiesState> {
  final AgentsDetailsRepository _repository;

  CompanyPropertiesCubit(this._repository) : super(CompanyPropertiesInitial());

  Future<void> fetchProperties({
    int? vendorId,
    int? userId,
    int limit = 10,
    int page = 1,
  }) async {
    emit(CompanyPropertiesLoading());

    final result = await _repository.getCompanyProperties(
      vendorId: vendorId,
      userId: userId,
      limit: limit,
      page: page,
    );

    result.when(
      success: (response) {
        emit(CompanyPropertiesLoaded(
          properties: response.properties,
          meta: response.meta,
        ));
      },
      failure: (exception) {
        emit(CompanyPropertiesError(exception));
      },
    );
  }
}
