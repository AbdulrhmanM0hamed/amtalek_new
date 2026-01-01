import 'package:amtalek_new/features/agent_details/data/repo/agents_details_repos.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'company_details_state.dart';

class CompanyDetailsCubit extends Cubit<CompanyDetailsState> {
  final AgentsDetailsRepository _repository;
  
  // Store the last used IDs for retry
  int? _lastVendorId;
  int? _lastUserId;

  CompanyDetailsCubit(this._repository) : super(CompanyDetailsInitial());

  Future<void> fetchCompanyDetails(int vendorId) async {
    _lastVendorId = vendorId;
    _lastUserId = null;
    emit(CompanyDetailsLoading());

    final result = await _repository.getCompanyDetails(vendorId: vendorId);

    result.when(
      success: (response) {
        emit(CompanyDetailsLoaded(response.data));
      },
      failure: (exception) {
        emit(CompanyDetailsError(exception));
      },
    );
  }

  /// Fetch user details (for regular users who upload properties)
  Future<void> fetchUserDetails(int userId) async {
    _lastVendorId = null;
    _lastUserId = userId;
    emit(CompanyDetailsLoading());

    final result = await _repository.getCompanyDetails(userId: userId);

    result.when(
      success: (response) {
        emit(CompanyDetailsLoaded(response.data));
      },
      failure: (exception) {
        emit(CompanyDetailsError(exception));
      },
    );
  }

  void retry(int id) {
    if (_lastUserId != null) {
      fetchUserDetails(_lastUserId!);
    } else {
      fetchCompanyDetails(_lastVendorId ?? id);
    }
  }
}
