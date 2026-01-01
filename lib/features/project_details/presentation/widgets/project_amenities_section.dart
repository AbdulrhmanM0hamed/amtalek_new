import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../../../generated/app_localizations.dart';
import '../../data/models/project_specs_response.dart';

class ProjectAmenitiesSection extends StatelessWidget {
  final List<ProjectAmenity> amenities;

  const ProjectAmenitiesSection({super.key, required this.amenities});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Title with count badge
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColors.primary,
                      AppColors.primary.withValues(alpha:0.7),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.star_rounded,
                  color: Colors.white,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                loc.amenities,
                style: getBoldStyle(
                  fontFamily: FontConstant.cairo,
                  fontSize: FontSize.size18,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // Amenities Grid - 2 items per row
          _buildAmenitiesGrid(),
        ],
      ),
    );
  }

  Widget _buildAmenitiesGrid() {
    final List<Widget> rows = [];

    for (int i = 0; i < amenities.length; i += 2) {
      final firstItem = amenities[i];
      final secondItem = i + 1 < amenities.length ? amenities[i + 1] : null;

      rows.add(
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Row(
            children: [
              Expanded(child: _AmenityCard(amenity: firstItem)),
              const SizedBox(width: 12),
              Expanded(
                child: secondItem != null
                    ? _AmenityCard(amenity: secondItem)
                    : const SizedBox(),
              ),
            ],
          ),
        ),
      );
    }

    return Column(children: rows);
  }
}

class _AmenityCard extends StatelessWidget {
  final ProjectAmenity amenity;

  const _AmenityCard({required this.amenity});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[300]!, width: 1),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          if (amenity.image.isNotEmpty)
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: CachedNetworkImage(
                imageUrl: amenity.image,
                width: 22,
                height: 22,
                fit: BoxFit.contain,
                placeholder: (context, url) => Container(
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                errorWidget: (context, url, error) => Icon(
                  Icons.check_circle_outline,
                  size: 20,
                  color: Colors.grey[500],
                ),
              ),
            )
          else
            Icon(Icons.check_circle_outline, size: 20, color: Colors.grey[500]),
          // Amenity Name (on the left)
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              amenity.name,
              style: getMediumStyle(
                fontFamily: FontConstant.cairo,
                fontSize: FontSize.size12,
                color: AppColors.textPrimary,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.start,
            ),
          ),

          const SizedBox(width: 8),

          // Amenity Icon/Image (on the right)
        ],
      ),
    );
  }
}
