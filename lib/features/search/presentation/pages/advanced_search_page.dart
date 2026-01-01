import 'package:amtalek_new/core/utils/common/custom_app_bar.dart';
import 'package:amtalek_new/core/utils/animations/custom_progress_indcator.dart';
import 'package:amtalek_new/core/services/service_locator.dart';
import 'package:amtalek_new/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:amtalek_new/core/utils/theme/app_colors.dart';
import 'package:amtalek_new/core/utils/constant/styles_manger.dart';
import 'package:amtalek_new/core/utils/constant/font_manger.dart';

import '../../../home/presentation/widgets/property_card_new.dart';
import '../cubit/property_search_cubit.dart';
import '../cubit/property_search_state.dart';
import '../widgets/advanced_search_sheet.dart';
import '../widgets/modern_search_bar.dart';
import '../widgets/quick_search_suggestions_section.dart';
import '../widgets/trending_searches_section.dart';
import '../../data/models/search_params.dart';

class AdvancedSearchPage extends StatefulWidget {
  final bool openBottomSheetOnLoad;

  const AdvancedSearchPage({super.key, this.openBottomSheetOnLoad = false});

  @override
  State<AdvancedSearchPage> createState() => _AdvancedSearchPageState();
}

class _AdvancedSearchPageState extends State<AdvancedSearchPage>
    with SingleTickerProviderStateMixin {
  late PropertySearchCubit _searchCubit;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  final ScrollController _scrollController = ScrollController();
  bool _isTagSearching = false;

  @override
  void initState() {
    super.initState();
    _searchCubit = getIt<PropertySearchCubit>();

    // Initialize search
    if (_searchCubit.state is PropertySearchInitial) {
      _searchCubit.initSearch();
    }

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );
    _animationController.forward();

    // Setup scroll listener for pagination
    _scrollController.addListener(_onScroll);

    // Open bottom sheet automatically if requested
    if (widget.openBottomSheetOnLoad) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _openAdvancedFilterSheet(context);
      });
    }
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      _searchCubit.loadMore();
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return BlocProvider.value(
      value: _searchCubit,
      child: Scaffold(
        appBar: CustomAppBar.modern(title: l10n.search_for_your_property),
        body: SafeArea(
          child: Stack(
            children: [
              FadeTransition(
                opacity: _fadeAnimation,
                child: BlocBuilder<PropertySearchCubit, PropertySearchState>(
                  builder: (context, state) {
                    if (state is PropertySearchLoading) {
                      return const Center(child: CustomProgressIndicator());
                    }

                    if (state is PropertySearchError &&
                        state.previousState == null) {
                      return _buildErrorState(state.message);
                    }

                    final loadedState = state is PropertySearchLoadedState
                        ? state
                        : (state is PropertySearchError
                              ? state.previousState
                              : null);

                    if (loadedState == null) {
                      return const Center(child: CustomProgressIndicator());
                    }

                    return _buildContent(loadedState);
                  },
                ),
              ),

              // Loading Overlay for tag search
              if (_isTagSearching)
                Positioned.fill(
                  child: Container(
                    color: Colors.white.withValues(alpha: 0.85),
                    child: const Center(child: CustomProgressIndicator()),
                  ),
                ),

              // Floating Filter Button
              Positioned(
                left: 0,
                right: 0,
                bottom: 20,
                child: SafeArea(
                  top: false,
                  child: Center(child: _buildFloatingFilterButton()),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContent(PropertySearchLoadedState state) {
    return RefreshIndicator(
      onRefresh: () => _searchCubit.refresh(),
      child: CustomScrollView(
        controller: _scrollController,
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          // Pinned Search Bar
          SliverPersistentHeader(
            pinned: true,
            delegate: _SearchHeaderDelegate(
              child: Container(
                color: Colors.white,
                padding: const EdgeInsets.fromLTRB(8, 8, 8, 8),
                child: const ModernSearchBar(),
              ),
            ),
          ),

          // Quick Search Suggestions
          SliverToBoxAdapter(child: _buildQuickSearchSuggestions(state)),
          const SliverToBoxAdapter(child: SizedBox(height: 8)),

          // Trending Searches (compact horizontal chips)
          SliverToBoxAdapter(child: _buildTrendingSearches(state)),
          const SliverToBoxAdapter(child: SizedBox(height: 8)),

          // Statistics Section
          SliverToBoxAdapter(child: _buildStatisticsSection(state)),

          const SliverToBoxAdapter(child: SizedBox(height: 16)),

          // Results Header
          SliverToBoxAdapter(child: _buildResultsHeader(state)),

          const SliverToBoxAdapter(child: SizedBox(height: 8)),

          // Properties Grid
          if (state.properties.isEmpty)
            SliverToBoxAdapter(child: _buildEmptyState())
          else
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate((context, index) {
                  if (index >= state.properties.length) {
                    return null;
                  }
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: PropertyCardNew(property: state.properties[index]),
                  );
                }, childCount: state.properties.length),
              ),
            ),

          // Loading More Indicator
          if (state.isLoadingMore)
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Center(child: CustomProgressIndicator()),
              ),
            ),

          const SliverToBoxAdapter(child: SizedBox(height: 100)),
        ],
      ),
    );
  }

  Widget _buildStatisticsSection(PropertySearchLoadedState state) {
    final l10n = AppLocalizations.of(context)!;
    final stats = state.statistics;
    final total = stats?.totalCount ?? 0;
    final featured = stats?.featuredCount ?? 0;
    final normal = stats?.normalCount ?? 0;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.primary.withValues(alpha: 0.1),
            AppColors.primary.withValues(alpha: 0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem(
            l10n.total_label,
            total.toString(),
            FontAwesomeIcons.building,
          ),
          Container(
            width: 1,
            height: 40,
            color: AppColors.primary.withValues(alpha: 0.2),
          ),
          _buildStatItem(
            l10n.featured_label_search,
            featured.toString(),
            FontAwesomeIcons.star,
          ),
          Container(
            width: 1,
            height: 40,
            color: AppColors.primary.withValues(alpha: 0.2),
          ),
          _buildStatItem(
            l10n.normal_label,
            normal.toString(),
            FontAwesomeIcons.house,
          ),
        ],
      ),
    );
  }

  Widget _buildQuickSearchSuggestions(PropertySearchLoadedState state) {
    final tags = state.searchTags;
    if (tags.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: QuickSearchSuggestionsSection(
        tags: tags,
        hasMore: state.hasMoreSearchTags,
        isLoadingMore: state.isLoadingMoreSearchTags,
        onLoadMore: () => _searchCubit.loadMoreSearchTags(),
        onTagTap: (tag) async {
          setState(() {
            _isTagSearching = true;
          });

          // Apply the tag text as search keyword and search immediately
          final params = PropertySearchParams(keyword: tag.tagText);
          await _searchCubit.updateFilters(params);

          if (mounted) {
            setState(() {
              _isTagSearching = false;
            });
          }
        },
      ),
    );
  }

  Widget _buildTrendingSearches(PropertySearchLoadedState state) {
    final tags = state.searchTags;
    if (tags.isEmpty) return const SizedBox.shrink();

    return TrendingSearchesSection(
      tags: tags,
      hasMore: state.hasMoreSearchTags,
      isLoadingMore: state.isLoadingMoreSearchTags,
      onLoadMore: () => _searchCubit.loadMoreSearchTags(),
      onTagTap: (tag) async {
        setState(() {
          _isTagSearching = true;
        });

        // Apply the tag text as search keyword and search immediately
        final params = PropertySearchParams(keyword: tag.tagText);
        await _searchCubit.updateFilters(params);

        if (mounted) {
          setState(() {
            _isTagSearching = false;
          });
        }
      },
    );
  }

  Widget _buildStatItem(String label, String value, IconData icon) {
    return Column(
      children: [
        FaIcon(icon, size: 16, color: AppColors.primary),
        const SizedBox(height: 4),
        Text(
          value,
          style: getBoldStyle(
            fontFamily: FontConstant.cairo,
            fontSize: FontSize.size16,
            color: AppColors.primary,
          ),
        ),
        Text(
          label,
          style: getRegularStyle(
            fontFamily: FontConstant.cairo,
            fontSize: FontSize.size11,
            color: AppColors.textLight70,
          ),
        ),
      ],
    );
  }

  Widget _buildResultsHeader(PropertySearchLoadedState state) {
    final l10n = AppLocalizations.of(context)!;
    final total =
        state.meta?.total ??
        state.statistics?.totalCount ??
        state.properties.length;
    final activeFilters = state.params.activeFiltersCount;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.search_results_title,
                style: getBoldStyle(
                  fontFamily: FontConstant.cairo,
                  fontSize: FontSize.size16,
                  color: AppColors.textPrimary,
                ),
              ),
              Text(
                '$total ${l10n.properties_available}',
                style: getRegularStyle(
                  fontFamily: FontConstant.cairo,
                  fontSize: FontSize.size12,
                  color: AppColors.textLight70,
                ),
              ),
            ],
          ),
          if (activeFilters > 0)
            GestureDetector(
              onTap: () => _searchCubit.clearFilters(),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppColors.errorRed.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const FaIcon(
                      FontAwesomeIcons.filterCircleXmark,
                      size: 12,
                      color: AppColors.errorRed,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '${l10n.clear_label} ($activeFilters)',
                      style: getMediumStyle(
                        fontFamily: FontConstant.cairo,
                        fontSize: FontSize.size12,
                        color: AppColors.errorRed,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    final l10n = AppLocalizations.of(context)!;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FaIcon(
              FontAwesomeIcons.magnifyingGlass,
              size: 64,
              color: AppColors.textLight70.withValues(alpha: 0.5),
            ),
            const SizedBox(height: 16),
            Text(
              l10n.no_results_found,
              style: getBoldStyle(
                fontFamily: FontConstant.cairo,
                fontSize: FontSize.size18,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.try_changing_search_criteria,
              style: getRegularStyle(
                fontFamily: FontConstant.cairo,
                fontSize: FontSize.size14,
                color: AppColors.textLight70,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () => _openAdvancedFilterSheet(context),
              icon: const FaIcon(FontAwesomeIcons.sliders, size: 16),
              label: Text(l10n.edit_search),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorState(String message) {
    final l10n = AppLocalizations.of(context)!;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const FaIcon(
              FontAwesomeIcons.circleExclamation,
              size: 64,
              color: AppColors.errorRed,
            ),
            const SizedBox(height: 16),
            Text(
              l10n.error_occurred_label,
              style: getBoldStyle(
                fontFamily: FontConstant.cairo,
                fontSize: FontSize.size18,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              message,
              style: getRegularStyle(
                fontFamily: FontConstant.cairo,
                fontSize: FontSize.size14,
                color: AppColors.textLight70,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () => _searchCubit.initSearch(),
              icon: const FaIcon(FontAwesomeIcons.arrowsRotate, size: 16),
              label: Text(l10n.retry_label),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFloatingFilterButton() {
    final l10n = AppLocalizations.of(context)!;
    return BlocBuilder<PropertySearchCubit, PropertySearchState>(
      builder: (context, state) {
        final activeFilters = state is PropertySearchLoadedState
            ? state.params.activeFiltersCount
            : 0;

        return GestureDetector(
          onTap: () => _openAdvancedFilterSheet(context),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.primary,
                  AppColors.primary.withValues(alpha: 0.85),
                ],
              ),
              borderRadius: BorderRadius.circular(28),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.4),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const FaIcon(
                    FontAwesomeIcons.sliders,
                    color: Colors.white,
                    size: 14,
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  l10n.advanced_filter,
                  style: getBoldStyle(
                    fontFamily: FontConstant.cairo,
                    fontSize: FontSize.size14,
                    color: Colors.white,
                  ),
                ),
                if (activeFilters > 0) ...[
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.25),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      '$activeFilters',
                      style: getBoldStyle(
                        fontFamily: FontConstant.cairo,
                        fontSize: FontSize.size11,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  void _openAdvancedFilterSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const AdvancedSearchSheet(),
    );
  }
}

class _SearchHeaderDelegate extends SliverPersistentHeaderDelegate {
  final Widget child;

  _SearchHeaderDelegate({required this.child});

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return child;
  }

  @override
  double get maxExtent => 66;

  @override
  double get minExtent => 66;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) {
    return false;
  }
}
