import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../data/models/project_model.dart';

class ProjectCardCarousel extends StatelessWidget {
  final ProjectModel project;

  const ProjectCardCarousel({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Navigate to project details demo page
        // Navigator.push(
        //   context,
        //   MaterialPageRoute(
        //     builder: (context) => const ProjectDetailsDemoPage(),
        //   ),
        // );
      },
      child: Container(
      margin: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.15),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Background Image
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: CachedNetworkImage(
              imageUrl: project.imageUrl,
              width: double.infinity,
              height: double.infinity,
              fit: BoxFit.cover,
              placeholder: (context, url) => Container(
                color: Colors.grey[300],
                child: const Center(
                  child: CircularProgressIndicator(),
                ),
              ),
              errorWidget: (context, url, error) => Container(
                color: Colors.grey[300],
                child: const Icon(
                  Icons.image_not_supported,
                  color: Colors.grey,
                  size: 50,
                ),
              ),
            ),
          ),

          // Gradient Overlay
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.black.withValues(alpha: 0.3),
                  Colors.black.withValues(alpha: 0.7),
                ],
                stops: const [0.0, 0.5, 1.0],
              ),
            ),
          ),

          // Content
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Top Row - Badges
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Favorite Icon
                  

                      // Badge
                      if (project.badge.isNotEmpty)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: project.isFeatured
                                ? const Color(0xFFFFD700)
                                : AppColors.primary,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: (project.isFeatured
                                        ? const Color(0xFFFFD700)
                                        : AppColors.primary)
                                    .withValues(alpha: 0.5),
                                blurRadius: 12,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Text(
                            project.badge,
                            style: getBoldStyle(
                              fontSize: FontSize.size11,
                              fontFamily: FontConstant.cairo,
                              color: project.isFeatured
                                  ? AppColors.textPrimary
                                  : AppColors.white,
                            ),
                          ),
                        ),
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
                          color: AppColors.red,
                          size: 20,
                        ),
                      ),
                    ],
                  ),

                  const Spacer(),

                  // Bottom Content
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Starting Price
                    

                      const SizedBox(height: 12),

                      // Project Name
                      Text(
                        project.name,
                        style: getBoldStyle(
                          fontSize: FontSize.size18,
                          fontFamily: FontConstant.cairo,
                          color: AppColors.white,
                        ),
                        textAlign: TextAlign.right,
                      ),

                      const SizedBox(height: 6),

                      // Location
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            project.location,
                            style: getRegularStyle(
                              fontSize: FontSize.size14,
                              fontFamily: FontConstant.cairo,
                              color: AppColors.white.withValues(alpha: 0.9),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Icon(
                            Icons.location_on,
                            color: AppColors.white.withValues(alpha: 0.9),
                            size: 16,
                          ),
                        ],
                      ),

                      const SizedBox(height: 12),

                      // Developer Info
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                         
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.white.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(
                                color: AppColors.white.withValues(alpha: 0.3),
                                width: 1,
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  project.developerName,
                                  style: getMediumStyle(
                                    fontSize: FontSize.size12,
                                    fontFamily: FontConstant.cairo,
                                    color: AppColors.white,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  padding: const EdgeInsets.all(2),
                                  decoration: BoxDecoration(
                                    color: AppColors.white,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: CachedNetworkImage(
                                    imageUrl: project.developerLogo,
                                    width: 20,
                                    height: 20,
                                    errorWidget: (context, url, error) => const Icon(
                                      Icons.business,
                                      size: 20,
                                      color: AppColors.primary,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Row(
                            children: [
                              Text(
                                'يبدأ من ',
                                style: getMediumStyle(
                                  fontSize: FontSize.size12,
                                  fontFamily: FontConstant.cairo,
                                  color: AppColors.white,
                                ),
                              ),
                              Text(
                                '${_formatPrice(project.startingPrice)} ج.م',
                                style: getBoldStyle(
                                fontSize: FontSize.size16,
                                fontFamily: FontConstant.cairo,
                                color: AppColors.white,
                              ),
                            ),
                          ],
                        ),
                      ]),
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

  String _formatPrice(double price) {
    // تحويل السعر إلى string مع الفواصل
    String priceStr = price.toStringAsFixed(0);
    
    // إضافة الفواصل كل 3 أرقام
    String formattedPrice = '';
    int counter = 0;
    
    for (int i = priceStr.length - 1; i >= 0; i--) {
      if (counter == 3) {
        formattedPrice = ',$formattedPrice';
        counter = 0;
      }
      formattedPrice = priceStr[i] + formattedPrice;
      counter++;
    }
    
    return formattedPrice;
  }
}
