import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_svg/svg.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../data/models/property_model.dart';

class PropertyCardGrid extends StatelessWidget {
  final PropertyModel property;

  const PropertyCardGrid({super.key, required this.property});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: property.isFeatured 
              ? AppColors.yellow.withValues(alpha: 0.3)
              : AppColors.borderColor.withValues(alpha: 0.15),
          width: 3,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // Image Section with Overlay Info
          Stack(
            children: [
              // Image
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
                child: CachedNetworkImage(
                  imageUrl: property.imageUrl,
                  width: double.infinity,
                  height: 160,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Shimmer.fromColors(
                    baseColor: AppColors.shimmerBase,
                    highlightColor: AppColors.shimmerHighlight,
                    child: Container(color: AppColors.white),
                  ),
                  errorWidget: (context, url, error) => Container(
                    color: AppColors.lightGray,
                    child: const Icon(Icons.error, color: AppColors.grey),
                  ),
                ),
              ),

              // Gradient Overlay
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20),
                    ),
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withValues(alpha: 0.3),
                      ],
                      stops: const [0.5, 1.0],
                    ),
                  ),
                ),
              ),

              // Featured Badge (Top Right)
              if (property.isFeatured)
                Positioned(
                  top: 12,
                  right: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color:  Color(0xFFFFD700),
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFFFFD700).withValues(alpha: 0.4),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.star,
                          color: AppColors.black,
                          size: 12,
                        ),
                        const SizedBox(width: 3),
                        Text(
                          'مميز',
                          style: getBoldStyle(
                            fontSize: FontSize.size10,
                            fontFamily: FontConstant.cairo,
                            color: AppColors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

              // Listing Type Badge (Top Left)
              Positioned(
                top: 12,
                left: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: property.listingType == 'بيع'
                        ? const Color(0xFF10B981)
                        : AppColors.brightOrange,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    property.listingType,
                    style: getBoldStyle(
                      fontSize: FontSize.size10,
                      fontFamily: FontConstant.cairo,
                      color: AppColors.white,
                    ),
                  ),
                ),
              ),

              // Price Badge (Bottom)
              Positioned(
                bottom: 12,
                right: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.15),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        'ج.م',
                        style: getRegularStyle(
                          fontSize: FontSize.size9,
                          fontFamily: FontConstant.cairo,
                          color: AppColors.textLight70,
                        ),
                      ),
                      const SizedBox(width: 3),
                      Text(
                        _formatPriceNumeric(property.price),
                        style: getBoldStyle(
                          fontSize: FontSize.size13,
                          fontFamily: FontConstant.cairo,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Favorite Icon (Bottom Left)
              Positioned(
                bottom: 12,
                left: 12,
                child: Container(
                  padding: const EdgeInsets.all(7),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.15),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.favorite_border,
                    color: AppColors.brightOrange,
                    size: 18,
                  ),
                ),
              ),
            ],
          ),

          // Content Section
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                // Title
                Text(
                  property.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.right,
                  style: getBoldStyle(
                    fontSize: FontSize.size13,
                    fontFamily: FontConstant.cairo,
                    color: AppColors.textPrimary,
                  ),
                ),

                const SizedBox(height: 6),

                // Location
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Text(
                        property.address,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.right,
                        style: getRegularStyle(
                          fontSize: FontSize.size10,
                          fontFamily: FontConstant.cairo,
                          color: AppColors.textLight70,
                        ),
                      ),
                    ),
                    const SizedBox(width: 3),
                    const Icon(
                      Icons.location_on,
                      size: 11,
                      color: AppColors.brightOrange,
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                // Details Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildDetailItem(
                      "assets/icons/area.svg",
                      '${property.area.toInt()}',
                      'م²',
                    ),
                    _buildDetailItem(
                      "assets/icons/bathroom.svg",
                      '${property.bathrooms}',
                      'حمام',
                    ),
                    _buildDetailItem(
                      "assets/icons/bed.svg",
                      '${property.bedrooms}',
                      'غرفة',
                    ),
                  ],
                ),

                const SizedBox(height: 15),

                // Agency Info
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      property.agencyName,
                      style: getMediumStyle(
                        fontSize: FontSize.size10,
                        fontFamily: FontConstant.cairo,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Container(
                      padding: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: CachedNetworkImage(
                        imageUrl: property.agencyLogo,
                        width: 20,
                        height: 20,
                        errorWidget: (context, url, error) => const Icon(
                          Icons.business,
                          size: 14,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailItem(String icon, String value, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SvgPicture.asset(
          icon,
          width: 16,
          height: 16,
          colorFilter: ColorFilter.mode(
            AppColors.primary.withValues(alpha: 0.7),
            BlendMode.srcIn,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          value,
          style: getBoldStyle(
            fontSize: FontSize.size11,
            fontFamily: FontConstant.cairo,
            color: AppColors.textPrimary,
          ),
        ),
        Text(
          label,
          style: getRegularStyle(
            fontSize: FontSize.size8,
            fontFamily: FontConstant.cairo,
            color: AppColors.textLight70,
          ),
        ),
      ],
    );
  }

  String _formatPriceNumeric(double price) {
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

    return result;
  }
}
