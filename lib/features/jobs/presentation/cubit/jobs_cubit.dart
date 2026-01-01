import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/mixins/language_refresh_mixin.dart';
import '../../../../core/mixins/location_refresh_mixin.dart';
import '../../../../core/services/location_refresh_service.dart';
import '../../../location/data/repo/location_repository.dart';
import '../../../location/data/models/country_model.dart';
import '../../../location/data/models/city_model.dart';
import '../../../location/data/models/region_model.dart';
import '../../data/repo/jobs_repository.dart';
import '../../data/models/job_api_model.dart';
import '../../data/models/job_filter_models.dart';
import 'jobs_state.dart';

class JobsCubit extends Cubit<JobsState> with LanguageRefreshMixin, LocationRefreshMixin {
  final JobsRepository _repository;
  final LocationRepository _locationRepository;
  int _currentPage = 1;
  bool _isFetchingMore = false;

  // Filter values
  String? _keyword;
  int? _experienceFrom;
  int? _experienceTo;
  int? _workPlaceId;
  int? _countryId;
  int? _cityId;
  int? _regionId;
  int? _categoryId;
  int? _typeId;
  String? _datePosted;

  // Filter options cache
  List<JobWorkPlaceFilter> _workPlaces = [];
  List<JobCategoryFilter> _categories = [];
  List<JobTypeFilter> _jobTypes = [];
  
  // Location options cache
  List<CountryModel> _countries = [];
  List<CityModel> _cities = [];
  List<RegionModel> _regions = [];
  bool _isLoadingCities = false;
  bool _isLoadingRegions = false;

  JobsCubit(this._repository, this._locationRepository) : super(JobsInitial()) {
    // Register for automatic refresh when language changes
    initLanguageRefresh('jobs_cubit_${identityHashCode(this)}');
    // Register for automatic refresh when location changes
    initLocationRefresh('jobs_cubit_location_${identityHashCode(this)}');
  }

  @override
  void onLanguageRefresh() {
    // Clear filter options cache and reload when language changes
    _workPlaces = [];
    _categories = [];
    _jobTypes = [];
    loadFilterOptions();
    fetchJobs(refresh: true);
  }

  @override
  void onLocationRefresh(LocationChangeEvent event) {
    // Update country and reload jobs when location changes
    _countryId = event.countryId;
    _cityId = null;
    _regionId = null;
    _cities = [];
    _regions = [];
    fetchJobs(refresh: true);
  }

  @override
  Future<void> close() {
    disposeLanguageRefresh();
    disposeLocationRefresh();
    return super.close();
  }

  // Getters for current filters
  String? get keyword => _keyword;
  int? get workPlaceId => _workPlaceId;
  int? get countryId => _countryId;
  int? get cityId => _cityId;
  int? get regionId => _regionId;
  int? get categoryId => _categoryId;
  int? get typeId => _typeId;
  int? get experienceFrom => _experienceFrom;
  int? get experienceTo => _experienceTo;
  String? get datePosted => _datePosted;
  
  // Getters for filter options
  List<JobWorkPlaceFilter> get workPlaces => _workPlaces;
  List<JobCategoryFilter> get categories => _categories;
  List<JobTypeFilter> get jobTypes => _jobTypes;
  List<CountryModel> get countries => _countries;
  List<CityModel> get cities => _cities;
  List<RegionModel> get regions => _regions;
  bool get isLoadingCities => _isLoadingCities;
  bool get isLoadingRegions => _isLoadingRegions;

  /// Load filter options (work places, categories, job types, countries)
  Future<void> loadFilterOptions() async {
    final results = await Future.wait([
      _repository.getWorkPlaces(),
      _repository.getCategories(),
      _repository.getJobTypes(),
      _locationRepository.getCountries(),
    ]);

    results[0].when(
      success: (data) => _workPlaces = data as List<JobWorkPlaceFilter>,
      failure: (_) {},
    );
    results[1].when(
      success: (data) => _categories = data as List<JobCategoryFilter>,
      failure: (_) {},
    );
    results[2].when(
      success: (data) => _jobTypes = data as List<JobTypeFilter>,
      failure: (_) {},
    );
    results[3].when(
      success: (data) => _countries = (data as dynamic).countries as List<CountryModel>,
      failure: (_) {},
    );
  }

  /// Load cities for selected country
  Future<void> loadCities(int countryId) async {
    _isLoadingCities = true;
    _cities = [];
    _regions = [];
    _cityId = null;
    _regionId = null;
    _emitCurrentState();

    final result = await _locationRepository.getCities(countryId: countryId);
    
    result.when(
      success: (response) {
        _cities = response.cities;
        _isLoadingCities = false;
        _emitCurrentState();
      },
      failure: (_) {
        _isLoadingCities = false;
        _emitCurrentState();
      },
    );
  }

  /// Load regions for selected city
  Future<void> loadRegions(int cityId) async {
    _isLoadingRegions = true;
    _regions = [];
    _regionId = null;
    _emitCurrentState();

    final result = await _locationRepository.getRegions(cityId: cityId);
    
    result.when(
      success: (data) {
        _regions = data;
        _isLoadingRegions = false;
        _emitCurrentState();
      },
      failure: (_) {
        _isLoadingRegions = false;
        _emitCurrentState();
      },
    );
  }

  void _emitCurrentState() {
    final currentState = state;
    if (currentState is JobsLoaded) {
      emit(currentState.copyWith(
        countries: _countries,
        cities: _cities,
        regions: _regions,
        isLoadingCities: _isLoadingCities,
        isLoadingRegions: _isLoadingRegions,
      ));
    }
  }

  /// Fetch jobs with current filters
  Future<void> fetchJobs({bool refresh = false}) async {
    if (refresh) {
      _currentPage = 1;
      emit(JobsLoading());
    }

    final result = await _repository.getJobs(
      page: _currentPage,
      keyword: _keyword,
      experienceFrom: _experienceFrom,
      experienceTo: _experienceTo,
      workPlaceId: _workPlaceId,
      countryId: _countryId,
      cityId: _cityId,
      regionId: _regionId,
      categoryId: _categoryId,
      typeId: _typeId,
      datePosted: _datePosted,
    );

    result.when(
      success: (response) {
        emit(JobsLoaded(
          jobs: response.data.jobs,
          meta: response.data.meta,
          hasMore: response.data.meta.hasMore,
          workPlaces: _workPlaces,
          categories: _categories,
          jobTypes: _jobTypes,
          countries: _countries,
          cities: _cities,
          regions: _regions,
          isLoadingCities: _isLoadingCities,
          isLoadingRegions: _isLoadingRegions,
        ));
      },
      failure: (exception) => emit(JobsError(exception)),
    );
  }

  /// Fetch more jobs (pagination)
  Future<void> fetchMoreJobs() async {
    if (_isFetchingMore) return;
    final currentState = state;
    if (currentState is! JobsLoaded || !currentState.hasMore) return;

    _isFetchingMore = true;
    _currentPage++;
    emit(JobsLoadingMore(currentState.jobs));

    final result = await _repository.getJobs(
      page: _currentPage,
      keyword: _keyword,
      experienceFrom: _experienceFrom,
      experienceTo: _experienceTo,
      workPlaceId: _workPlaceId,
      countryId: _countryId,
      cityId: _cityId,
      regionId: _regionId,
      categoryId: _categoryId,
      typeId: _typeId,
      datePosted: _datePosted,
    );

    result.when(
      success: (response) {
        final updatedJobs = List<JobApiModel>.from(currentState.jobs)..addAll(response.data.jobs);
        emit(JobsLoaded(
          jobs: updatedJobs,
          meta: response.data.meta,
          hasMore: response.data.meta.hasMore,
          workPlaces: _workPlaces,
          categories: _categories,
          jobTypes: _jobTypes,
          countries: _countries,
          cities: _cities,
          regions: _regions,
        ));
        _isFetchingMore = false;
      },
      failure: (_) {
        _currentPage--;
        emit(currentState);
        _isFetchingMore = false;
      },
    );
  }

  /// Set keyword filter
  void setKeyword(String? keyword) {
    _keyword = keyword;
    fetchJobs(refresh: true);
  }

  /// Set work place filter
  void setWorkPlace(int? workPlaceId) {
    _workPlaceId = workPlaceId;
    fetchJobs(refresh: true);
  }

  /// Set category filter
  void setCategory(int? categoryId) {
    _categoryId = categoryId;
    fetchJobs(refresh: true);
  }

  /// Set job type filter
  void setJobType(int? typeId) {
    _typeId = typeId;
    fetchJobs(refresh: true);
  }

  /// Set country filter and load cities
  void setCountry(int? countryId) {
    _countryId = countryId;
    _cityId = null;
    _regionId = null;
    _cities = [];
    _regions = [];
    
    if (countryId != null) {
      loadCities(countryId);
    }
  }

  /// Set city filter and load regions
  void setCity(int? cityId) {
    _cityId = cityId;
    _regionId = null;
    _regions = [];
    
    if (cityId != null) {
      loadRegions(cityId);
    }
  }

  /// Set region filter
  void setRegion(int? regionId) {
    _regionId = regionId;
  }

  /// Set location filters
  void setLocation({int? countryId, int? cityId, int? regionId}) {
    _countryId = countryId;
    _cityId = cityId;
    _regionId = regionId;
    fetchJobs(refresh: true);
  }

  /// Set experience range
  void setExperience({int? from, int? to}) {
    _experienceFrom = from;
    _experienceTo = to;
    fetchJobs(refresh: true);
  }

  /// Set date posted filter
  void setDatePosted(String? datePosted) {
    _datePosted = datePosted;
    fetchJobs(refresh: true);
  }

  /// Apply all filters at once
  void applyFilters({
    String? keyword,
    int? workPlaceId,
    int? categoryId,
    int? typeId,
    int? countryId,
    int? cityId,
    int? regionId,
    int? experienceFrom,
    int? experienceTo,
    String? datePosted,
  }) {
    _keyword = keyword ?? _keyword;
    _workPlaceId = workPlaceId;
    _categoryId = categoryId;
    _typeId = typeId;
    _countryId = countryId;
    _cityId = cityId;
    _regionId = regionId;
    _experienceFrom = experienceFrom;
    _experienceTo = experienceTo;
    _datePosted = datePosted;
    fetchJobs(refresh: true);
  }

  /// Clear all filters
  void clearFilters() {
    _keyword = null;
    _experienceFrom = null;
    _experienceTo = null;
    _workPlaceId = null;
    _countryId = null;
    _cityId = null;
    _regionId = null;
    _categoryId = null;
    _typeId = null;
    _datePosted = null;
    _cities = [];
    _regions = [];
    fetchJobs(refresh: true);
  }

  /// Check if any filter is active
  bool get hasActiveFilters =>
      _keyword != null ||
      _workPlaceId != null ||
      _categoryId != null ||
      _typeId != null ||
      _countryId != null ||
      _cityId != null ||
      _regionId != null ||
      _experienceFrom != null ||
      _experienceTo != null ||
      _datePosted != null;

  void retry() => fetchJobs(refresh: true);
}
