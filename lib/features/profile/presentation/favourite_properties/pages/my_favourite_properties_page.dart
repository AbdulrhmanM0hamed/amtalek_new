import 'package:amtalek_new/core/services/service_locator.dart';
import 'package:amtalek_new/core/utils/theme/app_colors.dart';
import 'package:amtalek_new/core/utils/constant/font_manger.dart';
import 'package:amtalek_new/core/utils/constant/styles_manger.dart';
import 'package:amtalek_new/core/utils/widgets/custom_snackbar.dart';
import 'package:amtalek_new/features/home/presentation/widgets/property_card_new.dart';
import 'package:amtalek_new/features/profile/presentation/favourite_properties/cubit/my_favourite_properties_cubit.dart';
import 'package:amtalek_new/features/profile/presentation/favourite_properties/cubit/my_favourite_properties_state.dart';
import 'package:amtalek_new/features/property_details/presentation/cubit/wishlist_cubit.dart';
import 'package:amtalek_new/features/property_details/presentation/cubit/wishlist_state.dart';
import 'package:amtalek_new/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';

class MyFavouritePropertiesPage extends StatelessWidget {
  const MyFavouritePropertiesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              getIt<MyFavouritePropertiesCubit>()..loadProperties(),
        ),
        BlocProvider<WishlistCubit>.value(value: getIt<WishlistCubit>()),
      ],
      child: const _MyFavouritePropertiesView(),
    );
  }
}

class _MyFavouritePropertiesView extends StatefulWidget {
  const _MyFavouritePropertiesView();

  @override
  State<_MyFavouritePropertiesView> createState() =>
      _MyFavouritePropertiesViewState();
}

class _MyFavouritePropertiesViewState
    extends State<_MyFavouritePropertiesView> {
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
      context.read<MyFavouritePropertiesCubit>().loadMore();
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return BlocListener<WishlistCubit, WishlistState>(
      listener: (context, state) {
        if (state is WishlistRemoved) {
          CustomSnackbar.showWarning(
            context: context,
            message: loc.property_removed_from_wishlist,
          );
          // Remove property from list locally without reloading
          context.read<MyFavouritePropertiesCubit>().removePropertyLocally(state.propertyId);
        }
      },
      child: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [AppColors.primary.withValues(alpha: 0.05), Colors.white],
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
                      color: AppColors.primary.withValues(alpha: 0.3),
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
                            loc.profile_favourite_properties, // Correct localized title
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
                    BlocBuilder<
                      MyFavouritePropertiesCubit,
                      MyFavouritePropertiesState
                    >(
                      builder: (context, state) {
                        if (state is MyFavouritePropertiesSuccess) {
                          return Container(
                            margin: const EdgeInsets.only(top: 16),
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.3),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                _StatItem(
                                  label: loc.offers_properties_count,
                                  value: '${state.meta.total}',
                                ),
                                Container(
                                  width: 1,
                                  height: 30,
                                  color: Colors.white.withValues(alpha: 0.3),
                                ),
                                _StatItem(
                                  label: loc.featured,
                                  value:
                                      '${state.properties.where((e) => e.isFeatured).length}',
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
                child:
                    BlocBuilder<
                      MyFavouritePropertiesCubit,
                      MyFavouritePropertiesState
                    >(
                      builder: (context, state) {
                        if (state is MyFavouritePropertiesLoading) {
                          return _buildLoadingList();
                        } else if (state is MyFavouritePropertiesSuccess) {
                          if (state.properties.isEmpty) {
                            return _buildEmptyState(loc);
                          }
                          return _buildPropertiesList(state);
                        } else if (state is MyFavouritePropertiesError) {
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
                                  loc.retry,
                                  style: getMediumStyle(
                                    color: AppColors.textSecondary,
                                    fontFamily: FontConstant.cairo,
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
      ),
    );
  }

  Widget _buildLoadingList() {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: 5,
      separatorBuilder: (_, __) => const SizedBox(height: 16),
      itemBuilder: (_, __) => Shimmer.fromColors(
        baseColor: Colors.grey[300]!,
        highlightColor: Colors.grey[100]!,
        child: Container(
          height: 300,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(22),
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
          Icon(Icons.favorite_border, size: 80, color: Colors.grey[300]),
          const SizedBox(height: 16),
          Text(
            loc.properties_empty_title, // Reusing localized string
            style: getBoldStyle(
              fontSize: FontSize.size18,
              fontFamily: FontConstant.cairo,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            loc.properties_empty_message_favourite, // Custom message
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

  Widget _buildPropertiesList(MyFavouritePropertiesSuccess state) {
    // Set initial favorite status for all properties from server
    final wishlistCubit = getIt<WishlistCubit>();
    for (final property in state.properties) {
      final propertyId = int.tryParse(property.id) ?? 0;
      if (propertyId > 0) {
        // These are favorite properties from server, so mark them as favorites
        wishlistCubit.setInitialFavoriteStatus(propertyId, true);
      }
    }
    
    return ListView.separated(
      controller: _scrollController,
      padding: const EdgeInsets.all(16),
      itemCount: state.properties.length + (state.isLoadingMore ? 1 : 0),
      separatorBuilder: (_, __) => const SizedBox(height: 16),
      itemBuilder: (context, index) {
        if (index == state.properties.length) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: CircularProgressIndicator(color: AppColors.primary),
            ),
          );
        }
        return PropertyCardNew(property: state.properties[index]);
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
