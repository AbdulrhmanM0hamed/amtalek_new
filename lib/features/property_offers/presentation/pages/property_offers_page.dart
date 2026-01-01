import 'package:amtalek_new/core/utils/common/custom_app_bar.dart';
import 'package:amtalek_new/core/services/service_locator.dart';
import 'package:amtalek_new/core/error_widgets/api_error_widget.dart';
import 'package:amtalek_new/features/search/presentation/pages/advanced_search_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../generated/app_localizations.dart';
import '../../../home/presentation/widgets/property_card_new.dart';
import '../../../location/presentation/cubit/location_cubit.dart';
import '../cubit/property_offers_cubit.dart';
import '../cubit/property_offers_state.dart';
import '../widgets/property_offers_shimmer.dart';
import '../widgets/property_card_shimmer.dart';

class PropertyOffersPage extends StatefulWidget {
  const PropertyOffersPage({super.key});

  @override
  State<PropertyOffersPage> createState() => _PropertyOffersPageState();
}

class _PropertyOffersPageState extends State<PropertyOffersPage>
    with TickerProviderStateMixin {
  final ScrollController _scrollController = ScrollController();
  late TabController _tabController;

  final List<String> _filterKeys = ['for_sale', 'for_rent', 'for_both'];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _scrollController.addListener(_onScroll);
    _tabController.addListener(_onTabChanged);
    
    // Get saved country ID from LocationCubit
    final locationCubit = getIt<LocationCubit>();
    final countryId = locationCubit.getSavedCountryId();
    context.read<PropertyOffersCubit>().loadOffers(filter: 'for_sale', country: countryId);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      context.read<PropertyOffersCubit>().loadMore();
    }
  }

  void _onTabChanged() {
    if (!_tabController.indexIsChanging) {
      context.read<PropertyOffersCubit>().changeFilter(_filterKeys[_tabController.index]);
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: CustomAppBar(
        title: loc.property_offers_title,
        automaticallyImplyLeading: false,
      ),
      body: Column(
        children: [
          // Search Bar
          _buildSearchBar(context),
          // Filter Tabs
          _buildFilterTabs(loc),
          // Content
          Expanded(
            child: BlocBuilder<PropertyOffersCubit, PropertyOffersState>(
              builder: (context, state) {
                if (state is PropertyOffersLoading) {
                  return const PropertyOffersShimmer();
                }

                if (state is PropertyOffersError) {
                  return ApiErrorWidget(
                    exception: state.exception,
                    onRetry: () => context.read<PropertyOffersCubit>().retry(),
                  );
                }

                if (state is PropertyOffersLoaded ||
                    state is PropertyOffersLoadingMore) {
                  final properties = state is PropertyOffersLoaded
                      ? state.properties
                      : (state as PropertyOffersLoadingMore).properties;
                  final isLoadingMore = state is PropertyOffersLoadingMore;

                  if (properties.isEmpty) {
                    return RefreshIndicator(
                      color: AppColors.primary,
                      onRefresh: () =>
                          context.read<PropertyOffersCubit>().refresh(),
                      child: _buildEmptyState(loc),
                    );
                  }

                  return RefreshIndicator(
                    color: AppColors.primary,
                    onRefresh: () =>
                        context.read<PropertyOffersCubit>().refresh(),
                    child: _buildPropertyList(properties, isLoadingMore),
                  );
                }

                return const PropertyOffersShimmer();
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterTabs(AppLocalizations loc) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      height: 50,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: TabBar(
        controller: _tabController,
        indicator: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          gradient: const LinearGradient(
            colors: [
              AppColors.primary,
              AppColors.primarySecondary,
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.3),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        indicatorSize: TabBarIndicatorSize.tab,
        dividerColor: Colors.transparent,
        labelColor: Colors.white,
        unselectedLabelColor: Colors.grey[600],
        labelStyle: const TextStyle(
          fontFamily: FontConstant.cairo,
          fontSize: 14,
          fontWeight: FontWeight.bold,
        ),
        unselectedLabelStyle: const TextStyle(
          fontFamily: FontConstant.cairo,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
        tabs: [
          Tab(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const FaIcon(FontAwesomeIcons.tag, size: 14),
                const SizedBox(width: 6),
                Text(loc.forSale),
              ],
            ),
          ),
          Tab(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const FaIcon(FontAwesomeIcons.key, size: 14),
                const SizedBox(width: 6),
                Text(loc.forRent),
              ],
            ),
          ),
          Tab(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const FaIcon(FontAwesomeIcons.layerGroup, size: 14),
                const SizedBox(width: 6),
                Text(loc.property_for_both),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPropertyList(List properties, bool isLoadingMore) {
    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      itemCount: properties.length + (isLoadingMore ? 2 : 0),
      itemBuilder: (context, index) {
        // Show shimmer cards for loading more
        if (index >= properties.length) {
          return const Padding(
            padding: EdgeInsets.only(bottom: 16),
            child: PropertyCardShimmer(),
          );
        }

        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: PropertyCardNew(property: properties[index]),
        );
      },
    );
  }

  Widget _buildEmptyState(AppLocalizations loc) {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.6,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.home_work_outlined, size: 80, color: Colors.grey[300]),
              const SizedBox(height: 16),
              Text(
                loc.property_no_offers,
                style: getSemiBoldStyle(
                  fontSize: FontSize.size16,
                  fontFamily: FontConstant.cairo,
                  color: AppColors.textLight70,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                loc.property_try_different_filter,
                style: getRegularStyle(
                  fontSize: FontSize.size14,
                  fontFamily: FontConstant.cairo,
                  color: AppColors.textLight70,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.only(left: 16, right: 16, top: 8, bottom: 12),
      child: Row(
        children: [
          // Search Field
          Expanded(
            child: GestureDetector(
              onTap: () => _openAdvancedSearch(context),
              child: Container(
                height: 44,
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: Colors.grey.withValues(alpha: 0.2),
                    width: 1,
                  ),
                ),
                child: AbsorbPointer(
                  child: TextField(
                    textAlign: TextAlign.right,
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 14,
                    ),
                    decoration: InputDecoration(
                      hintText: 'ابحث عن عقار، موقع، أو مطور...',
                      hintStyle: TextStyle(color: Colors.grey[500], fontSize: 14),
                      prefixIcon: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: SvgPicture.asset(
                          "assets/icons/search-normal.svg",
                          colorFilter: ColorFilter.mode(
                            Colors.grey[500]!,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          // Filter Button
          GestureDetector(
            onTap: () => _openAdvancedSearch(context),
            child: Container(
              height: 44,
              width: 44,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.2),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: const Icon(Icons.tune, color: Colors.white, size: 20),
            ),
          ),
        ],
      ),
    );
  }

  void _openAdvancedSearch(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AdvancedSearchPage(openBottomSheetOnLoad: true),
      ),
    );
  }
}
