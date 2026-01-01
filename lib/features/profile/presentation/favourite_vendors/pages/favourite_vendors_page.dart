import 'package:amtalek_new/core/services/service_locator.dart';
import 'package:amtalek_new/core/utils/theme/app_colors.dart';
import 'package:amtalek_new/core/utils/constant/font_manger.dart';
import 'package:amtalek_new/core/utils/constant/styles_manger.dart';
import 'package:amtalek_new/core/utils/widgets/custom_snackbar.dart';
import 'package:amtalek_new/features/profile/presentation/favourite_vendors/cubit/favourite_vendors_cubit.dart';
import 'package:amtalek_new/features/profile/presentation/favourite_vendors/cubit/favourite_vendors_state.dart';
import 'package:amtalek_new/features/profile/presentation/favourite_vendors/cubit/vendor_wishlist_cubit.dart';
import 'package:amtalek_new/features/profile/presentation/favourite_vendors/cubit/vendor_wishlist_state.dart';
import 'package:amtalek_new/features/profile/presentation/favourite_vendors/widgets/favourite_vendor_card.dart';
import 'package:amtalek_new/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';

class FavouriteVendorsPage extends StatelessWidget {
  const FavouriteVendorsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<FavouriteVendorsCubit>()..loadVendors(),
      child: const _FavouriteVendorsView(),
    );
  }
}

class _FavouriteVendorsView extends StatefulWidget {
  const _FavouriteVendorsView();

  @override
  State<_FavouriteVendorsView> createState() => _FavouriteVendorsViewState();
}

class _FavouriteVendorsViewState extends State<_FavouriteVendorsView> {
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
      context.read<FavouriteVendorsCubit>().loadMore();
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return BlocListener<VendorWishlistCubit, VendorWishlistState>(
      bloc: getIt<VendorWishlistCubit>(),
      listenWhen: (previous, current) => current is VendorWishlistRemoved || current is VendorWishlistError,
      listener: (context, state) {
        if (state is VendorWishlistRemoved) {
          CustomSnackbar.showWarning(
            context: context,
            message: loc.company_removed_from_favorites,
          );
          // Remove vendor from list locally without reloading
          context.read<FavouriteVendorsCubit>().removeVendorLocally(state.vendorId);
        } else if (state is VendorWishlistError) {
          CustomSnackbar.showError(context: context, message: state.message);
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
                    color: AppColors.primary.withValues(alpha:0.3),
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
                          loc.favourite_companies,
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
                  BlocBuilder<FavouriteVendorsCubit, FavouriteVendorsState>(
                    builder: (context, state) {
                      if (state is FavouriteVendorsSuccess) {
                        final brokers = state.vendors.where((v) => v.isBroker).length;
                        final developers = state.vendors.where((v) => v.isDeveloper).length;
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
                                label: loc.profile_total,
                                value: '${state.meta.total}',
                              ),
                              Container(
                                width: 1,
                                height: 30,
                                color: Colors.white.withValues(alpha:0.3),
                              ),
                              _StatItem(
                                label: loc.profile_brokers,
                                value: '$brokers',
                              ),
                              Container(
                                width: 1,
                                height: 30,
                                color: Colors.white.withValues(alpha:0.3),
                              ),
                              _StatItem(
                                label: loc.profile_developers,
                                value: '$developers',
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
              child: BlocBuilder<FavouriteVendorsCubit, FavouriteVendorsState>(
                builder: (context, state) {
                  if (state is FavouriteVendorsLoading) {
                    return _buildLoadingGrid();
                  } else if (state is FavouriteVendorsSuccess) {
                    if (state.vendors.isEmpty) {
                      return _buildEmptyState(loc);
                    }
                    return _buildVendorsGrid(state);
                  } else if (state is FavouriteVendorsError) {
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
                                context.read<FavouriteVendorsCubit>().loadVendors(),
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

  Widget _buildLoadingGrid() {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.80,
      ),
      itemCount: 6,
      itemBuilder: (_, __) => Shimmer.fromColors(
        baseColor: Colors.grey[300]!,
        highlightColor: Colors.grey[100]!,
        child: Container(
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
          Icon(Icons.business_outlined, size: 80, color: Colors.grey[300]),
          const SizedBox(height: 16),
          Text(
            loc.no_companies,
            style: getBoldStyle(
              fontSize: FontSize.size18,
              fontFamily: FontConstant.cairo,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            loc.profile_no_favourite_vendors,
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

  Widget _buildVendorsGrid(FavouriteVendorsSuccess state) {
    return GridView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.72,
      ),
      itemCount: state.vendors.length + (state.isLoadingMore ? 2 : 0),
      itemBuilder: (context, index) {
        if (index >= state.vendors.length) {
          return Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
              ),
            ),
          );
        }
        return FavouriteVendorCard(vendor: state.vendors[index]);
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
            color: Colors.white.withValues(alpha:0.9),
          ),
        ),
      ],
    );
  }
}
