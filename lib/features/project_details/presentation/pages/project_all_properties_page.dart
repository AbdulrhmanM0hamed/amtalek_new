import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/common/custom_app_bar.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../../../core/utils/widgets/property_card_shimmer.dart';
import '../../../../core/utils/widgets/custom_search_bar.dart';
import '../../../../core/error_widgets/api_error_widget.dart';
import '../../../../core/services/service_locator.dart';
import '../../../../generated/app_localizations.dart';
import '../../../home/presentation/widgets/property_card_new.dart';
import '../../../property_details/presentation/cubit/wishlist_cubit.dart';
import '../../../search/presentation/pages/advanced_search_page.dart';
import '../cubit/project_properties_cubit.dart';
import '../cubit/project_properties_state.dart';
import '../../data/repo/project_details_repository.dart';

class ProjectAllPropertiesPage extends StatefulWidget {
  final int projectId;
  final String projectName;

  const ProjectAllPropertiesPage({
    super.key,
    required this.projectId,
    required this.projectName,
  });

  @override
  State<ProjectAllPropertiesPage> createState() => _ProjectAllPropertiesPageState();
}

class _ProjectAllPropertiesPageState extends State<ProjectAllPropertiesPage> {
  late ProjectPropertiesCubit _cubit;
  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _cubit = ProjectPropertiesCubit(getIt<ProjectDetailsRepository>());
    _cubit.loadProjectProperties(widget.projectId);
    _scrollController = ScrollController();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >= 
        _scrollController.position.maxScrollExtent - 200) {
      _cubit.loadMoreProperties();
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _cubit.close();
    super.dispose();
  }

  void _openAdvancedSearch() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AdvancedSearchPage(
          openBottomSheetOnLoad: true,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: _cubit),
        BlocProvider.value(value: getIt<WishlistCubit>()),
      ],
      child: Scaffold(
        backgroundColor: Colors.grey[50],
        appBar: CustomAppBar(
          title: l10n.project_properties,
        ),
        body: Column(
          children: [
            // Search Bar - opens advanced search on tap
            CustomSearchBar(
              hintText: l10n.search_properties_hint,
              readOnly: true,
              onTap: _openAdvancedSearch,
              onFilterTap: _openAdvancedSearch,
            ),
            // Properties List
            Expanded(
              child: BlocBuilder<ProjectPropertiesCubit, ProjectPropertiesState>(
                builder: (context, state) {
                  if (state is ProjectPropertiesLoading) {
                    return _buildShimmerLoading();
                  }

                  if (state is ProjectPropertiesError) {
                    return ApiErrorWidget(
                      exception: state.exception,
                      onRetry: () => _cubit.retry(),
                    );
                  }

                  if (state is ProjectPropertiesLoaded) {
                    return _buildPropertiesList(context, state, l10n);
                  }

                  return const SizedBox.shrink();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildShimmerLoading() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16 , vertical: 8),
      itemCount: 5,
      itemBuilder: (context, index) {
        return const Padding(
          padding: EdgeInsets.only(bottom: 16),
          child: PropertyCardShimmer(width: double.infinity),
        );
      },
    );
  }

  Widget _buildPropertiesList(
    BuildContext context,
    ProjectPropertiesLoaded state,
    AppLocalizations l10n,
  ) {
    if (state.properties.isEmpty) {
      return _buildEmptyState(l10n);
    }

    return RefreshIndicator(
      onRefresh: () async => _cubit.loadProjectProperties(widget.projectId),
      color: AppColors.primary,
      child: ListView.builder(
        controller: _scrollController,
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
        itemCount: state.properties.length + (state.isLoadingMore ? 1 : 0),
        itemBuilder: (context, index) {
          // Show shimmer at the end when loading more
          if (index == state.properties.length) {
            return const Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: PropertyCardShimmer(width: double.infinity),
            );
          }

          final property = state.properties[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 16 , top: 8 ),
            child: PropertyCardNew(property: property),
          );
        },
      ),
    );
  }

  Widget _buildEmptyState(AppLocalizations l10n) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.home_work_outlined,
            size: 80,
            color: Colors.grey[300],
          ),
          const SizedBox(height: 16),
          Text(
            l10n.no_properties_found,
            style: getMediumStyle(
              fontSize: FontSize.size16,
              fontFamily: FontConstant.cairo,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
