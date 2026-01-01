import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/animations/custom_progress_indcator.dart';
import '../../../../core/utils/navigation/custom_page_route.dart';
import '../../../../core/services/service_locator.dart';
import '../../../../generated/app_localizations.dart';
import '../../../home/presentation/widgets/property_card_new.dart';
import '../../../property_details/presentation/cubit/wishlist_cubit.dart';
import '../cubit/project_properties_cubit.dart';
import '../cubit/project_properties_state.dart';
import '../pages/project_all_properties_page.dart';
import '../../data/repo/project_details_repository.dart';

class ProjectPropertiesSection extends StatefulWidget {
  final int projectId;
  final String projectName;

  const ProjectPropertiesSection({
    super.key,
    required this.projectId,
    this.projectName = '',
  });

  @override
  State<ProjectPropertiesSection> createState() => _ProjectPropertiesSectionState();
}

class _ProjectPropertiesSectionState extends State<ProjectPropertiesSection> {
  late ProjectPropertiesCubit _cubit;

  @override
  void initState() {
    super.initState();
    _cubit = ProjectPropertiesCubit(getIt<ProjectDetailsRepository>());
    _cubit.loadProjectProperties(widget.projectId);
  }

  @override
  void dispose() {
    _cubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return BlocProvider.value(
      value: _cubit,
      child: BlocBuilder<ProjectPropertiesCubit, ProjectPropertiesState>(
        builder: (context, state) {
          if (state is ProjectPropertiesLoading) {
            return _buildLoadingState();
          }

          if (state is ProjectPropertiesError) {
            return const SizedBox.shrink();
          }

          if (state is ProjectPropertiesLoaded) {
            if (state.properties.isEmpty) {
              return const SizedBox.shrink();
            }

            return _buildPropertiesSection(context, state, l10n);
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildLoadingState() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      height: 100,
      child: const Center(
        child: CustomProgressIndicator(),
      ),
    );
  }

  Widget _buildPropertiesSection(
    BuildContext context,
    ProjectPropertiesLoaded state,
    AppLocalizations? l10n,
  ) {
    return BlocProvider.value(
      value: getIt<WishlistCubit>(),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Section Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          AppColors.primary,
                          AppColors.primary.withValues(alpha:0.7),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.home_work_outlined,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n?.project_properties ?? 'عقارات المشروع',
                          style: getBoldStyle(
                            fontFamily: FontConstant.cairo,
                            fontSize: FontSize.size18,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        Text(
                          '${state.meta.total} ${l10n?.property ?? 'عقار'}',
                          style: getRegularStyle(
                            fontFamily: FontConstant.cairo,
                            fontSize: FontSize.size12,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // View All Button
                  TextButton(
                    onPressed: () => _navigateToAllProperties(context),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          l10n?.view_all ?? 'عرض الكل',
                          style: getMediumStyle(
                            fontFamily: FontConstant.cairo,
                            fontSize: FontSize.size14,
                            color: AppColors.primary,
                          ),
                        ),
                        const SizedBox(width: 4),
                        const Icon(
                          Icons.arrow_forward_ios,
                          size: 14,
                          color: AppColors.primary,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Properties List (Horizontal Scroll)
            SizedBox(
              height: 300,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: state.properties.length > 5 ? 5 : state.properties.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsetsDirectional.only(
                      end: index < state.properties.length - 1 ? 12 : 0,
                    ),
                    child: PropertyCardNew(
                      property: state.properties[index],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _navigateToAllProperties(BuildContext context) {
    Navigator.push(
      context,
      PageRoutes.slideAuto(
        page: ProjectAllPropertiesPage(
          projectId: widget.projectId,
          projectName: widget.projectName,
        ),
        context: context,
      ),
    );
  }
}
