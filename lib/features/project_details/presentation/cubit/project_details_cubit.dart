import 'package:flutter_bloc/flutter_bloc.dart';
import 'dart:developer' as developer;
import '../../data/repo/project_details_repository.dart';
import '../../data/models/project_sliders_response.dart';
import '../../data/models/project_description_response.dart';
import '../../data/models/project_specs_response.dart';
import 'project_details_state.dart';

class ProjectDetailsCubit extends Cubit<ProjectDetailsState> {
  final ProjectDetailsRepository _repository;
  int? _currentProjectId;

  ProjectDetailsCubit(this._repository) : super(ProjectDetailsInitial());

  int? get currentProjectId => _currentProjectId;

  /// Load all project details (main info + sliders + description + specs)
  Future<void> loadProjectDetails(int projectId) async {
    _currentProjectId = projectId;
    emit(ProjectDetailsLoading());

    developer.log(
      '[ProjectDetailsCubit] Loading project details for ID: $projectId',
      name: 'ProjectDetailsCubit',
    );

    // Load main details first
    final detailsResult = await _repository.getProjectDetails(projectId);

    await detailsResult.when(
      success: (detailsResponse) async {
        developer.log(
          '[ProjectDetailsCubit] Main details loaded: ${detailsResponse.data.name}',
          name: 'ProjectDetailsCubit',
        );

        // Load sliders in parallel with description and specs
        final slidersResult = await _repository.getProjectSliders(projectId);
        final descriptionResult = await _repository.getProjectDescription(projectId);
        final specsResult = await _repository.getProjectSpecs(projectId);

        List<String> sliderImages = [detailsResponse.data.primaryImage];
        String description = '';
        ProjectSpecsData? specs;

        // Process sliders
        slidersResult.when(
          success: (ProjectSlidersResponse slidersResponse) {
            if (slidersResponse.imageUrls.isNotEmpty) {
              sliderImages = slidersResponse.imageUrls;
            }
            developer.log(
              '[ProjectDetailsCubit] Loaded ${sliderImages.length} slider images',
              name: 'ProjectDetailsCubit',
            );
          },
          failure: (e) {
            developer.log(
              '[ProjectDetailsCubit] Failed to load sliders: ${e.message}',
              name: 'ProjectDetailsCubit',
            );
          },
        );

        // Process description
        descriptionResult.when(
          success: (ProjectDescriptionResponse descResponse) {
            description = descResponse.data.description;
            developer.log(
              '[ProjectDetailsCubit] Description loaded (${description.length} chars)',
              name: 'ProjectDetailsCubit',
            );
          },
          failure: (e) {
            developer.log(
              '[ProjectDetailsCubit] Failed to load description: ${e.message}',
              name: 'ProjectDetailsCubit',
            );
          },
        );

        // Process specs
        specsResult.when(
          success: (ProjectSpecsResponse specsResponse) {
            specs = specsResponse.data;
            developer.log(
              '[ProjectDetailsCubit] Specs loaded - ${specsResponse.data.amenities.length} amenities, ${specsResponse.data.paymentPlans.length} payment plans',
              name: 'ProjectDetailsCubit',
            );
          },
          failure: (e) {
            developer.log(
              '[ProjectDetailsCubit] Failed to load specs: ${e.message}',
              name: 'ProjectDetailsCubit',
            );
          },
        );

        emit(ProjectDetailsLoaded(
          details: detailsResponse.data,
          sliderImages: sliderImages,
          description: description,
          specs: specs,
        ));
      },
      failure: (exception) {
        developer.log(
          '[ProjectDetailsCubit] Error loading project details: ${exception.message}',
          name: 'ProjectDetailsCubit',
        );
        emit(ProjectDetailsError(exception));
      },
    );
  }

  /// Retry loading project details
  void retry() {
    if (_currentProjectId != null) {
      loadProjectDetails(_currentProjectId!);
    }
  }
}
