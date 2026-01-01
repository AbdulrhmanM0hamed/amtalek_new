import '../../../../core/errors/api_exception.dart';
import '../../data/models/project_details_response.dart';
import '../../data/models/project_specs_response.dart';

abstract class ProjectDetailsState {}

class ProjectDetailsInitial extends ProjectDetailsState {}

class ProjectDetailsLoading extends ProjectDetailsState {}

class ProjectDetailsLoaded extends ProjectDetailsState {
  final ProjectDetailsData details;
  final List<String> sliderImages;
  final String description;
  final ProjectSpecsData? specs;
  final bool isLoadingSpecs;
  final bool isLoadingDescription;

  ProjectDetailsLoaded({
    required this.details,
    required this.sliderImages,
    required this.description,
    this.specs,
    this.isLoadingSpecs = false,
    this.isLoadingDescription = false,
  });

  ProjectDetailsLoaded copyWith({
    ProjectDetailsData? details,
    List<String>? sliderImages,
    String? description,
    ProjectSpecsData? specs,
    bool? isLoadingSpecs,
    bool? isLoadingDescription,
  }) {
    return ProjectDetailsLoaded(
      details: details ?? this.details,
      sliderImages: sliderImages ?? this.sliderImages,
      description: description ?? this.description,
      specs: specs ?? this.specs,
      isLoadingSpecs: isLoadingSpecs ?? this.isLoadingSpecs,
      isLoadingDescription: isLoadingDescription ?? this.isLoadingDescription,
    );
  }
}

class ProjectDetailsError extends ProjectDetailsState {
  final ApiException exception;

  ProjectDetailsError(this.exception);
}
