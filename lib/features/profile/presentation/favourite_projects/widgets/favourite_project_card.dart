import 'package:amtalek_new/features/profile/data/models/favourite_project_model.dart';
import 'package:amtalek_new/features/projects/presentation/cubit/project_wishlist_cubit.dart';
import 'package:amtalek_new/features/projects/presentation/cubit/project_wishlist_state.dart';
import 'package:amtalek_new/features/project_details/presentation/pages/project_details_page.dart';
import 'package:amtalek_new/core/utils/navigation/custom_page_route.dart';
import 'package:amtalek_new/generated/app_localizations.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../../core/utils/theme/app_colors.dart';
import '../../../../../core/utils/constant/styles_manger.dart';
import '../../../../../core/utils/constant/font_manger.dart';

class FavouriteProjectCard extends StatelessWidget {
  final FavouriteProjectModel project;
  final VoidCallback? onRemoved;

  const FavouriteProjectCard({
    super.key, 
    required this.project,
    this.onRemoved,
  });

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    
    return GestureDetector(
      onTap: () => _navigateToDetails(context),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha:0.08),
              blurRadius: 24,
              offset: const Offset(0, 8),
              spreadRadius: 0,
            ),
            BoxShadow(
              color: Colors.black.withValues(alpha:0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image Section
            _buildImageSection(context),
            
            // Content Section
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Project Name
                  Text(
                    project.name,
                    style: getBoldStyle(
                      fontSize: FontSize.size16,
                      fontFamily: FontConstant.cairo,
                      color: AppColors.textPrimary,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  
                  const SizedBox(height: 8),
                  
                  // Location
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        size: 16,
                        color: AppColors.primary,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          project.location,
                          style: getRegularStyle(
                            fontSize: FontSize.size12,
                            fontFamily: FontConstant.cairo,
                            color: AppColors.textSecondary,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 12),
                  
                  // Prices Section
                  _buildPricesSection(loc),
                  
                  const SizedBox(height: 12),
                  
                  // Footer with Developer and Stats
                  _buildFooter(loc),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _navigateToDetails(BuildContext context) {
    Navigator.push(
      context,
      PageRoutes.slideAuto(
        page: ProjectDetailsWrapper(projectId: project.id),
        context: context,
      ),
    );
  }

  Widget _buildImageSection(BuildContext context) {
    return Stack(
      children: [
        // Project Image
        ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
          child: CachedNetworkImage(
            imageUrl: project.primaryImage,
            height: 180,
            width: double.infinity,
            fit: BoxFit.cover,
            placeholder: (context, url) => Shimmer.fromColors(
              baseColor: Colors.grey[300]!,
              highlightColor: Colors.grey[100]!,
              child: Container(
                height: 180,
                color: Colors.white,
              ),
            ),
            errorWidget: (context, url, error) => Container(
              height: 180,
              color: AppColors.lightGray,
              child: const Icon(
                Icons.apartment_rounded,
                size: 60,
                color: AppColors.textSecondary,
              ),
            ),
          ),
        ),
        
        // Gradient Overlay
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(24),
                topRight: Radius.circular(24),
              ),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.black.withValues(alpha:0.6),
                ],
                stops: const [0.5, 1.0],
              ),
            ),
          ),
        ),
        
        // Favourite Badge with remove functionality
        Positioned(
          top: 12,
          right: 12,
          child: BlocBuilder<ProjectWishlistCubit, ProjectWishlistState>(
            builder: (context, state) {
              final isToggling = state is ProjectWishlistToggling && 
                  state.projectId == project.id;
              
              return GestureDetector(
                onTap: isToggling ? null : () {
                  context.read<ProjectWishlistCubit>().toggleWishlist(project.id);
                },
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.1),
                        blurRadius: 8,
                      ),
                    ],
                  ),
                  child: isToggling
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.red,
                          ),
                        )
                      : const Icon(
                          Icons.favorite,
                          size: 20,
                          color: Colors.red,
                        ),
                ),
              );
            },
          ),
        ),
        
        // Listing Number Badge
        Positioned(
          bottom: 12,
          left: 12,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha:0.9),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              project.listingNumber,
              style: const TextStyle(
                fontFamily: FontConstant.cairo,
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
        ),
        
        // Units Count Badge
        if (project.propertiesCount > 0)
          Positioned(
            bottom: 12,
            right: 12,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF10B981), Color(0xFF059669)],
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF10B981).withValues(alpha:0.3),
                    blurRadius: 8,
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.home_work, size: 14, color: Colors.white),
                  const SizedBox(width: 4),
                  Text(
                    '${project.propertiesCount}',
                    style: const TextStyle(
                      fontFamily: FontConstant.cairo,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildPricesSection(AppLocalizations loc) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.primary.withValues(alpha:0.08),
            AppColors.primarySecondary.withValues(alpha:0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.primary.withValues(alpha:0.15),
        ),
      ),
      child: Row(
        children: [
          // Developer Price
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha:0.15),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Icon(
                        Icons.business,
                        size: 14,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        loc.profile_developer_price,
                        style: getRegularStyle(
                          fontSize: FontSize.size10,
                          fontFamily: FontConstant.cairo,
                          color: AppColors.textSecondary,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  _formatPrice(project.developerPrice),
                  style: getBoldStyle(
                    fontSize: FontSize.size14,
                    fontFamily: FontConstant.cairo,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
          ),
          
          // Divider
          Container(
            width: 1,
            height: 40,
            color: AppColors.primary.withValues(alpha:0.2),
          ),
          
          const SizedBox(width: 12),
          
          // Resale Price
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: AppColors.brightOrange.withValues(alpha:0.15),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Icon(
                        Icons.repeat,
                        size: 14,
                        color: AppColors.brightOrange,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        loc.profile_resale_price,
                        style: getRegularStyle(
                          fontSize: FontSize.size10,
                          fontFamily: FontConstant.cairo,
                          color: AppColors.textSecondary,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  _formatPrice(project.resalePrice),
                  style: getBoldStyle(
                    fontSize: FontSize.size14,
                    fontFamily: FontConstant.cairo,
                    color: AppColors.brightOrange,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooter(AppLocalizations loc) {
    return Row(
      children: [
        // Developer Logo
        if (project.companyData.logo != null)
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: AppColors.borderColor,
              ),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(7),
              child: CachedNetworkImage(
                imageUrl: project.companyData.logo!,
                fit: BoxFit.cover,
                errorWidget: (context, url, error) => const Icon(
                  Icons.business,
                  size: 16,
                  color: AppColors.textSecondary,
                ),
              ),
            ),
          )
        else
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha:0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(
              Icons.business,
              size: 16,
              color: AppColors.primary,
            ),
          ),
        
        const SizedBox(width: 8),
        
        // Developer Name
        Expanded(
          child: Text(
            project.companyData.companyName,
            style: getMediumStyle(
              fontSize: FontSize.size12,
              fontFamily: FontConstant.cairo,
              color: AppColors.textPrimary,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        
        // Date
        Text(
          project.createdDate,
          style: getRegularStyle(
            fontSize: FontSize.size11,
            fontFamily: FontConstant.cairo,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }

  String _formatPrice(double price) {
    if (price == 0) return '-';
    
    String priceStr = price.toInt().toString();
    String result = '';
    int count = 0;

    for (int i = priceStr.length - 1; i >= 0; i--) {
      if (count == 3) {
        result = ',$result';
        count = 0;
      }
      result = priceStr[i] + result;
      count++;
    }

    return '$result EGP';
  }
}
