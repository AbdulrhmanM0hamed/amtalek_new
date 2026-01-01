import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shimmer/shimmer.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../data/models/city_model.dart';

class CityCardNew extends StatelessWidget {
  final CityModel city;

  const CityCardNew({super.key, required this.city});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 180,
      height: 240,
      decoration: BoxDecoration(
        color: Colors.grey[20],
        borderRadius: BorderRadius.circular(10),
      
      ),
      child: Stack(
        children: [
          // Background Image
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: CachedNetworkImage(
              imageUrl: city.imageUrl,
              height: double.infinity,
              width: double.infinity,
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
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.black.withValues(alpha: 0.3),
                  Colors.black.withValues(alpha: 0.5),
                ],
                stops: const [0.0, 0.5, 1.0],
              ),
            ),
          ),

          // Top Badge
          // Positioned(
          //   top: 12,
          //   left: 12,
          //   child: Container(
          //     padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          //     decoration: BoxDecoration(
          //       gradient: LinearGradient(
          //         colors: [
          //           AppColors.green,
          //           const Color.fromARGB(255, 4, 180, 10)
          //         ],
          //       ),
          //       borderRadius: BorderRadius.circular(20),
          //       boxShadow: [
          //         BoxShadow(
          //           color: AppColors.primary.withValues(alpha:0.4),
          //           blurRadius: 8,
          //           offset: const Offset(0, 4),
          //         ),
          //       ],
          //     ),
          //     child: Row(
          //       mainAxisSize: MainAxisSize.min,
          //       children: [
          //         const Icon(
          //           Icons.apartment,
          //           size: 12,
          //           color: AppColors.white,
          //         ),
          //         const SizedBox(width: 4),
          //         Text(
          //           '${city.projectCount}+',
          //           style: getBoldStyle(
          //             fontSize: FontSize.size11,
          //             fontFamily: FontConstant.cairo,
          //             color: AppColors.white,
          //           ),
          //         ),
          //       ],
          //     ),
          //   ),
          // ),

          // Content at Bottom
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withValues(alpha: 0.9),
                  ],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  // City Name
                  Text(
                    city.name,
                    textAlign: TextAlign.right,
                    style: getBoldStyle(
                      fontSize: FontSize.size18,
                      fontFamily: FontConstant.cairo,
                      color: AppColors.white,
                    ),
                  ),

                  const SizedBox(height: 4),

                  // Properties Count with Icons
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // للإيجار
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: AppColors.brightOrange.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: const FaIcon(
                              FontAwesomeIcons.key,
                              size: 10,
                              color: AppColors.white,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            '${city.rentPropertiesCount}',
                            style: getBoldStyle(
                              fontSize: FontSize.size12,
                              fontFamily: FontConstant.cairo,
                              color: AppColors.white,
                            ),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'للإيجار',
                            style: getRegularStyle(
                              fontSize: FontSize.size10,
                              fontFamily: FontConstant.cairo,
                              color: AppColors.white.withValues(alpha: 0.8),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      // للبيع
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: AppColors.green.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: const FaIcon(
                              FontAwesomeIcons.handHoldingDollar,
                              size: 10,
                              color: AppColors.white,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            '${city.salePropertiesCount}',
                            style: getBoldStyle(
                              fontSize: FontSize.size12,
                              fontFamily: FontConstant.cairo,
                              color: AppColors.white,
                            ),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'للبيع',
                            style: getRegularStyle(
                              fontSize: FontSize.size10,
                              fontFamily: FontConstant.cairo,
                              color: AppColors.white.withValues(alpha: 0.8),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      // الكمبوندات
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: AppColors.primary.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: const FaIcon(
                              FontAwesomeIcons.building,
                              size: 10,
                              color: AppColors.white,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            '${city.compoundsCount}',
                            style: getBoldStyle(
                              fontSize: FontSize.size12,
                              fontFamily: FontConstant.cairo,
                              color: AppColors.white,
                            ),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'كمبوند',
                            style: getRegularStyle(
                              fontSize: FontSize.size10,
                              fontFamily: FontConstant.cairo,
                              color: AppColors.white.withValues(alpha: 0.8),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  // Explore Button
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      color: AppColors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: AppColors.white.withValues(alpha: 0.3),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                      
                        Text(
                          'استكشف المدينة',
                          style: getMediumStyle(
                            fontSize: FontSize.size12,
                            fontFamily: FontConstant.cairo,
                            color: AppColors.white,
                          ),
                        ),
                        const SizedBox(width: 4),
                        const Icon(
                          Icons.arrow_forward_ios,
                          size: 12,
                          color: AppColors.white,
                        ),
                      
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
