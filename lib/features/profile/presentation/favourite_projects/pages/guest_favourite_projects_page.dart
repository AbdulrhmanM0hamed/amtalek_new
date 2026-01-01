import 'package:amtalek_new/core/services/service_locator.dart';
import 'package:amtalek_new/core/utils/theme/app_colors.dart';
import 'package:amtalek_new/core/utils/constant/font_manger.dart';
import 'package:amtalek_new/core/utils/constant/styles_manger.dart';
import 'package:amtalek_new/core/utils/widgets/custom_snackbar.dart';
import 'package:amtalek_new/core/utils/navigation/custom_page_route.dart';
import 'package:amtalek_new/core/network/app_state_service.dart';
import 'package:amtalek_new/features/projects/data/models/projects_extra_sections_response.dart';
import 'package:amtalek_new/features/projects/presentation/cubit/project_wishlist_cubit.dart';
import 'package:amtalek_new/features/projects/presentation/cubit/project_wishlist_state.dart';
import 'package:amtalek_new/features/projects/presentation/widgets/project_list_card.dart';
import 'package:amtalek_new/features/project_details/presentation/pages/project_details_page.dart';
import 'package:amtalek_new/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Page to display guest favourite projects (stored locally)
class GuestFavouriteProjectsPage extends StatefulWidget {
  const GuestFavouriteProjectsPage({super.key});

  @override
  State<GuestFavouriteProjectsPage> createState() => _GuestFavouriteProjectsPageState();
}

class _GuestFavouriteProjectsPageState extends State<GuestFavouriteProjectsPage> {
  late ProjectWishlistCubit _wishlistCubit;
  late AppStateService _appStateService;
  List<ProjectItem> _projects = [];

  @override
  void initState() {
    super.initState();
    _wishlistCubit = getIt<ProjectWishlistCubit>();
    _appStateService = getIt<AppStateService>();
    _loadProjects();
  }

  void _loadProjects() {
    setState(() {
      _projects = _wishlistCubit.getGuestFavoriteProjects();
    });
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final isLoggedIn = _appStateService.isLoggedIn();

    return BlocListener<ProjectWishlistCubit, ProjectWishlistState>(
      bloc: _wishlistCubit,
      listener: (context, state) {
        if (state is ProjectWishlistRemoved) {
          CustomSnackbar.showWarning(
            context: context,
            message: state.message,
          );
          _loadProjects();
        }
      },
      child: Scaffold(
        body: Container(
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
              _buildAppBar(loc, isLoggedIn),
              // Content
              Expanded(
                child: _projects.isEmpty
                    ? _buildEmptyState(loc)
                    : _buildProjectsList(),
              ),
            ],
          ),
        ),
      ),
    );
  }


  Widget _buildAppBar(AppLocalizations loc, bool isLoggedIn) {
    return Container(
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
            color: AppColors.primary.withValues(alpha: 0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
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
            if (_projects.isNotEmpty)
              Container(
                margin: const EdgeInsets.only(top: 16),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white.withValues(alpha: 0.3)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _StatItem(label: loc.profile_total, value: '${_projects.length}'),
                  ],
                ),
              ),
            // Guest notice
            if (!isLoggedIn && _projects.isNotEmpty)
              Container(
                margin: const EdgeInsets.only(top: 12),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.amber.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.amber.withValues(alpha: 0.5)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.info_outline, color: Colors.white, size: 18),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'سيتم مزامنة المفضلة مع حسابك عند تسجيل الدخول',
                        style: getRegularStyle(
                          fontSize: FontSize.size12,
                          fontFamily: FontConstant.cairo,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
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
            loc.no_projects,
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

  Widget _buildProjectsList() {
    return BlocBuilder<ProjectWishlistCubit, ProjectWishlistState>(
      bloc: _wishlistCubit,
      builder: (context, state) {
        final togglingProjectId = state is ProjectWishlistToggling
            ? state.projectId
            : null;

        return ListView.builder(
          itemCount: _projects.length,
          itemBuilder: (context, index) {
            final project = _projects[index];
            final isToggling = togglingProjectId == project.id;

            return ProjectListCard(
              project: project,
              isFavorite: true,
              isTogglingFavorite: isToggling,
              onTap: () {
                Navigator.push(
                  context,
                  PageRoutes.slideAuto(
                    page: ProjectDetailsWrapper(projectId: project.id),
                    context: context,
                  ),
                );
              },
              onFavoriteTap: () {
                _wishlistCubit.toggleWishlist(project.id, projectData: project);
              },
            );
          },
        );
      },
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;

  const _StatItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: getBoldStyle(
            fontSize: FontSize.size20,
            fontFamily: FontConstant.cairo,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: getRegularStyle(
            fontSize: FontSize.size12,
            fontFamily: FontConstant.cairo,
            color: Colors.white.withValues(alpha: 0.9),
          ),
        ),
      ],
    );
  }
}
