import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/helpers/location_helper.dart';
import '../../../../generated/app_localizations.dart';

class ProjectMapSection extends StatelessWidget {
  final String? mapIframe;
  final String? projectTitle;

  const ProjectMapSection({
    super.key,
    this.mapIframe,
    this.projectTitle,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final coords = LocationHelper.extractLatLngFromIframe(mapIframe);

    // If no coordinates available, don't show anything
    if (coords == null) {
      return const SizedBox.shrink();
    }

    final position = LatLng(coords['lat']!, coords['lng']!);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Header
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
                  Icons.location_on,
                  color: Colors.white,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                l10n?.location ?? 'الموقع',
                style: getBoldStyle(
                  fontFamily: FontConstant.cairo,
                  fontSize: FontSize.size18,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Map Container
          GestureDetector(
            onVerticalDragStart: (_) {},
            onVerticalDragUpdate: (_) {},
            onVerticalDragEnd: (_) {},
            child: Container(
              height: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: AppColors.primary.withValues(alpha:0.2),
                  width: 2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha:0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Stack(
                  children: [
                    // Google Map
                    GoogleMap(
                      initialCameraPosition: CameraPosition(
                        target: position,
                        zoom: 15,
                      ),
                      markers: {
                        Marker(
                          markerId: const MarkerId('project_location'),
                          position: position,
                          infoWindow: InfoWindow(title: projectTitle ?? ''),
                        ),
                      },
                      zoomControlsEnabled: true,
                      mapToolbarEnabled: false,
                      myLocationButtonEnabled: false,
                      scrollGesturesEnabled: true,
                      zoomGesturesEnabled: true,
                      rotateGesturesEnabled: false,
                      tiltGesturesEnabled: false,
                    ),
                    // Open in Maps Button
                    Positioned(
                      bottom: 12,
                      left: 12,
                      child: _buildOpenMapsButton(context, coords, l10n),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOpenMapsButton(
    BuildContext context,
    Map<String, double> coords,
    AppLocalizations? l10n,
  ) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => _openInGoogleMaps(coords),
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha:0.15),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.directions,
                color: AppColors.primary,
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                l10n?.openInMaps ?? 'اذهب لخرائط جوجل',
                style: getBoldStyle(
                  fontFamily: FontConstant.cairo,
                  fontSize: FontSize.size14,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(width: 4),
              Icon(
                Icons.arrow_forward_ios,
                color: AppColors.primary,
                size: 14,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _openInGoogleMaps(Map<String, double> coords) async {
    final url = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=${coords['lat']},${coords['lng']}',
    );
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }
}
