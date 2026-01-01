import '../../../../core/errors/api_exception.dart';
import '../../data/models/projects_extra_sections_response.dart';
import '../../data/models/project_search_response.dart';
import '../../data/models/project_search_criteria_response.dart';

abstract class ProjectsState {}

class ProjectsInitial extends ProjectsState {}

class ProjectsLoading extends ProjectsState {}

class ProjectsSearching extends ProjectsState {}

class ProjectsCriteriaLoading extends ProjectsState {}

class ProjectsLoaded extends ProjectsState {
  final List<ProjectRegionSection> sections;
  final int countryId;

  ProjectsLoaded({
    required this.sections,
    required this.countryId,
  });

  List<ProjectItem> get allProjects {
    return sections.expand((section) => section.projects).toList();
  }

  int get totalProjectsCount => allProjects.length;
  int get sectionsCount => sections.length;
}

class ProjectsSearchLoaded extends ProjectsState {
  final List<SearchProjectItem> projects;
  final String? keyword;
  final String? citySlug;
  final String? companySlug;
  final int? deliveryYear;
  final int countryId;

  ProjectsSearchLoaded({
    required this.projects,
    this.keyword,
    this.citySlug,
    this.companySlug,
    this.deliveryYear,
    required this.countryId,
  });

  int get totalProjectsCount => projects.length;
  
  bool get hasActiveFilters => 
      (keyword != null && keyword!.isNotEmpty) ||
      citySlug != null ||
      companySlug != null ||
      deliveryYear != null;
}

class ProjectsCriteriaLoaded extends ProjectsState {
  final ProjectSearchCriteriaData criteria;
  final List<SearchProjectItem> projects;
  final ProjectSearchMeta? meta;
  final String? keyword;
  final String? citySlug;
  final String? companySlug;
  final int? deliveryYear;
  final int countryId;
  final bool isLoadingMore;

  ProjectsCriteriaLoaded({
    required this.criteria,
    required this.projects,
    this.meta,
    this.keyword,
    this.citySlug,
    this.companySlug,
    this.deliveryYear,
    required this.countryId,
    this.isLoadingMore = false,
  });

  int get totalProjectsCount => meta?.total ?? projects.length;
  bool get hasMorePages => meta?.hasMorePages ?? false;
  int get currentPage => meta?.currentPage ?? 1;
  
  bool get hasActiveFilters => 
      (keyword != null && keyword!.isNotEmpty) ||
      citySlug != null ||
      companySlug != null ||
      deliveryYear != null;

  ProjectsCriteriaLoaded copyWith({
    ProjectSearchCriteriaData? criteria,
    List<SearchProjectItem>? projects,
    ProjectSearchMeta? meta,
    String? keyword,
    String? citySlug,
    String? companySlug,
    int? deliveryYear,
    int? countryId,
    bool? isLoadingMore,
    bool clearKeyword = false,
    bool clearCitySlug = false,
    bool clearCompanySlug = false,
    bool clearDeliveryYear = false,
    bool clearMeta = false,
  }) {
    return ProjectsCriteriaLoaded(
      criteria: criteria ?? this.criteria,
      projects: projects ?? this.projects,
      meta: clearMeta ? null : (meta ?? this.meta),
      keyword: clearKeyword ? null : (keyword ?? this.keyword),
      citySlug: clearCitySlug ? null : (citySlug ?? this.citySlug),
      companySlug: clearCompanySlug ? null : (companySlug ?? this.companySlug),
      deliveryYear: clearDeliveryYear ? null : (deliveryYear ?? this.deliveryYear),
      countryId: countryId ?? this.countryId,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }
}

class ProjectsError extends ProjectsState {
  final ApiException exception;

  ProjectsError(this.exception);
}
