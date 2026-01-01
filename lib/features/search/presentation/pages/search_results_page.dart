// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import '../../../../core/services/service_locator.dart';
// import '../../../../core/utils/theme/app_colors.dart';
// import '../../../../core/utils/constant/styles_manger.dart';
// import '../../../../core/utils/constant/font_manger.dart';
// import '../../../../core/utils/common/custom_app_bar.dart';
// import '../../../../core/utils/animations/custom_progress_indcator.dart';
// import '../../../../generated/app_localizations.dart';
// import '../../../home/presentation/widgets/property_card_new.dart';
// import '../../data/models/search_params.dart';
// import '../cubit/property_search_cubit.dart';
// import '../cubit/property_search_state.dart';
// import '../widgets/search_filter_sheet.dart';

// class SearchResultsPage extends StatefulWidget {
//   final PropertySearchParams? initialParams;
//   final String? title;
//   final bool useExistingCubit;

//   const SearchResultsPage({
//     super.key,
//     this.initialParams,
//     this.title,
//     this.useExistingCubit = false,
//   });

//   @override
//   State<SearchResultsPage> createState() => _SearchResultsPageState();
// }

// class _SearchResultsPageState extends State<SearchResultsPage> {
//   PropertySearchCubit? _ownCubit;
//   final ScrollController _scrollController = ScrollController();

//   PropertySearchCubit get _searchCubit {
//     // If using existing cubit from parent, get it from context
//     if (widget.useExistingCubit) {
//       return context.read<PropertySearchCubit>();
//     }
//     // Otherwise use our own cubit
//     _ownCubit ??= getIt<PropertySearchCubit>();
//     return _ownCubit!;
//   }

//   @override
//   void initState() {
//     super.initState();
//     _scrollController.addListener(_onScroll);
    
//     // Only init search if we're creating our own cubit
//     if (!widget.useExistingCubit) {
//       WidgetsBinding.instance.addPostFrameCallback((_) {
//         _searchCubit.initSearch(initialParams: widget.initialParams);
//       });
//     }
//   }

//   void _onScroll() {
//     if (_scrollController.position.pixels >=
//         _scrollController.position.maxScrollExtent - 200) {
//       _searchCubit.loadMore();
//     }
//   }

//   @override
//   void dispose() {
//     _scrollController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final l10n = AppLocalizations.of(context)!;
    
//     // If using existing cubit, don't wrap with BlocProvider
//     if (widget.useExistingCubit) {
//       return _buildScaffold(context, l10n);
//     }
    
//     return BlocProvider.value(
//       value: _searchCubit,
//       child: _buildScaffold(context, l10n),
//     );
//   }

//   Widget _buildScaffold(BuildContext context, AppLocalizations l10n) {
//     return Scaffold(
//       appBar: CustomAppBar.modern(
//         title: widget.title ?? l10n.search_results,
//         actions: [
//           BlocBuilder<PropertySearchCubit, PropertySearchState>(
//             bloc: _searchCubit,
//             builder: (context, state) {
//               final filterCount = state is PropertySearchLoadedState
//                   ? state.params.activeFiltersCount
//                   : 0;
//               return Stack(
//                 children: [
//                   IconButton(
//                     onPressed: () => _openFilterSheet(context),
//                     icon: const FaIcon(
//                       FontAwesomeIcons.sliders,
//                       size: 18,
//                     ),
//                   ),
//                     if (filterCount > 0)
//                       Positioned(
//                         right: 8,
//                         top: 8,
//                         child: Container(
//                           padding: const EdgeInsets.all(4),
//                           decoration: const BoxDecoration(
//                             color: AppColors.primary,
//                             shape: BoxShape.circle,
//                           ),
//                           child: Text(
//                             filterCount.toString(),
//                             style: getBoldStyle(
//                               fontSize: FontSize.size10,
//                               fontFamily: FontConstant.cairo,
//                               color: Colors.white,
//                             ),
//                           ),
//                         ),
//                       ),
//                   ],
//                 );
//               },
//             ),
//           ],
//         ),
//         body: BlocBuilder<PropertySearchCubit, PropertySearchState>(
//           bloc: _searchCubit,
//           builder: (context, state) {
//             if (state is PropertySearchLoading) {
//               return const Center(child: CustomProgressIndicator());
//             }

//             if (state is PropertySearchError) {
//               return _buildErrorWidget(context, state.message);
//             }

//             if (state is PropertySearchLoadedState) {
//               return _buildContent(context, state);
//             }

//             return const SizedBox.shrink();
//           },
//         ),
//       );
//   }

//   Widget _buildContent(BuildContext context, PropertySearchLoadedState state) {
//     final l10n = AppLocalizations.of(context)!;
    
//     if (state.properties.isEmpty) {
//       return _buildEmptyState(context);
//     }

//     return RefreshIndicator(
//       onRefresh: () => _searchCubit.refresh(),
//       child: CustomScrollView(
//         controller: _scrollController,
//         physics: const AlwaysScrollableScrollPhysics(),
//         slivers: [
//           // Results header
//           SliverToBoxAdapter(
//             child: _buildResultsHeader(context, state),
//           ),

//           // Properties grid
//           SliverPadding(
//             padding: const EdgeInsets.all(16),
//             sliver: SliverGrid(
//               gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                 crossAxisCount: 1,
//                 mainAxisSpacing: 16,
//                 childAspectRatio: 1.0,
//               ),
//               delegate: SliverChildBuilderDelegate(
//                 (context, index) {
//                   return PropertyCardNew(property: state.properties[index]);
//                 },
//                 childCount: state.properties.length,
//               ),
//             ),
//           ),

//           // Loading more indicator
//           if (state.isLoadingMore)
//             const SliverToBoxAdapter(
//               child: Padding(
//                 padding: EdgeInsets.all(16),
//                 child: Center(child: CustomProgressIndicator()),
//               ),
//             ),

//           // End of results
//           if (!state.hasMorePages && state.properties.isNotEmpty)
//             SliverToBoxAdapter(
//               child: Padding(
//                 padding: const EdgeInsets.all(16),
//                 child: Center(
//                   child: Text(
//                     l10n.no_more_results,
//                     style: getRegularStyle(
//                       fontSize: FontSize.size14,
//                       fontFamily: FontConstant.cairo,
//                       color: AppColors.textLight70,
//                     ),
//                   ),
//                 ),
//               ),
//             ),

//           const SliverToBoxAdapter(child: SizedBox(height: 100)),
//         ],
//       ),
//     );
//   }

//   Widget _buildResultsHeader(BuildContext context, PropertySearchLoadedState state) {
//     final l10n = AppLocalizations.of(context)!;
    
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withValues(alpha: 0.05),
//             blurRadius: 10,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//             decoration: BoxDecoration(
//               color: AppColors.primary.withValues(alpha: 0.1),
//               borderRadius: BorderRadius.circular(20),
//             ),
//             child: Row(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 const FaIcon(
//                   FontAwesomeIcons.building,
//                   size: 14,
//                   color: AppColors.primary,
//                 ),
//                 const SizedBox(width: 6),
//                 Text(
//                   '${state.totalResults} ${l10n.property}',
//                   style: getBoldStyle(
//                     fontSize: FontSize.size14,
//                     fontFamily: FontConstant.cairo,
//                     color: AppColors.primary,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           const Spacer(),
//           if (state.params.hasFilters)
//             TextButton.icon(
//               onPressed: () => _searchCubit.clearFilters(),
//               icon: const FaIcon(
//                 FontAwesomeIcons.filterCircleXmark,
//                 size: 14,
//                 color: AppColors.errorRed,
//               ),
//               label: Text(
//                 l10n.clear_filters,
//                 style: getMediumStyle(
//                   fontSize: FontSize.size12,
//                   fontFamily: FontConstant.cairo,
//                   color: AppColors.errorRed,
//                 ),
//               ),
//             ),
//         ],
//       ),
//     );
//   }

//   Widget _buildEmptyState(BuildContext context) {
//     final l10n = AppLocalizations.of(context)!;
    
//     return Center(
//       child: Padding(
//         padding: const EdgeInsets.all(32),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Container(
//               padding: const EdgeInsets.all(24),
//               decoration: BoxDecoration(
//                 color: AppColors.primary.withValues(alpha: 0.1),
//                 shape: BoxShape.circle,
//               ),
//               child: const FaIcon(
//                 FontAwesomeIcons.magnifyingGlass,
//                 size: 48,
//                 color: AppColors.primary,
//               ),
//             ),
//             const SizedBox(height: 24),
//             Text(
//               l10n.no_properties_found,
//               style: getBoldStyle(
//                 fontSize: FontSize.size18,
//                 fontFamily: FontConstant.cairo,
//                 color: AppColors.textPrimary,
//               ),
//             ),
//             const SizedBox(height: 8),
//             Text(
//               l10n.try_different_filters,
//               textAlign: TextAlign.center,
//               style: getRegularStyle(
//                 fontSize: FontSize.size14,
//                 fontFamily: FontConstant.cairo,
//                 color: AppColors.textLight70,
//               ),
//             ),
//             const SizedBox(height: 24),
//             ElevatedButton.icon(
//               onPressed: () => _searchCubit.clearFilters(),
//               icon: const FaIcon(
//                 FontAwesomeIcons.filterCircleXmark,
//                 size: 16,
//                 color: Colors.white,
//               ),
//               label: Text(l10n.clear_filters),
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: AppColors.primary,
//                 padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildErrorWidget(BuildContext context, String message) {
//     final l10n = AppLocalizations.of(context)!;
    
//     return Center(
//       child: Padding(
//         padding: const EdgeInsets.all(32),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             const FaIcon(
//               FontAwesomeIcons.circleExclamation,
//               size: 48,
//               color: AppColors.errorRed,
//             ),
//             const SizedBox(height: 16),
//             Text(
//               message,
//               textAlign: TextAlign.center,
//               style: getMediumStyle(
//                 fontSize: FontSize.size14,
//                 fontFamily: FontConstant.cairo,
//                 color: AppColors.textPrimary,
//               ),
//             ),
//             const SizedBox(height: 24),
//             ElevatedButton.icon(
//               onPressed: () => _searchCubit.initSearch(initialParams: widget.initialParams),
//               icon: const FaIcon(
//                 FontAwesomeIcons.arrowRotateRight,
//                 size: 16,
//                 color: Colors.white,
//               ),
//               label: Text(l10n.retry),
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: AppColors.primary,
//                 padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   void _openFilterSheet(BuildContext context) {
//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       backgroundColor: Colors.transparent,
//       builder: (context) => BlocProvider.value(
//         value: _searchCubit,
//         child: const SearchFilterSheet(),
//       ),
//     );
//   }
// }
