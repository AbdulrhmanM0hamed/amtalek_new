import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_svg/svg.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../data/models/property_model.dart';

class PropertyCardCarousel extends StatelessWidget {
  final PropertyModel property;

  const PropertyCardCarousel({super.key, required this.property});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withValues(alpha: 0.15),
            blurRadius: 25,
            offset: const Offset(0, 10),
            spreadRadius: 0,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Stack(
          children: [
            // Background Image
            CachedNetworkImage(
              imageUrl: property.imageUrl,
              width: double.infinity,
              height: double.infinity,
              fit: BoxFit.cover,
              placeholder: (context, url) => Shimmer.fromColors(
                baseColor: AppColors.shimmerBase,
                highlightColor: AppColors.shimmerHighlight,
                child: Container(color: AppColors.white),
              ),
              errorWidget: (context, url, error) => Container(
                color: AppColors.lightGray,
                child: const Icon(Icons.error, color: AppColors.grey, size: 50),
              ),
            ),

            // Dark Gradient Overlay
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withValues(alpha: 0.1),
                      Colors.black.withValues(alpha: 0.5),
                      Colors.black.withValues(alpha: 0.5),
                    ],
                    stops: const [0.0, 0.5, 1.0],
                  ),
                ),
              ),
            ),

            // Content
            Positioned.fill(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    // Top Row - Badges
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Favorite Icon
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: AppColors.white.withValues(alpha: 0.9),
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.2),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.favorite_border,
                            color: AppColors.brightOrange,
                            size: 22,
                          ),
                        ),

                        // Badges Row
                        Row(
                          children: [
                            // Listing Type Badge
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: property.listingType == 'بيع'
                                    ? const Color(0xFF10B981)
                                    : AppColors.brightOrange,
                                borderRadius: BorderRadius.circular(12),
                                boxShadow: [
                                  BoxShadow(
                                    color:
                                        (property.listingType == 'بيع'
                                                ? const Color(0xFF10B981)
                                                : AppColors.brightOrange)
                                            .withValues(alpha: 0.4),
                                    blurRadius: 12,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: Text(
                                property.listingType,
                                style: getBoldStyle(
                                  fontSize: FontSize.size12,
                                  fontFamily: FontConstant.cairo,
                                  color: AppColors.white,
                                ),
                              ),
                            ),

                            if (property.isFeatured) ...[
                              const SizedBox(width: 8),
                              // Featured Badge
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: Color(0xFFFFD700),
                                  borderRadius: BorderRadius.circular(12),
                                  boxShadow: [
                                    BoxShadow(
                                      color: const Color(
                                        0xFFFFD700,
                                      ).withValues(alpha: 0.0),
                                      blurRadius: 12,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(
                                      Icons.workspace_premium,
                                      color: AppColors.black,
                                      size: 14,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      'مميز',
                                      style: getBoldStyle(
                                        fontSize: FontSize.size12,
                                        fontFamily: FontConstant.cairo,
                                        color: AppColors.black,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ],
                        ),
                      ],
                    ),

                    const Spacer(),

                    // Bottom Content
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        // Title
                        Text(
                          property.name,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.right,
                          style: getBoldStyle(
                            fontSize: FontSize.size20,
                            fontFamily: FontConstant.cairo,
                            color: AppColors.white,
                          ),
                        ),

                        const SizedBox(height: 8),

                        // Location
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Flexible(
                              child: Text(
                                property.address,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                textAlign: TextAlign.right,
                                style: getRegularStyle(
                                  fontSize: FontSize.size13,
                                  fontFamily: FontConstant.cairo,
                                  color: AppColors.white.withValues(alpha: 0.9),
                                ),
                              ),
                            ),
                            const SizedBox(width: 6),
                            const Icon(
                              Icons.location_on,
                              size: 16,
                              color: AppColors.brightOrange,
                            ),
                          ],
                        ),

                        const SizedBox(height: 16),

                        // Details Container
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: AppColors.white.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: AppColors.white.withValues(alpha: 0.3),
                              width: 1,
                            ),
                          ),
                          child: Column(
                            children: [
                              // Details Row
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  _buildDetailItem(
                                    "assets/icons/area.svg",
                                    '${property.area.toInt()}',
                                    'م²',
                                  ),
                                  Container(
                                    width: 1,
                                    height: 20,
                                    color: AppColors.white.withValues(
                                      alpha: 0.3,
                                    ),
                                  ),
                                  _buildDetailItem(
                                    "assets/icons/bathroom.svg",
                                    '${property.bathrooms}',
                                    'حمام',
                                  ),
                                  Container(
                                    width: 1,
                                    height: 20,
                                    color: AppColors.white.withValues(
                                      alpha: 0.3,
                                    ),
                                  ),
                                  _buildDetailItem(
                                    "assets/icons/bed.svg",
                                    '${property.bedrooms}',
                                    'غرفة',
                                  ),
                                ],
                              ),

                              const SizedBox(height: 12),

                              Divider(
                                height: 1,
                                thickness: 1,
                                color: AppColors.white.withValues(alpha: 0.2),
                              ),

                              const SizedBox(height: 12),

                              // Price and Agency Row
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  // Agency
                                  Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(3),
                                        decoration: BoxDecoration(
                                          color: AppColors.white,
                                          borderRadius: BorderRadius.circular(
                                            6,
                                          ),
                                        ),
                                        child: CachedNetworkImage(
                                          imageUrl: property.agencyLogo,
                                          width: 20,
                                          height: 20,
                                          errorWidget: (context, url, error) =>
                                              const Icon(
                                                Icons.business,
                                                size: 18,
                                                color: AppColors.primary,
                                              ),
                                        ),
                                      ),
                                      const SizedBox(width: 6),
                                      Text(
                                        property.agencyName,
                                        style: getMediumStyle(
                                          fontSize: FontSize.size11,
                                          fontFamily: FontConstant.cairo,
                                          color: AppColors.white,
                                        ),
                                      ),
                                    ],
                                  ),

                                  // Price
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.baseline,
                                    textBaseline: TextBaseline.alphabetic,
                                    children: [
                                      Text(
                                        'ج.م',
                                        style: getRegularStyle(
                                          fontSize: FontSize.size12,
                                          fontFamily: FontConstant.cairo,
                                          color: AppColors.white.withValues(
                                            alpha: 0.8,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        _formatPriceNumeric(property.price),
                                        style: getBoldStyle(
                                          fontSize: FontSize.size20,
                                          fontFamily: FontConstant.cairo,
                                          color: AppColors.white,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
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

  Widget _buildDetailItem(String icon, String value, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SvgPicture.asset(
          icon,
          width: 20,
          height: 20,
          colorFilter: const ColorFilter.mode(AppColors.white, BlendMode.srcIn),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: getBoldStyle(
            fontSize: FontSize.size14,
            fontFamily: FontConstant.cairo,
            color: AppColors.white,
          ),
        ),
        Text(
          label,
          style: getRegularStyle(
            fontSize: FontSize.size10,
            fontFamily: FontConstant.cairo,
            color: AppColors.white.withValues(alpha: .9),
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
