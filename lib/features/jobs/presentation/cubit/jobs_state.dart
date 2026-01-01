import '../../../../core/errors/api_exception.dart';
import '../../../location/data/models/country_model.dart';
import '../../../location/data/models/city_model.dart';
import '../../../location/data/models/region_model.dart';
import '../../data/models/job_api_model.dart';
import '../../data/models/jobs_response.dart';
import '../../data/models/job_filter_models.dart';

abstract class JobsState {}

class JobsInitial extends JobsState {}

class JobsLoading extends JobsState {}

class JobsLoadingMore extends JobsState {
  final List<JobApiModel> currentJobs;
  JobsLoadingMore(this.currentJobs);
}

class JobsLoaded extends JobsState {
  final List<JobApiModel> jobs;
  final JobsPaginationMeta meta;
  final bool hasMore;
  final List<JobWorkPlaceFilter> workPlaces;
  final List<JobCategoryFilter> categories;
  final List<JobTypeFilter> jobTypes;
  final List<CountryModel> countries;
  final List<CityModel> cities;
  final List<RegionModel> regions;
  final bool isLoadingCities;
  final bool isLoadingRegions;

  JobsLoaded({
    required this.jobs,
    required this.meta,
    required this.hasMore,
    this.workPlaces = const [],
    this.categories = const [],
    this.jobTypes = const [],
    this.countries = const [],
    this.cities = const [],
    this.regions = const [],
    this.isLoadingCities = false,
    this.isLoadingRegions = false,
  });

  JobsLoaded copyWith({
    List<JobApiModel>? jobs,
    JobsPaginationMeta? meta,
    bool? hasMore,
    List<JobWorkPlaceFilter>? workPlaces,
    List<JobCategoryFilter>? categories,
    List<JobTypeFilter>? jobTypes,
    List<CountryModel>? countries,
    List<CityModel>? cities,
    List<RegionModel>? regions,
    bool? isLoadingCities,
    bool? isLoadingRegions,
  }) {
    return JobsLoaded(
      jobs: jobs ?? this.jobs,
      meta: meta ?? this.meta,
      hasMore: hasMore ?? this.hasMore,
      workPlaces: workPlaces ?? this.workPlaces,
      categories: categories ?? this.categories,
      jobTypes: jobTypes ?? this.jobTypes,
      countries: countries ?? this.countries,
      cities: cities ?? this.cities,
      regions: regions ?? this.regions,
      isLoadingCities: isLoadingCities ?? this.isLoadingCities,
      isLoadingRegions: isLoadingRegions ?? this.isLoadingRegions,
    );
  }
}

class JobsError extends JobsState {
  final ApiException exception;
  JobsError(this.exception);
}
