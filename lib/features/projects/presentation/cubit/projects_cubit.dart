import 'package:flutter_bloc/flutter_bloc.dart';
import 'dart:developer' as developer;
import 'dart:async';
import '../../../../core/mixins/language_refresh_mixin.dart';
import '../../../../core/mixins/location_refresh_mixin.dart';
import '../../../../core/services/location_refresh_service.dart';
import '../../../../core/services/service_locator.dart';
import '../../../location/presentation/cubit/location_cubit.dart';
import '../../data/repo/projects_repository.dart';
import '../../data/models/project_search_criteria_response.dart';
import 'projects_state.dart';

class ProjectsCubit extends Cubit<ProjectsState>
    with LanguageRefreshMixin, LocationRefreshMixin {
  final ProjectsRepository _repository;
  int _currentCountryId = 1;
  String? _currentKeyword;
  String? _currentCitySlug;
  String? _currentCompanySlug;
  int? _currentDeliveryYear;
  int? _currentCityId;
  int _currentPage = 1;
  bool _isLoadingMore = false;
  Timer? _debounceTimer;
  ProjectSearchCriteriaData? _cachedCriteria;

  ProjectsCubit(this._repository) : super(ProjectsInitial()) {
    try {
      final locationCubit = getIt<LocationCubit>();
      _currentCountryId = locationCubit.getSavedCountryId() ?? 1;
    } catch (e) {
      developer.log('[ProjectsCubit] Could not get LocationCubit: $e');
    }
    
    initLanguageRefresh('projects_cubit_${identityHashCode(this)}');
    initLocationRefresh('projects_cubit_location_${identityHashCode(this)}');
  }

  int get currentCountryId => _currentCountryId;
  String? get currentKeyword => _currentKeyword;
  String? get currentCitySlug => _currentCitySlug;
  String? get currentCompanySlug => _currentCompanySlug;
  int? get currentDeliveryYear => _currentDeliveryYear;
  int? get currentCityId => _currentCityId;
  ProjectSearchCriteriaData? get cachedCriteria => _cachedCriteria;

  @override
  void onLanguageRefresh() {
    fetchProjectsWithCriteria();
  }

  @override
  void onLocationRefresh(LocationChangeEvent event) {
    _currentCountryId = event.countryId ?? 1;
    _clearAllFilters();
    fetchProjectsWithCriteria();
  }

  @override
  Future<void> close() {
    _debounceTimer?.cancel();
    disposeLanguageRefresh();
    disposeLocationRefresh();
    return super.close();
  }

  void _clearAllFilters() {
    _currentKeyword = null;
    _currentCitySlug = null;
    _currentCompanySlug = null;
    _currentDeliveryYear = null;
    _currentCityId = null;
    _currentPage = 1;
  }

  void setCountryId(int countryId) {
    if (_currentCountryId != countryId) {
      _currentCountryId = countryId;
      _clearAllFilters();
      fetchProjectsWithCriteria();
    }
  }

  /// Fetch projects with search criteria (new main method)
  Future<void> fetchProjectsWithCriteria() async {
    developer.log(
      '[ProjectsCubit] Fetching projects with criteria',
      name: 'ProjectsCubit',
    );

    _currentPage = 1;
    emit(ProjectsCriteriaLoading());

    // Fetch criteria if not cached
    if (_cachedCriteria == null) {
      final criteriaResult = await _repository.getProjectSearchCriteria();
      
      await criteriaResult.when(
        success: (response) async {
          _cachedCriteria = response.data;
          await _fetchProjectsWithCurrentFilters();
        },
        failure: (exception) {
          developer.log(
            '[ProjectsCubit] Criteria error: ${exception.message}',
            name: 'ProjectsCubit',
          );
          emit(ProjectsError(exception));
        },
      );
    } else {
      await _fetchProjectsWithCurrentFilters();
    }
  }

  Future<void> _fetchProjectsWithCurrentFilters({bool loadMore = false}) async {
    if (_cachedCriteria == null) return;

    if (loadMore) {
      if (_isLoadingMore) return;
      _isLoadingMore = true;
      
      // Emit loading more state
      final currentState = state;
      if (currentState is ProjectsCriteriaLoaded) {
        emit(currentState.copyWith(isLoadingMore: true));
      }
    }

    final result = await _repository.searchProjects(
      keyword: _currentKeyword,
      citySlug: _currentCitySlug,
      companySlug: _currentCompanySlug,
      deliveryYear: _currentDeliveryYear,
      page: _currentPage,
    );

    result.when(
      success: (response) {
        developer.log(
          '[ProjectsCubit] Loaded ${response.data.projects.length} projects (page $_currentPage)',
          name: 'ProjectsCubit',
        );
        
        if (loadMore && state is ProjectsCriteriaLoaded) {
          final currentState = state as ProjectsCriteriaLoaded;
          final allProjects = [...currentState.projects, ...response.data.projects];
          emit(ProjectsCriteriaLoaded(
            criteria: _cachedCriteria!,
            projects: allProjects,
            meta: response.data.meta,
            keyword: _currentKeyword,
            citySlug: _currentCitySlug,
            companySlug: _currentCompanySlug,
            deliveryYear: _currentDeliveryYear,
            countryId: _currentCountryId,
            isLoadingMore: false,
          ));
        } else {
          emit(ProjectsCriteriaLoaded(
            criteria: _cachedCriteria!,
            projects: response.data.projects,
            meta: response.data.meta,
            keyword: _currentKeyword,
            citySlug: _currentCitySlug,
            companySlug: _currentCompanySlug,
            deliveryYear: _currentDeliveryYear,
            countryId: _currentCountryId,
            isLoadingMore: false,
          ));
        }
        _isLoadingMore = false;
      },
      failure: (exception) {
        developer.log(
          '[ProjectsCubit] Search error: ${exception.message}',
          name: 'ProjectsCubit',
        );
        _isLoadingMore = false;
        if (!loadMore) {
          emit(ProjectsError(exception));
        }
      },
    );
  }

  /// Load more projects (pagination)
  Future<void> loadMoreProjects() async {
    final currentState = state;
    if (currentState is! ProjectsCriteriaLoaded) return;
    if (!currentState.hasMorePages) return;
    if (_isLoadingMore) return;

    _currentPage++;
    await _fetchProjectsWithCurrentFilters(loadMore: true);
  }

  /// Search projects with debounce (keyword only)
  void searchWithDebounce({required String keyword}) {
    _debounceTimer?.cancel();
    
    _debounceTimer = Timer(const Duration(milliseconds: 500), () {
      _currentKeyword = keyword.trim().isEmpty ? null : keyword.trim();
      _currentPage = 1;
      _fetchProjectsWithCurrentFilters();
    });
  }

  /// Set city filter
  void setCityFilter(String? citySlug) {
    _currentCitySlug = citySlug;
    _currentPage = 1;
    _fetchProjectsWithCurrentFilters();
  }

  /// Set company filter
  void setCompanyFilter(String? companySlug) {
    _currentCompanySlug = companySlug;
    _currentPage = 1;
    _fetchProjectsWithCurrentFilters();
  }

  /// Set delivery year filter
  void setDeliveryYearFilter(int? year) {
    _currentDeliveryYear = year;
    _currentPage = 1;
    _fetchProjectsWithCurrentFilters();
  }

  /// Clear all filters
  void clearFilters() {
    _clearAllFilters();
    _fetchProjectsWithCurrentFilters();
  }

  /// Clear search and return to normal view
  void clearSearch() {
    _currentKeyword = null;
    _currentPage = 1;
    _fetchProjectsWithCurrentFilters();
  }

  // Legacy methods for backward compatibility
  Future<void> fetchProjects({int? countryId, int limit = 18}) async {
    if (countryId != null) {
      _currentCountryId = countryId;
    }
    _clearAllFilters();
    fetchProjectsWithCriteria();
  }

  Future<void> searchProjects({required String keyword}) async {
    _currentKeyword = keyword.trim().isEmpty ? null : keyword.trim();
    _currentPage = 1;
    _fetchProjectsWithCurrentFilters();
  }

  void retry() {
    fetchProjectsWithCriteria();
  }
}
