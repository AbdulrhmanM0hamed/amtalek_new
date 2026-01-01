import 'package:flutter/material.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/utils/constant/font_manger.dart';

class ProjectHeaderCardNew extends StatelessWidget {
  final String projectName;
  final String address;
  final String location;
  final String listingNumber;
  final int views;

  const ProjectHeaderCardNew({
    super.key,
    required this.projectName,
    required this.address,
    required this.location,
    required this.listingNumber,
    required this.views,
  });

  @override
  Widget build(BuildContext context) {
   // final loc = AppLocalizations.of(context)!;

    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha:0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Project Name
          Text(
            projectName,
            style: getBoldStyle(
              fontFamily: FontConstant.cairo,
              fontSize: FontSize.size20,
              color: AppColors.textPrimary,
            ),
          ),

          const SizedBox(height: 12),

          // Address
          if (address.isNotEmpty)
            Row(
              children: [
                Icon(
                  Icons.location_on_outlined,
                  size: 18,
                  color: AppColors.primary,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    address,
                    style: getRegularStyle(
                      fontFamily: FontConstant.cairo,
                      fontSize: FontSize.size14,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
              ],
            ),

          if (address.isNotEmpty) const SizedBox(height: 8),

          // Location
          Row(
            children: [
              Icon(
                Icons.location_pin,
                size: 20,
                color: AppColors.red,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  location,
                  style: getRegularStyle(
                    fontFamily: FontConstant.cairo,
                    fontSize: FontSize.size14,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Listing Number & Views
          Row(
            children: [
              // Listing Number
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha:0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.tag,
                      size: 14,
                      color: AppColors.primary,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      listingNumber,
                      style: getMediumStyle(
                        fontFamily: FontConstant.cairo,
                        fontSize: FontSize.size12,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 12),

              // // Views
              // Container(
              //   padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              //   decoration: BoxDecoration(
              //     color: Colors.grey[100],
              //     borderRadius: BorderRadius.circular(8),
              //   ),
              //   child: Row(
              //     mainAxisSize: MainAxisSize.min,
              //     children: [
              //       Icon(
              //         Icons.visibility_outlined,
              //         size: 14,
              //         color: Colors.grey[600],
              //       ),
              //       const SizedBox(width: 4),
              //       Text(
              //         '$views ${loc.views}',
              //         style: getMediumStyle(
              //           fontFamily: FontConstant.cairo,
              //           fontSize: FontSize.size12,
              //           color: Colors.grey[600]!,
              //         ),
              //       ),
              //     ],
              //   ),
              // ),
            ],
          ),
        ],
      ),
    );
  }
}
