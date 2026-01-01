import 'package:amtalek_new/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../data/models/profile_response_model.dart';

class ProfileInfoSection extends StatelessWidget {
  final ProfileResponseModel profile;

  const ProfileInfoSection({super.key, required this.profile});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Title
          Text(
            AppLocalizations.of(context)!.profile_personal_information,
            style: getBoldStyle(
              fontSize: FontSize.size18,
              fontFamily: FontConstant.cairo,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 16),

          // Info Cards
          _InfoCard(
            icon: Icons.phone_rounded,
            label: AppLocalizations.of(context)!.profile_phone,
            value: profile.phone,
            color: AppColors.primary,
          ),
          const SizedBox(height: 12),
          _InfoCard(
            icon: Icons.email_rounded,
            label: AppLocalizations.of(context)!.profile_email,
            value: profile.email,
            color: AppColors.primarySecondary,
          ),
          const SizedBox(height: 12),
          _InfoCard(
            icon: Icons.cake_rounded,
            label: AppLocalizations.of(context)!.profile_birthday,
            value: profile.birthday,
            color: AppColors.primary,
          ),
          const SizedBox(height: 12),
          _InfoCard(
            icon: Icons.wc_rounded,
            label: AppLocalizations.of(context)!.profile_gender,
            value: profile.gender.toUpperCase(),
            color: AppColors.primarySecondary,
          ),
          const SizedBox(height: 12),
          _InfoCard(
            icon: Icons.location_city_rounded,
            label: AppLocalizations.of(context)!.profile_city,
            value:
                profile.city?.title ??
                AppLocalizations.of(context)!.profile_not_specified,
            color: AppColors.primary,
          ),
          const SizedBox(height: 12),
          _InfoCard(
            icon: Icons.public_rounded,
            label: AppLocalizations.of(context)!.profile_country,
            value:
                profile.country?.title ??
                AppLocalizations.of(context)!.profile_not_specified,
            color: AppColors.primarySecondary,
          ),
          const SizedBox(height: 12),
          // _InfoCard(
          //   icon: Icons.info_rounded,
          //   label: 'Status',
          //   value: profile.status.toUpperCase(),
          //   color: profile.status == 'active'
          //       ? AppColors.success
          //       : AppColors.errorRed,
          // ),

          // Bio Section
          if (profile.bio.isNotEmpty) ...[
            const SizedBox(height: 20),
            Text(
              AppLocalizations.of(context)!.profile_bio,
              style: getBoldStyle(
                fontSize: FontSize.size18,
                fontFamily: FontConstant.cairo,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha:0.05),
                border: Border.all(
                  color: AppColors.primary.withValues(alpha:0.2),
                  width: 1,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                profile.bio,
                style: getRegularStyle(
                  fontSize: FontSize.size14,
                  fontFamily: FontConstant.cairo,
                  color: AppColors.textSecondary,
                ),
              ),
            ),
          ],

          // Account Info
          //   const SizedBox(height: 20),
          // Text(
          //   'Account Information',
          //   style: getBoldStyle(
          //     fontSize: FontSize.size18,
          //     fontFamily: FontConstant.cairo,
          //     color: AppColors.textPrimary,
          //   ),
          // ),
          // const SizedBox(height: 12),
          // // _InfoCard(
          // //   icon: Icons.android_rounded,
          // //   label: 'Created From',
          // //   value: profile.createdFrom.toUpperCase(),
          // //   color: AppColors.primary,
          // // ),
          // const SizedBox(height: 12),
          // _InfoCard(
          //   icon: Icons.calendar_today_rounded,
          //   label: 'Created Date',
          //   value: profile.createdDate,
          //   color: AppColors.brightOrange,
          // ),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _InfoCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha:0.2), width: 1),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha:0.08),
            blurRadius: 8,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withValues(alpha:0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: getRegularStyle(
                    fontSize: FontSize.size12,
                    fontFamily: FontConstant.cairo,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: getSemiBoldStyle(
                    fontSize: FontSize.size14,
                    fontFamily: FontConstant.cairo,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
