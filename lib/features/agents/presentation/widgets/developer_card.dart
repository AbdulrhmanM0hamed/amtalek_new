import 'package:amtalek_new/core/utils/constant/font_manger.dart';
import 'package:amtalek_new/core/utils/widgets/custom_image_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/network/app_state_service.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/navigation/custom_page_route.dart';
import '../../../agent_details/presentation/pages/developer_details_page.dart';
import '../../../profile/presentation/favourite_vendors/cubit/vendor_wishlist_cubit.dart';
import '../../../profile/presentation/favourite_vendors/cubit/vendor_wishlist_state.dart';
import '../../data/models/agents.dart';
import '../../../../generated/app_localizations.dart';
import '../../../../core/services/service_locator.dart';
import '../../../../core/utils/widgets/custom_snackbar.dart';

class DeveloperCard extends StatefulWidget {
  final Agent developer;

  const DeveloperCard({super.key, required this.developer});

  @override
  State<DeveloperCard> createState() => _DeveloperCardState();
}

class _DeveloperCardState extends State<DeveloperCard> {
  late VendorWishlistCubit _wishlistCubit;

  @override
  void initState() {
    super.initState();
    _wishlistCubit = getIt<VendorWishlistCubit>();
    _wishlistCubit.setInitialFavoriteStatus(widget.developer.id, widget.developer.isFavorite);
    _wishlistCubit.cacheVendorData(widget.developer);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _navigateToDetails(context),
      child: Container(
        height: 210,
        clipBehavior: Clip.hardEdge,
        decoration: _buildCardDecoration(),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Column(
              children: [
                _buildHeader(context),
                const SizedBox(height: 50),
                _buildDeveloperInfo(context),
                const SizedBox(height: 8),
              ],
            ),
            _buildPositionedImage(),
            _buildFavoriteButton(context),
          ],
        ),
      ),
    );
  }

  void _navigateToDetails(BuildContext context) {
    Navigator.push(
      context,
      PageRoutes.slideAuto(
        page: DeveloperDetailsPage(
          developerId: widget.developer.id,
          initialAgent: widget.developer,
        ),
        context: context,
      ),
    );
  }

  Widget _buildFavoriteButton(BuildContext context) {
    final appStateService = getIt<AppStateService>();
    
    // Hide favorite button for developer/broker accounts
    if (appStateService.isDeveloperOrBroker()) {
      return const SizedBox.shrink();
    }

    return Positioned(
      top: 12,
      left: 12,
      child: BlocListener<VendorWishlistCubit, VendorWishlistState>(
        bloc: _wishlistCubit,
        listenWhen: (previous, current) {
          if (current is VendorWishlistToggling) {
            return current.vendorId == widget.developer.id;
          }
          if (current is VendorWishlistAdded) {
            return current.vendorId == widget.developer.id;
          }
          if (current is VendorWishlistRemoved) {
            return current.vendorId == widget.developer.id;
          }
          if (current is VendorWishlistError) {
            return current.vendorId == widget.developer.id;
          }
          return false;
        },
        listener: (context, state) {
          if (state is VendorWishlistAdded && state.vendorId == widget.developer.id) {
            setState(() {}); // Rebuild to show updated favorite state
            CustomSnackbar.showSuccess(
              context: context,
              message: AppLocalizations.of(context)!.developer_added_to_favorites,
            );
          } else if (state is VendorWishlistRemoved && state.vendorId == widget.developer.id) {
            setState(() {}); // Rebuild to show updated favorite state
            CustomSnackbar.showWarning(
              context: context,
              message: AppLocalizations.of(context)!.developer_removed_from_favorites,
            );
          } else if (state is VendorWishlistError && state.vendorId == widget.developer.id) {
            CustomSnackbar.showError(
              context: context,
              message: AppLocalizations.of(context)!.favorites_update_error,
            );
          }
        },
        child: BlocBuilder<VendorWishlistCubit, VendorWishlistState>(
          bloc: _wishlistCubit,
          buildWhen: (previous, current) {
            if (current is VendorWishlistToggling) {
              return current.vendorId == widget.developer.id;
            }
            if (current is VendorWishlistAdded || current is VendorWishlistRemoved || current is VendorWishlistError) {
              return true;
            }
            return false;
          },
          builder: (context, state) {
            final isLoading = state is VendorWishlistToggling && state.vendorId == widget.developer.id;
            final isFavorite = _wishlistCubit.isFavorite(widget.developer.id);
            return GestureDetector(
              onTap: isLoading ? null : () {
                _wishlistCubit.toggleWishlist(widget.developer.id, vendorData: widget.developer);
              },
              child: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: isLoading
                    ? const Padding(
                        padding: EdgeInsets.all(9),
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
                        ),
                      )
                    : Icon(
                        isFavorite ? Icons.favorite : Icons.favorite_border,
                        color: isFavorite ? AppColors.errorRed : Colors.grey[600],
                        size: 20,
                      ),
              ),
            );
          },
        ),
      ),
    );
  }

  BoxDecoration _buildCardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(24),
      border: Border.all(
        color: AppColors.primary.withValues(alpha: 0.1),
        width: 1.5,
      ),
      boxShadow: [
        BoxShadow(
          color: AppColors.primary.withValues(alpha: 0.08),
          blurRadius: 24,
          offset: const Offset(0, 12),
          spreadRadius: 0,
        ),
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.04),
          blurRadius: 8,
          offset: const Offset(0, 4),
        ),
      ],
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      height: 110,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.primary, AppColors.primarySecondary],
        ),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      child: Stack(children: [_buildDecorativeCircles(), _buildRatingBadge(context)]),
    );
  }

  Widget _buildDecorativeCircles() {
    return Stack(
      children: [
        Positioned(
          top: -30,
          right: -20,
          child: Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withValues(alpha: 0.1),
            ),
          ),
        ),
        Positioned(
          bottom: -40,
          left: -30,
          child: Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withValues(alpha: 0.05),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRatingBadge(BuildContext context) {
    if (widget.developer.isPremium) {
      return Positioned(
        top: 12,
        right: 12,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFFFFD700), Color(0xFFFFA500)],
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.2),
                blurRadius: 8,
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.star, size: 14, color: Colors.white),
              const SizedBox(width: 4),
              Text(
                AppLocalizations.of(context)!.featured_label,
                style: const TextStyle(
                  fontFamily: FontConstant.cairo,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      );
    }
    return const SizedBox.shrink();
  }

  Widget _buildPositionedImage() {
    return Positioned(
      top: 30,
      left: 0,
      right: 0,
      child: Center(child: _buildProfileImage()),
    );
  }

  Widget _buildProfileImage() {
    return Container(
      width: 120,
      height: 120,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(40),
        child: CustomImageView(
          imagePath: widget.developer.logo,
          fit: BoxFit.cover,
          width: 80,
          height: 80,
        ),
      ),
    );
  }

  Widget _buildDeveloperInfo(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildDeveloperName(),
          const SizedBox(height: 6),
          _buildLocation(context),
          const SizedBox(height: 6),
          _buildPropertiesCount(context),
        ],
      ),
    );
  }

  Widget _buildDeveloperName() {
    return SizedBox(
      width: double.infinity,
      child: Text(
        widget.developer.companyName,
        style: const TextStyle(
          fontFamily: FontConstant.cairo,
          fontSize: 13,
          fontWeight: FontWeight.bold,
          color: AppColors.charcoalGray,
          height: 1.3,
        ),
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        textAlign: TextAlign.start,
      ),
    );
  }

  Widget _buildLocation(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.apartment, size: 12, color: AppColors.primary),
        const SizedBox(width: 3),
        Flexible(
          child: Text(
            AppLocalizations.of(context)!.real_estate_developer,
            style: TextStyle(
              fontFamily: FontConstant.cairo,
              fontSize: 11,
              color: Colors.grey[600],
              height: 1.2,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _buildPropertiesCount(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.home_work, size: 15, color: AppColors.primary),
        const SizedBox(width: 5),
        Text(
          '${widget.developer.counters.allProjects}',
          style: const TextStyle(
            fontFamily: FontConstant.cairo,
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
            height: 1.2,
          ),
        ),
        const SizedBox(width: 3),
        Text(
          AppLocalizations.of(context)!.project_label,
          style: const TextStyle(
            fontFamily: FontConstant.cairo,
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: AppColors.charcoalGray,
            height: 1.2,
          ),
        ),
        const Spacer(),
        const Icon(Icons.apartment, size: 15, color: AppColors.primary),
        const SizedBox(width: 3),
        Text(
          '${widget.developer.counters.allProperties}',
          style: const TextStyle(
            fontFamily: FontConstant.cairo,
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
            height: 1.2,
          ),
        ),
        const SizedBox(width: 2),
        Text(
          AppLocalizations.of(context)!.property_label,
          style: const TextStyle(
            fontFamily: FontConstant.cairo,
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: AppColors.charcoalGray,
            height: 1.2,
          ),
        ),
      ],
    );
  }
}
