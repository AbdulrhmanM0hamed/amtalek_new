import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_svg/svg.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../data/models/property_model.dart';

class PropertyCardHorizontal extends StatelessWidget {
  final PropertyModel property;

  const PropertyCardHorizontal({super.key, required this.property});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280,
      height: 120,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withValues(alpha: 0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(
          color: property.isFeatured
              ? const Color(0xFFFFD700)
              : AppColors.borderColor.withValues(alpha: 0.2),
          width: 2,
        ),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topRight: Radius.circular(16),
              bottomRight: Radius.circular(16),
            ),
            child: Stack(
              children: [
                CachedNetworkImage(
                  imageUrl: property.imageUrl,
                  width: 130,
                  height: 120,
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

                if (property.isFeatured)
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFD700),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.workspace_premium,
                            color: AppColors.black,
                            size: 12,
                          ),
                          const SizedBox(width: 2),
                          Text(
                            'مميز',
                            style: getBoldStyle(
                              fontSize: FontSize.size9,
                              fontFamily: FontConstant.cairo,
                              color: AppColors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                Positioned(
                  bottom: 8,
                  left: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: property.listingType == 'بيع'
                          ? const Color(0xFF10B981)
                          : AppColors.primary,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      property.listingType,
                      style: getBoldStyle(
                        fontSize: FontSize.size9,
                        fontFamily: FontConstant.cairo,
                        color: AppColors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Content Section
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        property.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.right,
                        style: getSemiBoldStyle(
                          fontSize: FontSize.size13,
                          fontFamily: FontConstant.cairo,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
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
                          const SizedBox(width: 4),
                          const Icon(
                            Icons.location_on,
                            size: 10,
                            color: AppColors.brightOrange,
                          ),
                        ],
                      ),
                    ],
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      _buildDetailItem(
                        "assets/icons/area.svg",
                        '${property.area.toInt()}',
                        'م²',
                      ),
                      const SizedBox(width: 4),
                      Container(
                        width: 1,
                        height: 14,
                        color: const Color.fromARGB(
                          146,
                          189,
                          189,
                          189,
                        ).withValues(alpha: 0.5),
                      ),
                      const SizedBox(width: 8),
                      _buildDetailItem(
                        "assets/icons/bathroom.svg",
                        '${property.bathrooms}',
                        "حمام",
                      ),
                      const SizedBox(width: 4),
                      Container(
                        width: 1,
                        height: 14,
                        color: const Color.fromARGB(
                          146,
                          189,
                          189,
                          189,
                        ).withValues(alpha: 0.5),
                      ),
                      const SizedBox(width: 8),

                      _buildDetailItem(
                        "assets/icons/bed.svg",
                        '${property.bedrooms}',
                        "غرفة",
                      ),
                    ],
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              color: AppColors.scaffoldBackground,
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
                          const SizedBox(width: 4),
                          Text(
                            property.agencyName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: getSemiBoldStyle(
                              fontSize: FontSize.size10,
                              fontFamily: FontConstant.cairo,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ],
                      ),

                      Row(
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          
                          Text(
                            _formatPriceNumeric(property.price),
                            style: getBoldStyle(
                              fontSize: FontSize.size15,
                              fontFamily: FontConstant.cairo,
                              color: AppColors.primary,
                            ),
                          ),
                                                    const SizedBox(width: 2),

                          Text(
                            'ج.م',
                            style: getRegularStyle(
                              fontSize: FontSize.size10,
                              fontFamily: FontConstant.cairo,
                              color: AppColors.textLight70,
                            ),
                          ),
                          const SizedBox(width: 2),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Image Section
        ],
      ),
    );
  }

  Widget _buildDetailItem(String icon, String value, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SvgPicture.asset(icon, width: 16, height: 16),
        const SizedBox(width: 2),

        Text(
          value,
          style: getBoldStyle(
            fontSize: FontSize.size11,
            fontFamily: FontConstant.cairo,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(width: 3),
        Text(
          label,
          style: getRegularStyle(
            fontSize: FontSize.size11,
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
