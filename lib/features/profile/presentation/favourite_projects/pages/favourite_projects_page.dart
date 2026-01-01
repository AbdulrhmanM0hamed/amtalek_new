import 'package:amtalek_new/core/services/service_locator.dart';
import 'package:amtalek_new/core/utils/theme/app_colors.dart';
import 'package:amtalek_new/core/utils/constant/font_manger.dart';
import 'package:amtalek_new/core/utils/constant/styles_manger.dart';
import 'package:amtalek_new/core/utils/widgets/custom_snackbar.dart';
import 'package:amtalek_new/features/profile/presentation/favourite_projects/cubit/favourite_projects_cubit.dart';
import 'package:amtalek_new/features/profile/presentation/favourite_projects/cubit/favourite_projects_state.dart';
import 'package:amtalek_new/features/profile/presentation/favourite_projects/widgets/favourite_project_card.dart';
import 'package:amtalek_new/features/projects/presentation/cubit/project_wishlist_cubit.dart';
import 'package:amtalek_new/features/projects/presentation/cubit/project_wishlist_state.dart';
import 'package:amtalek_new/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';

class FavouriteProjectsPage extends StatelessWidget {
  const FavouriteProjectsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => getIt<FavouriteProjectsCubit>()..loadProjects(),
        ),
        BlocProvider.value(
          value: getIt<ProjectWishlistCubit>(),
        ),
      ],
      child: const _FavouriteProjectsView(),
    );
  }
}

class _FavouriteProjectsView extends StatefulWidget {
  const _FavouriteProjectsView();

  @override
  State<_FavouriteProjectsView> createState() => _FavouriteProjectsViewState();
}

class _FavouriteProjectsViewState extends State<_FavouriteProjectsView> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      context.read<FavouriteProjectsCubit>().loadMore();
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Scaffold(
      body: BlocListener<ProjectWishlistCubit, ProjectWishlistState>(
        listener: (context, state) {
          if (state is ProjectWishlistRemoved) {
            CustomSnackbar.showWarning(
              context: context, 
              message: loc.project_removed_from_wishlist,
            );
            // Remove project from list locally without reloading
            context.read<FavouriteProjectsCubit>().removeProjectLocally(state.projectId);
          } else if (state is ProjectWishlistError) {
            CustomSnackbar.showError(context: context, message: state.message);
          }
        },
        child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.primary.withValues(alpha:0.05), Colors.white],
            stops: const [0.0, 0.3],
          ),
        ),
        child: Column(
          children: [
            // Premium App Bar
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [AppColors.primary, AppColors.primarySecondary],
                ),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(24),
                  bottomRight: Radius.circular(24),
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF6366F1).withValues(alpha:0.3),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.arrow_back_ios,
                          color: Colors.white,
                        ),
                        onPressed: () => Navigator.pop(context),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          loc.profile_favourite_projects,
                          style: getBoldStyle(
                            fontSize: FontSize.size20,
                            fontFamily: FontConstant.cairo,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),

                  // Stats Summary
                  BlocBuilder<FavouriteProjectsCubit, FavouriteProjectsState>(
                    builder: (context, state) {
                      if (state is FavouriteProjectsSuccess) {
                        // final totalViews = state.projects.fold<int>(
                        //   0,
                        //   (sum, project) => sum + project.views,
                        // );
                        final totalUnits = state.projects.fold<int>(
                          0,
                          (sum, project) => sum + project.propertiesCount,
                        );
                        return Container(
                          margin: const EdgeInsets.only(top: 16),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha:0.15),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: Colors.white.withValues(alpha:0.3),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              _StatItem(
                                icon: Icons.apartment,
                                label: loc.profile_total,
                                value: '${state.meta.total}',
                              ),
                              // Container(
                              //   width: 1,
                              //   height: 40,
                              //   color: Colors.white.withValues(alpha:0.3),
                              // ),
                              // _StatItem(
                              //   icon: Icons.visibility,
                              //   label: loc.views,
                              //   value: '$totalViews',
                              // ),
                              Container(
                                width: 1,
                                height: 40,
                                color: Colors.white.withValues(alpha:0.3),
                              ),
                              _StatItem(
                                icon: Icons.home_work,
                                label: loc.property,
                                value: '$totalUnits',
                              ),
                            ],
                          ),
                        );
                      }
                      return const SizedBox.shrink();
                    },
                  ),
                ],
              ),
            ),

            // Content
            Expanded(
              child: BlocBuilder<FavouriteProjectsCubit, FavouriteProjectsState>(
                builder: (context, state) {
                  if (state is FavouriteProjectsLoading) {
                    return _buildLoadingList();
                  } else if (state is FavouriteProjectsSuccess) {
                    if (state.projects.isEmpty) {
                      return _buildEmptyState(loc);
                    }
                    return _buildProjectsList(state);
                  } else if (state is FavouriteProjectsError) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.error_outline,
                            size: 60,
                            color: AppColors.errorRed,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            state.message,
                            style: getMediumStyle(
                              color: AppColors.textSecondary,
                              fontFamily: FontConstant.cairo,
                            ),
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton.icon(
                            onPressed: () =>
                                context.read<FavouriteProjectsCubit>().loadProjects(),
                            icon: const Icon(Icons.refresh),
                            label: Text(loc.retry),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF6366F1),
                              foregroundColor: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            ),
          ],
        ),
      ),
    ));
  }

  Widget _buildLoadingList() {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: 3,
      separatorBuilder: (_, __) => const SizedBox(height: 16),
      itemBuilder: (_, __) => Shimmer.fromColors(
        baseColor: Colors.grey[300]!,
        highlightColor: Colors.grey[100]!,
        child: Container(
          height: 350,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState(AppLocalizations loc) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.apartment_outlined, size: 80, color: Colors.grey[300]),
          const SizedBox(height: 16),
          Text(
            loc.properties_empty_title,
            style: getBoldStyle(
              fontSize: FontSize.size18,
              fontFamily: FontConstant.cairo,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            loc.profile_no_favourite_projects,
            style: getRegularStyle(
              fontSize: FontSize.size14,
              fontFamily: FontConstant.cairo,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProjectsList(FavouriteProjectsSuccess state) {
    return ListView.separated(
      controller: _scrollController,
      padding: const EdgeInsets.all(16),
      itemCount: state.projects.length + (state.isLoadingMore ? 1 : 0),
      separatorBuilder: (_, __) => const SizedBox(height: 16),
      itemBuilder: (context, index) {
        if (index == state.projects.length) {
          return Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            child: Container(
              height: 350,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
              ),
            ),
          );
        }
        return FavouriteProjectCard(project: state.projects[index]);
      },
    );
  }
}

class _StatItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _StatItem({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 20),
        const SizedBox(height: 4),
        Text(
          value,
          style: getBoldStyle(
            fontSize: FontSize.size18,
            fontFamily: FontConstant.cairo,
            color: Colors.white,
          ),
        ),
        Text(
          label,
          style: getRegularStyle(
            fontSize: FontSize.size11,
            fontFamily: FontConstant.cairo,
            color: Colors.white.withValues(alpha:0.9),
          ),
        ),
      ],
    );
  }
}
