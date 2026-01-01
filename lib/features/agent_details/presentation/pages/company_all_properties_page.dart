import 'package:amtalek_new/core/services/service_locator.dart';
import 'package:amtalek_new/core/utils/animations/custom_progress_indcator.dart';
import 'package:amtalek_new/core/utils/theme/app_colors.dart';
import 'package:amtalek_new/core/utils/constant/font_manger.dart';
import 'package:amtalek_new/core/utils/constant/styles_manger.dart';
import 'package:amtalek_new/core/utils/widgets/empty_state_widget_property.dart';
import 'package:amtalek_new/core/models/property_card_model.dart';
import 'package:amtalek_new/features/agent_details/presentation/cubit/company_all_properties_cubit.dart';
import 'package:amtalek_new/features/agent_details/presentation/cubit/company_all_properties_state.dart';
import 'package:amtalek_new/features/home/presentation/widgets/property_card_new.dart';
import 'package:amtalek_new/features/property_offers/presentation/widgets/property_card_shimmer.dart';
import 'package:amtalek_new/features/search/presentation/pages/advanced_search_page.dart';
import 'package:amtalek_new/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:shimmer/shimmer.dart';

class CompanyAllPropertiesPage extends StatelessWidget {
  final int? vendorId;
  final int? userId;
  final String companyName;

  const CompanyAllPropertiesPage({
    super.key,
    this.vendorId,
    this.userId,
    required this.companyName,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          CompanyAllPropertiesCubit(getIt())
            ..fetchProperties(vendorId: vendorId, userId: userId),
      child: _CompanyAllPropertiesView(
        vendorId: vendorId,
        userId: userId,
        companyName: companyName,
      ),
    );
  }
}

class _CompanyAllPropertiesView extends StatefulWidget {
  final int? vendorId;
  final int? userId;
  final String companyName;

  const _CompanyAllPropertiesView({
    this.vendorId,
    this.userId,
    required this.companyName,
  });

  @override
  State<_CompanyAllPropertiesView> createState() =>
      _CompanyAllPropertiesViewState();
}

class _CompanyAllPropertiesViewState extends State<_CompanyAllPropertiesView> {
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
      final cubit = context.read<CompanyAllPropertiesCubit>();
      // Only load more if not already loading and has more pages
      if (!cubit.isLoadingMore && cubit.hasMore) {
        cubit.loadMore(vendorId: widget.vendorId, userId: widget.userId);
      }
    }
  }

  void _openAdvancedSearchSheet(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            const AdvancedSearchPage(openBottomSheetOnLoad: true),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: Column(
        children: [
          // App Bar
          _buildAppBar(context, loc),

          // Content
          Expanded(
            child:
                BlocBuilder<
                  CompanyAllPropertiesCubit,
                  CompanyAllPropertiesState
                >(
                  builder: (context, state) {
                    if (state is CompanyAllPropertiesLoading) {
                      return _buildLoadingGrid();
                    } else if (state is CompanyAllPropertiesLoaded) {
                      if (state.properties.isEmpty) {
                        return _buildEmptyState(loc);
                      }
                      return _buildPropertiesGrid(state);
                    } else if (state is CompanyAllPropertiesError) {
                      return _buildErrorState(loc, state);
                    }
                    return const SizedBox.shrink();
                  },
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppBar(BuildContext context, AppLocalizations loc) {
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
        child: Column(
          children: [
            // Title Row
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        loc.agent_properties,
                        style: getBoldStyle(
                          fontSize: FontSize.size18,
                          fontFamily: FontConstant.cairo,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        widget.companyName,
                        style: getRegularStyle(
                          fontSize: FontSize.size12,
                          fontFamily: FontConstant.cairo,
                          color: Colors.white.withValues(alpha: 0.8),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                // Stats
                BlocBuilder<
                  CompanyAllPropertiesCubit,
                  CompanyAllPropertiesState
                >(
                  builder: (context, state) {
                    if (state is CompanyAllPropertiesLoaded) {
                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          '${state.meta.total} ${loc.property_label}',
                          style: getBoldStyle(
                            fontSize: FontSize.size12,
                            fontFamily: FontConstant.cairo,
                            color: Colors.white,
                          ),
                        ),
                      );
                    }
                    return const SizedBox.shrink();
                  },
                ),
              ],
            ),
            const SizedBox(height: 16),
            // Search Bar
            GestureDetector(
              onTap: () => _openAdvancedSearchSheet(context),
              child: Container(
                height: 48,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Icon(Icons.search, color: Colors.grey[500], size: 22),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        loc.search,
                        style: getRegularStyle(
                          fontSize: FontSize.size14,
                          fontFamily: FontConstant.cairo,
                          color: Colors.grey[500]!,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        Icons.tune,
                        color: AppColors.primary,
                        size: 18,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadingGrid() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),

      itemCount: 4,
      itemBuilder: (_, __) => Shimmer.fromColors(
        baseColor: Colors.grey[300]!,
        highlightColor: Colors.grey[100]!,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: PropertyCardShimmer(),
        ),
      ),
    );
  }

  Widget _buildEmptyState(AppLocalizations loc) {
    return Center(
      child: EmptyStateWidget(
        icon: FontAwesomeIcons.houseChimney,
        title: loc.no_properties,
        message: loc.no_properties_available,
        height: 300,
      ),
    );
  }

  Widget _buildErrorState(
    AppLocalizations loc,
    CompanyAllPropertiesError state,
  ) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, size: 60, color: AppColors.errorRed),
          const SizedBox(height: 16),
          Text(
            loc.error_occurred,
            style: getBoldStyle(
              fontSize: FontSize.size16,
              fontFamily: FontConstant.cairo,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            state.exception.message,
            style: getRegularStyle(
              fontSize: FontSize.size14,
              fontFamily: FontConstant.cairo,
              color: AppColors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () => context
                .read<CompanyAllPropertiesCubit>()
                .fetchProperties(vendorId: widget.vendorId, userId: widget.userId),
            icon: const Icon(Icons.refresh),
            label: Text(loc.retry),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPropertiesGrid(CompanyAllPropertiesLoaded state) {
    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.all(16),
      itemCount: state.properties.length + (state.isLoadingMore ? 1 : 0),
      itemBuilder: (context, index) {
        if (index >= state.properties.length) {
          return const Padding(
            padding: EdgeInsets.all(16),
            child: CustomProgressIndicator(size: 40),
          );
        }
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: PropertyCardNew(
            property: PropertyCardModel.fromCompanyProperty(
              state.properties[index],
            ),
          ),
        );
      },
    );
  }
}
