import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/common/custom_app_bar.dart';
import '../../../../core/utils/widgets/custom_snackbar.dart';
import '../../../../core/utils/navigation/custom_page_route.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../../../core/utils/animations/custom_progress_indcator.dart';
import '../../../../core/error_widgets/api_error_widget.dart';
import '../../../../core/services/service_locator.dart';
import '../../../../generated/app_localizations.dart';
import '../../data/models/project_search_criteria_response.dart';
import '../../data/models/project_search_response.dart';
import '../../data/models/projects_extra_sections_response.dart';
import '../cubit/projects_cubit.dart';
import '../cubit/projects_state.dart';
import '../cubit/project_wishlist_cubit.dart';
import '../cubit/project_wishlist_state.dart';
import '../widgets/projects_search_bar.dart';
import '../widgets/projects_results_header.dart';
import '../widgets/projects_empty_state.dart';
import '../widgets/project_list_card.dart';
import '../widgets/projects_shimmer.dart';
import '../../../project_details/presentation/pages/project_details_page.dart';

class ProjectsPage extends StatefulWidget {
  const ProjectsPage({super.key});

  @override
  State<ProjectsPage> createState() => _ProjectsPageState();
}

class _ProjectsPageState extends State<ProjectsPage> with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late ProjectsCubit _projectsCubit;
  late ScrollController _scrollController;
  final TextEditingController _searchController = TextEditingController();
  bool _showFilters = true;

  @override
  void initState() {
    super.initState();
    _projectsCubit = getIt<ProjectsCubit>()..fetchProjectsWithCriteria();
    _scrollController = ScrollController();
    _scrollController.addListener(_onScroll);
    _initAnimations();
  }

  void _onScroll() {
    // Hide/show filters based on scroll
    if (_scrollController.offset > 50 && _showFilters) {
      setState(() => _showFilters = false);
    } else if (_scrollController.offset <= 50 && !_showFilters) {
      setState(() => _showFilters = true);
    }
    
    // Load more when reaching bottom
    if (_scrollController.position.pixels >= 
        _scrollController.position.maxScrollExtent - 200) {
      _projectsCubit.loadMoreProjects();
    }
  }

  void _initAnimations() {
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _animationController, curve: Curves.easeOutBack));

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _searchController.dispose();
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _projectsCubit.close();
    super.dispose();
  }

  void _onSearchChanged(String value) {
    _projectsCubit.searchWithDebounce(keyword: value);
  }

  void _clearFilters() {
    _searchController.clear();
    _projectsCubit.clearFilters();
  }

  String _getFilterDescription(ProjectsCriteriaLoaded state, AppLocalizations loc) {
    final parts = <String>[];
    if (state.keyword != null && state.keyword!.isNotEmpty) {
      parts.add('"${state.keyword}"');
    }
    if (state.citySlug != null) {
      final city = state.criteria.cities.firstWhere(
        (c) => c.slug == state.citySlug,
        orElse: () => const SearchCriteriaCity(
          id: 0, webImage: '', mobileImage: '', title: '', titleEn: '', titleAr: '', slug: '',
        ),
      );
      if (city.title.isNotEmpty) parts.add(city.title);
    }
    if (state.companySlug != null) {
      final company = state.criteria.companies.firstWhere(
        (c) => c.slug == state.companySlug,
        orElse: () => const SearchCriteriaCompany(
          id: 0, vendorType: '', companyName: '', slug: '', logo: '',
        ),
      );
      if (company.companyName.isNotEmpty) parts.add(company.companyName);
    }
    if (state.deliveryYear != null) {
      parts.add('${state.deliveryYear}');
    }
    return parts.join(' • ');
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: _projectsCubit),
        BlocProvider.value(value: getIt<ProjectWishlistCubit>()),
      ],
      child: Scaffold(
        backgroundColor: Colors.grey[50],
        appBar: CustomAppBar(title: loc.projects),
        body: FadeTransition(
          opacity: _fadeAnimation,
          child: SlideTransition(
            position: _slideAnimation,
            child: SafeArea(child: _buildBody(context)),
          ),
        ),
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    return BlocListener<ProjectWishlistCubit, ProjectWishlistState>(
      listener: _handleWishlistState,
      child: BlocConsumer<ProjectsCubit, ProjectsState>(
        listener: _handleProjectsState,
        builder: (context, state) {
          if (state is ProjectsLoading || state is ProjectsCriteriaLoading) {
            return const ProjectsShimmer();
          }

          if (state is ProjectsError) {
            return ApiErrorWidget(
              exception: state.exception,
              onRetry: () => _projectsCubit.retry(),
            );
          }

          if (state is ProjectsCriteriaLoaded) {
            return _buildCriteriaContent(context, state);
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }

  void _handleWishlistState(BuildContext context, ProjectWishlistState state) {
    final loc = AppLocalizations.of(context)!;
    if (state is ProjectWishlistAdded) {
      CustomSnackbar.showSuccess(context: context, message: loc.project_added_to_wishlist);
    } else if (state is ProjectWishlistRemoved) {
      CustomSnackbar.showWarning(context: context, message: loc.project_removed_from_wishlist);
    } else if (state is ProjectWishlistError) {
      CustomSnackbar.showError(context: context, message: state.message);
    }
  }

  void _handleProjectsState(BuildContext context, ProjectsState state) {
    if (state is ProjectsCriteriaLoaded) {
      if (state.keyword != _searchController.text) {
        _searchController.text = state.keyword ?? '';
      }
    }
  }


  Widget _buildCriteriaContent(BuildContext context, ProjectsCriteriaLoaded state) {
    final loc = AppLocalizations.of(context)!;
    
    return Column(
      children: [
        // Search bar
        ProjectsSearchBar(
          controller: _searchController,
          searchQuery: state.keyword ?? '',
          hasActiveFilters: state.hasActiveFilters,
          onClearFilters: _clearFilters,
          onSearchChanged: _onSearchChanged,
        ),
        
        // Collapsible filters
        AnimatedSize(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          child: _showFilters
              ? Column(
                  children: [
                    // Cities filter
                    _ProjectsCitiesFilter(
                      cities: state.criteria.cities,
                      selectedCitySlug: state.citySlug,
                      onCitySelected: (slug) => _projectsCubit.setCityFilter(slug),
                    ),
                    // Companies filter
                    _ProjectsCompaniesFilter(
                      companies: state.criteria.companies,
                      selectedCompanySlug: state.companySlug,
                      onCompanySelected: (slug) => _projectsCubit.setCompanyFilter(slug),
                    ),
                    // Delivery years filter
                    _ProjectsDeliveryYearsFilter(
                      years: state.criteria.deliveryYears,
                      selectedYear: state.deliveryYear,
                      onYearSelected: (year) => _projectsCubit.setDeliveryYearFilter(year),
                    ),
                  ],
                )
              : const SizedBox.shrink(),
        ),
        
        // Results header with total count
        ProjectsResultsHeader(
          count: state.totalProjectsCount,
          hasFilters: state.hasActiveFilters,
          filterDescription: _getFilterDescription(state, loc),
          onClearFilters: _clearFilters,
        ),
        
        // Projects list
        Expanded(
          child: RefreshIndicator(
            onRefresh: () async => _projectsCubit.fetchProjectsWithCriteria(),
            color: AppColors.primary,
            child: state.projects.isEmpty
                ? ProjectsNoResultsState(onClearFilters: _clearFilters)
                : _buildProjectsList(state),
          ),
        ),
      ],
    );
  }

  Widget _buildProjectsList(ProjectsCriteriaLoaded state) {
    return BlocBuilder<ProjectWishlistCubit, ProjectWishlistState>(
      builder: (context, wishlistState) {
        final wishlistCubit = context.read<ProjectWishlistCubit>();
        final togglingId = wishlistState is ProjectWishlistToggling
            ? wishlistState.projectId
            : null;

        return ListView.builder(
          controller: _scrollController,
          padding: const EdgeInsets.only(top: 8, bottom: 100),
          itemCount: state.projects.length + (state.hasMorePages ? 1 : 0),
          itemBuilder: (context, index) {
            // Loading indicator at the bottom
            if (index == state.projects.length) {
              return _buildLoadingIndicator(state.isLoadingMore);
            }
            
            final project = state.projects[index];
            
            if (!wishlistCubit.isTracked(project.id)) {
              wishlistCubit.setInitialFavoriteStatus(project.id, project.isFav);
            }
            
            final isFavorite = wishlistCubit.isFavorite(project.id);

            return _SearchProjectCard(
              project: project,
              isFavorite: isFavorite,
              isTogglingFavorite: togglingId == project.id,
              onFavoriteTap: () => wishlistCubit.toggleWishlist(project.id),
            );
          },
        );
      },
    );
  }

  Widget _buildLoadingIndicator(bool isLoading) {
    return Container(
      padding: const EdgeInsets.all(16),
      alignment: Alignment.center,
      child: isLoading
          ? const CustomProgressIndicator( size: 80,)
          : const SizedBox.shrink(),
    );
  }
}

/// Cities filter widget
class _ProjectsCitiesFilter extends StatelessWidget {
  final List<SearchCriteriaCity> cities;
  final String? selectedCitySlug;
  final ValueChanged<String?> onCitySelected;

  const _ProjectsCitiesFilter({
    required this.cities,
    required this.selectedCitySlug,
    required this.onCitySelected,
  });

  @override
  Widget build(BuildContext context) {
    if (cities.isEmpty) return const SizedBox.shrink();
    final loc = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).languageCode;

    return Container(
      height: 50,
      color: Colors.grey[50],
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: cities.length + 1,
        itemBuilder: (context, index) {
          final isAll = index == 0;
          final city = isAll ? null : cities[index - 1];
          final isSelected = isAll 
              ? selectedCitySlug == null 
              : city?.slug == selectedCitySlug;

          return Padding(
            padding: const EdgeInsets.only(left: 8),
            child: GestureDetector(
              onTap: () => onCitySelected(city?.slug),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary : Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isSelected ? AppColors.primary : Colors.grey[300]!,
                  ),
                ),
                child: Text(
                  isAll ? loc.all : city!.getLocalizedTitle(locale),
                  style: getMediumStyle(
                    fontFamily: FontConstant.cairo,
                    fontSize: FontSize.size12,
                    color: isSelected ? Colors.white : AppColors.textSecondary,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Companies filter widget
class _ProjectsCompaniesFilter extends StatelessWidget {
  final List<SearchCriteriaCompany> companies;
  final String? selectedCompanySlug;
  final ValueChanged<String?> onCompanySelected;

  const _ProjectsCompaniesFilter({
    required this.companies,
    required this.selectedCompanySlug,
    required this.onCompanySelected,
  });

  @override
  Widget build(BuildContext context) {
    if (companies.isEmpty) return const SizedBox.shrink();
    final loc = AppLocalizations.of(context)!;

    return Container(
      height: 100,
      color: Colors.grey[50],
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: companies.length + 1,
        itemBuilder: (context, index) {
          final isAll = index == 0;
          final company = isAll ? null : companies[index - 1];
          final isSelected = isAll 
              ? selectedCompanySlug == null 
              : company?.slug == selectedCompanySlug;

          return Padding(
            padding: const EdgeInsets.only(left: 8),
            child: GestureDetector(
              onTap: () => onCompanySelected(company?.slug),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 90,
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary.withValues(alpha: 0.1) : Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isSelected ? AppColors.primary : Colors.grey[300]!,
                    width: isSelected ? 2 : 1,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (isAll) ...[
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: isSelected ? AppColors.primary : Colors.grey[200],
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.apps_rounded,
                          size: 18,
                          color: isSelected ? Colors.white : Colors.grey[600],
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        loc.all,
                        style: getMediumStyle(
                          fontFamily: FontConstant.cairo,
                          fontSize: FontSize.size10,
                          color: isSelected ? AppColors.primary : AppColors.textSecondary,
                        ),
                      ),
                    ] else ...[
                      Container(
                        width: 45,
                        height: 45,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: isSelected ? AppColors.primary : Colors.grey[300]!,
                            width: 2,
                          ),
                        ),
                        child: ClipOval(
                          child: CachedNetworkImage(
                            imageUrl: company!.logo,
                            fit: BoxFit.cover,
                            placeholder: (context, url) => Container(
                              color: Colors.grey[200],
                              child: Icon(Icons.business, size: 18, color: Colors.grey[400]),
                            ),
                            errorWidget: (context, url, error) => Container(
                              color: Colors.grey[200],
                              child: Icon(Icons.business, size: 18, color: Colors.grey[400]),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: Text(
                          company.companyName,
                          style: getMediumStyle(
                            fontFamily: FontConstant.cairo,
                            fontSize: FontSize.size10,
                            color: isSelected ? AppColors.primary : AppColors.textSecondary,
                          ),
                          maxLines: 1,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}


/// Delivery years filter widget
class _ProjectsDeliveryYearsFilter extends StatelessWidget {
  final List<int> years;
  final int? selectedYear;
  final ValueChanged<int?> onYearSelected;

  const _ProjectsDeliveryYearsFilter({
    required this.years,
    required this.selectedYear,
    required this.onYearSelected,
  });

  @override
  Widget build(BuildContext context) {
    if (years.isEmpty) return const SizedBox.shrink();
    final loc = AppLocalizations.of(context)!;
    
    // Sort years
    final sortedYears = List<int>.from(years)..sort();

    return Container(
      height: 50,
      color: Colors.grey[50],
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: sortedYears.length + 1,
        itemBuilder: (context, index) {
          final isAll = index == 0;
          final year = isAll ? null : sortedYears[index - 1];
          final isSelected = isAll 
              ? selectedYear == null 
              : year == selectedYear;

          return Padding(
            padding: const EdgeInsets.only(left: 8),
            child: GestureDetector(
              onTap: () => onYearSelected(year),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary : Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isSelected ? AppColors.primary : Colors.grey[300]!,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (!isAll) ...[
                      Icon(
                        Icons.calendar_today,
                        size: 14,
                        color: isSelected ? Colors.white : AppColors.textSecondary,
                      ),
                      const SizedBox(width: 4),
                    ],
                    Text(
                      isAll ? loc.all : '$year',
                      style: getMediumStyle(
                        fontFamily: FontConstant.cairo,
                        fontSize: FontSize.size12,
                        color: isSelected ? Colors.white : AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Card widget for search results
class _SearchProjectCard extends StatelessWidget {
  final SearchProjectItem project;
  final bool isFavorite;
  final bool isTogglingFavorite;
  final VoidCallback onFavoriteTap;

  const _SearchProjectCard({
    required this.project,
    required this.isFavorite,
    required this.isTogglingFavorite,
    required this.onFavoriteTap,
  });

  @override
  Widget build(BuildContext context) {
    return ProjectListCard(
      project: _convertToProjectItem(project),
      isFavorite: isFavorite,
      isTogglingFavorite: isTogglingFavorite,
      onTap: () {
        Navigator.push(
          context,
          PageRoutes.slideAuto(
            page: ProjectDetailsWrapper(projectId: project.id),
            context: context,
          ),
        );
      },
      onFavoriteTap: onFavoriteTap,
    );
  }

  ProjectItem _convertToProjectItem(SearchProjectItem searchProject) {
    return ProjectItem(
      id: searchProject.id,
      isFav: searchProject.isFav,
      listingNumber: searchProject.listingNumber,
      name: searchProject.name,
      slug: searchProject.slug,
      primaryImage: searchProject.primaryImage,
      views: searchProject.views,
      developerStartPrice: searchProject.developerStartPrice,
      resaleStartPrice: searchProject.resaleStartPrice,
      country: searchProject.country,
      city: searchProject.city,
      region: searchProject.region,
      subRegion: searchProject.subRegion,
      propertiesCount: searchProject.propertiesCount,
      companyData: ProjectCompanyData(
        id: searchProject.companyData.id,
        location: null,
        isFav: false,
        vendorType: 'developer',
        companyName: searchProject.companyData.companyName,
        companyPhone: '',
        companyEmail: '',
        slug: '',
        logo: searchProject.companyData.logo,
        bio: '',
        rate: 0,
        hasPackage: 'no',
        counters: const ProjectCompanyCounters(
          allProperties: 0,
          forSaleProperties: 0,
          forRentProperties: 0,
          allProjects: 0,
          allJobs: 0,
        ),
      ),
      createdDate: searchProject.createdDate,
      createdTime: searchProject.createdTime,
    );
  }
}
