import '../../../../core/errors/api_exception.dart';
import '../../../../core/models/property_card_model.dart';
import '../../data/models/project_properties_response.dart';

abstract class ProjectPropertiesState {}

class ProjectPropertiesInitial extends ProjectPropertiesState {}

class ProjectPropertiesLoading extends ProjectPropertiesState {}

class ProjectPropertiesLoaded extends ProjectPropertiesState {
  final List<PropertyCardModel> properties;
  final ProjectPropertiesMeta meta;
  final bool isLoadingMore;

  ProjectPropertiesLoaded({
    required this.properties,
    required this.meta,
    this.isLoadingMore = false,
  });

  bool get hasMorePages => meta.currentPage < meta.lastPage;

  ProjectPropertiesLoaded copyWith({
    List<PropertyCardModel>? properties,
    ProjectPropertiesMeta? meta,
    bool? isLoadingMore,
  }) {
    return ProjectPropertiesLoaded(
      properties: properties ?? this.properties,
      meta: meta ?? this.meta,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }
}

class ProjectPropertiesError extends ProjectPropertiesState {
  final ApiException exception;

  ProjectPropertiesError(this.exception);
}
