import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repo/agents_details_repos.dart';
import '../../data/model/company_property_response.dart';
import 'company_all_properties_state.dart';

class CompanyAllPropertiesCubit extends Cubit<CompanyAllPropertiesState> {
  final AgentsDetailsRepository _repository;
  int _currentPage = 1;
  bool _hasMore = true;
  bool _isLoadingMore = false;
  int? _vendorId;
  int? _userId;

  CompanyAllPropertiesCubit(this._repository) : super(CompanyAllPropertiesInitial());

  // Getters for pagination state
  bool get hasMore => _hasMore;
  bool get isLoadingMore => _isLoadingMore;

  Future<void> fetchProperties({int? vendorId, int? userId}) async {
    emit(CompanyAllPropertiesLoading());
    _currentPage = 1;
    _hasMore = true;
    _vendorId = vendorId;
    _userId = userId;

    final result = await _repository.getCompanyProperties(
      vendorId: vendorId,
      userId: userId,
      page: _currentPage,
      limit: 10,
    );

    result.when(
      success: (response) {
        // Check if no more data or reached last page
        final noMoreData = response.properties.isEmpty || 
            response.meta.currentPage >= response.meta.lastPage;
        _hasMore = !noMoreData;
        emit(CompanyAllPropertiesLoaded(
          properties: response.properties,
          meta: response.meta,
        ));
      },
      failure: (exception) {
        emit(CompanyAllPropertiesError(exception));
      },
    );
  }

  Future<void> loadMore({int? vendorId, int? userId}) async {
    if (_isLoadingMore || !_hasMore) return;

    final currentState = state;
    if (currentState is! CompanyAllPropertiesLoaded) return;

    _isLoadingMore = true;
    _currentPage++;

    emit(currentState.copyWith(isLoadingMore: true));

    final result = await _repository.getCompanyProperties(
      vendorId: vendorId ?? _vendorId,
      userId: userId ?? _userId,
      page: _currentPage,
      limit: 10,
    );

    result.when(
      success: (response) {
        // Check if no more data or reached last page
        final noMoreData = response.properties.isEmpty || 
            response.meta.currentPage >= response.meta.lastPage;
        _hasMore = !noMoreData;
        
        final updatedProperties = List<CompanyProperty>.from(currentState.properties)
          ..addAll(response.properties);

        emit(CompanyAllPropertiesLoaded(
          properties: updatedProperties,
          meta: response.meta,
          isLoadingMore: false,
        ));
        _isLoadingMore = false;
      },
      failure: (exception) {
        _currentPage--;
        emit(currentState.copyWith(isLoadingMore: false));
        _isLoadingMore = false;
      },
    );
  }
}
