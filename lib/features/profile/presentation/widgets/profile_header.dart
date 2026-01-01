import 'package:amtalek_new/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../data/models/profile_response_model.dart';
import '../../../../core/utils/widgets/network_image_widget.dart';

class ProfileHeader extends StatelessWidget {
  final ProfileResponseModel profile;
  final VoidCallback? onImageTap;

  const ProfileHeader({super.key, required this.profile, this.onImageTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.primary, AppColors.primarySecondary],
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 16),
            // Profile Image with Badge and Edit Icon
            Stack(
              alignment: Alignment.center,
              children: [
                // Image Container
                GestureDetector(
                  onTap: onImageTap,
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 4),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha:0.2),
                          blurRadius: 20,
                          spreadRadius: 5,
                        ),
                      ],
                    ),
                    child: ClipOval(
                      child: profile.profileImage.isNotEmpty
                          ? NetworkImageWidget(
                              key: ValueKey(
                                '${profile.profileImage}_${DateTime.now().millisecondsSinceEpoch}',
                              ),
                              imageUrl:
                                  '${profile.profileImage}?t=${DateTime.now().millisecondsSinceEpoch}',
                              width: 90,
                              height: 90,
                              fit: BoxFit.cover,
                              placeholder: Container(
                                width: 90,
                                height: 90,
                                color: Colors.grey[300],
                                child: const Center(
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 2,
                                  ),
                                ),
                              ),
                              errorWidget: Container(
                                width: 90,
                                height: 90,
                                color: Colors.grey[300],
                                child: const Icon(
                                  Icons.person,
                                  size: 45,
                                  color: Colors.white70,
                                ),
                              ),
                            )
                          : Container(
                              width: 90,
                              height: 90,
                              color: Colors.grey[300],
                              child: const Icon(
                                Icons.person,
                                size: 45,
                                color: Colors.white70,
                              ),
                            ),
                    ),
                  ),
                ),
                // Edit Icon Overlay
                if (onImageTap != null)
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: GestureDetector(
                      onTap: onImageTap,
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.primary,
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                        padding: const EdgeInsets.all(8),
                        child: const Icon(
                          Icons.camera_alt,
                          color: Colors.white,
                          size: 16,
                        ),
                      ),
                    ),
                  ),

                // Status Badge
              ],
            ),
            const SizedBox(height: 12),
            // Name
            Text(
              profile.name,
              style: getBoldStyle(
                fontSize: FontSize.size20,
                fontFamily: FontConstant.cairo,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 4),
            // Email
            Text(
              profile.email,
              style: getRegularStyle(
                fontSize: FontSize.size12,
                fontFamily: FontConstant.cairo,
                color: Colors.white.withValues(alpha:0.9),
              ),
            ),
            const SizedBox(height: 8),
            // Location
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.location_on_rounded, color: Colors.white, size: 16),
                const SizedBox(width: 4),
                Text(
                  '${profile.city?.title ?? AppLocalizations.of(context)!.profile_unknown}, ${profile.country?.title ?? AppLocalizations.of(context)!.profile_unknown}',
                  style: getRegularStyle(
                    fontSize: FontSize.size12,
                    fontFamily: FontConstant.cairo,
                    color: Colors.white.withValues(alpha:0.85),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}
