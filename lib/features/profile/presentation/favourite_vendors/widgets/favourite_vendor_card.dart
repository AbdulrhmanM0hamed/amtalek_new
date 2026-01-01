
import 'package:amtalek_new/core/utils/widgets/custom_image_view.dart';
import 'package:amtalek_new/features/profile/data/models/favourite_vendor_model.dart';
import 'package:amtalek_new/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/utils/theme/app_colors.dart';
import '../../../../../core/utils/constant/styles_manger.dart';
import '../../../../../core/utils/constant/font_manger.dart';
import '../../../../../core/services/service_locator.dart';
import '../../../../agent_details/presentation/pages/agent_details_page.dart';
import '../../../../agents/data/models/agents.dart';
import '../cubit/vendor_wishlist_cubit.dart';
import '../cubit/vendor_wishlist_state.dart';

class FavouriteVendorCard extends StatefulWidget {
  final FavouriteVendorModel vendor;

  const FavouriteVendorCard({super.key, required this.vendor});

  @override
  State<FavouriteVendorCard> createState() => _FavouriteVendorCardState();
}

class _FavouriteVendorCardState extends State<FavouriteVendorCard> {
  late VendorWishlistCubit _wishlistCubit;

  @override
  void initState() {
    super.initState();
    _wishlistCubit = getIt<VendorWishlistCubit>();
    _wishlistCubit.setInitialFavoriteStatus(widget.vendor.id, true);
    // Cache vendor data for guest favorites
    _wishlistCubit.cacheVendorData(_toAgent());
  }

  /// Convert FavouriteVendorModel to Agent for caching
  Agent _toAgent() {
    return Agent(
      isFavorite: widget.vendor.isFavorite,
      id: widget.vendor.id,
      companyName: widget.vendor.companyName,
      slug: widget.vendor.companySlug,
      logo: widget.vendor.logo,
      bio: widget.vendor.bio,
      vendorType: widget.vendor.vendorType,
      hasPackage: widget.vendor.hasPackage,
      counters: const AgentCounters(
        allProperties: 0,
        forSaleProperties: 0,
        forRentProperties: 0,
        allProjects: 0,
        allJobs: 0,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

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
                _buildVendorInfo(loc),
                const SizedBox(height: 8),
              ],
            ),
            _buildPositionedImage(),
          ],
        ),
      ),
    );
  }

  void _navigateToDetails(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AgentDetailsPage(
          vendorId: widget.vendor.id,
          initialAgent: Agent(
            isFavorite: widget.vendor.isFavorite,
            id: widget.vendor.id,
            companyName: widget.vendor.companyName,
            slug: widget.vendor.companySlug,
            logo: widget.vendor.logo,
            bio: widget.vendor.bio,
            vendorType: widget.vendor.vendorType,
            hasPackage: widget.vendor.hasPackage,
            counters: const AgentCounters(
              allProperties: 0,
              forSaleProperties: 0,
              forRentProperties: 0,
              allProjects: 0,
              allJobs: 0,
            ),
          ),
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
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.primary, AppColors.primarySecondary],
        ),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      child: Stack(
        children: [
          _buildDecorativeCircles(),
          _buildPremiumBadge(),
          _buildFavouriteButton(context),
        ],
      ),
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

  Widget _buildPremiumBadge() {
    if (widget.vendor.isPremium) {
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
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.star, size: 14, color: Colors.white),
              SizedBox(width: 4),
              Text(
                'مميز',
                style: TextStyle(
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

  Widget _buildFavouriteButton(BuildContext context) {
    return Positioned(
      top: 12,
      left: 12,
      child: BlocBuilder<VendorWishlistCubit, VendorWishlistState>(
        bloc: _wishlistCubit,
        buildWhen: (previous, current) {
          if (current is VendorWishlistToggling) {
            return current.vendorId == widget.vendor.id;
          }
          if (current is VendorWishlistAdded || current is VendorWishlistRemoved || current is VendorWishlistError) {
            return true;
          }
          return false;
        },
        builder: (context, state) {
          final isLoading = state is VendorWishlistToggling && state.vendorId == widget.vendor.id;
          return GestureDetector(
            onTap: isLoading ? null : () => _wishlistCubit.toggleWishlist(widget.vendor.id, vendorData: _toAgent()),
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.2),
                shape: BoxShape.circle,
              ),
              child: isLoading
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    )
                  : const Icon(Icons.favorite, size: 18, color: Colors.red),
            ),
          );
        },
      ),
    );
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
      width: 110,
      height: 110,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 8),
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
          imagePath: widget.vendor.logo,
          fit: BoxFit.cover,
          width: 80,
          height: 80,
        ),
      ),
    );
  }

  Widget _buildVendorInfo(AppLocalizations loc) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildVendorName(),
          const SizedBox(height: 6),
          _buildVendorType(loc),
          const SizedBox(height: 6),
          _buildContactInfo(),
        ],
      ),
    );
  }

  Widget _buildVendorName() {
    return SizedBox(
      width: double.infinity,
      child: Text(
        widget.vendor.companyName,
        style: getBoldStyle(
          fontSize: FontSize.size13,
          fontFamily: FontConstant.cairo,
          color: AppColors.charcoalGray,
        ),
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        textAlign: TextAlign.start,
      ),
    );
  }

  Widget _buildVendorType(AppLocalizations loc) {
    return Row(
      children: [
        Icon(
          widget.vendor.isBroker ? Icons.business_center : Icons.apartment,
          size: 12,
          color: AppColors.primary,
        ),
        const SizedBox(width: 3),
        Flexible(
          child: Text(
            widget.vendor.isBroker ? loc.profile_broker : loc.profile_developer,
            style: getRegularStyle(
              fontSize: FontSize.size11,
              fontFamily: FontConstant.cairo,
              color: AppColors.textSecondary,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _buildContactInfo() {
    return Row(
      children: [
        const Icon(Icons.phone, size: 12, color: AppColors.primary),
        const SizedBox(width: 4),
        Flexible(
          child: Text(
            widget.vendor.companyPhone,
            style: getRegularStyle(
              fontSize: FontSize.size11,
              fontFamily: FontConstant.cairo,
              color: AppColors.textSecondary,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
