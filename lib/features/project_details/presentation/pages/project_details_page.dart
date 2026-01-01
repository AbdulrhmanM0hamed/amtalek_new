import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/services/service_locator.dart';
import '../../../../core/utils/animations/custom_progress_indcator.dart';
import '../../../../core/error_widgets/api_error_widget.dart';
import '../cubit/project_details_cubit.dart';
import '../cubit/project_details_state.dart';
import 'project_details_content.dart';

/// Wrapper page that handles loading project details from API
class ProjectDetailsWrapper extends StatelessWidget {
  final int projectId;
  final String? projectName;

  const ProjectDetailsWrapper({
    super.key,
    required this.projectId,
    this.projectName,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<ProjectDetailsCubit>()..loadProjectDetails(projectId),
      child: Scaffold(
        body: BlocBuilder<ProjectDetailsCubit, ProjectDetailsState>(
          builder: (context, state) {
            if (state is ProjectDetailsLoading) {
              return const _LoadingView();
            }

            if (state is ProjectDetailsError) {
              return ApiErrorWidget(
                exception: state.exception,
                onRetry: () => context.read<ProjectDetailsCubit>().retry(),
              );
            }

            if (state is ProjectDetailsLoaded) {
              return ProjectDetailsContent(
                details: state.details,
                sliderImages: state.sliderImages,
                description: state.description,
                specs: state.specs,
              );
            }

            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}

class _LoadingView extends StatelessWidget {
  const _LoadingView();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CustomProgressIndicator(),
    );
  }
}
