import 'package:amtalek_new/core/cubit/language_cubit.dart';
import 'package:amtalek_new/core/utils/constant/font_manger.dart';
import 'package:amtalek_new/core/utils/constant/styles_manger.dart';
import 'package:amtalek_new/core/utils/theme/app_colors.dart';
import 'package:amtalek_new/features/profile/data/models/current_package_model.dart';
import 'package:amtalek_new/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PackageHeaderCard extends StatelessWidget {
  final CurrentPackageModel package;

  const PackageHeaderCard({super.key, required this.package});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final isArabic = context.watch<LanguageCubit>().state.locale.languageCode == 'ar';
    final packageName = isArabic 
        ? package.packageInfo.nameAr 
        : package.packageInfo.nameEn;
    final subTitle = isArabic 
        ? package.packageInfo.subTitleAr 
        : package.packageInfo.subTitleEn;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: package.packageInfo.isFeatured
              ? [AppColors.primarySecondary, AppColors.primarySecondary.withValues(alpha: 0.8)]
              : [AppColors.primary, AppColors.primary.withValues(alpha: 0.8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: (package.packageInfo.isFeatured
                    ? const Color(0xFF667EEA)
                    : AppColors.primary)
                .withValues(alpha: 0.4),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Background pattern
          Positioned(
            right: -30,
            top: -30,
            child: Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: .1),
              ),
            ),
          ),
          Positioned(
            left: -20,
            bottom: -20,
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha:0.05),
              ),
            ),
          ),
          // Content
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Package badge and name row
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (package.packageInfo.isFeatured)
                            Container(
                              margin: const EdgeInsets.only(bottom: 6),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.amber,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(
                                    Icons.star_rounded,
                                    size: 12,
                                  ),
                                  const SizedBox(width: 3),
                                  Text(
                                    loc.package_featured,
                                    style: getBoldStyle(
                                      fontSize: FontSize.size9,
                                      fontFamily: FontConstant.cairo,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          Text(
                            packageName.isNotEmpty ? packageName : package.packageInfo.name,
                            style: getBoldStyle(
                              fontSize: FontSize.size20,
                              fontFamily: FontConstant.cairo,
                              color: Colors.white,
                            ),
                          ),
                          if (subTitle.isNotEmpty)
                            Text(
                              subTitle,
                              style: getRegularStyle(
                                fontSize: FontSize.size12,
                                fontFamily: FontConstant.cairo,
                                color: Colors.white.withValues(alpha: 0.8),
                              ),
                            ),
                        ],
                      ),
                    ),
                    // Status badge
                    _buildStatusBadge(context),
                  ],
                ),
                const SizedBox(height: 12),
                // Price and validity - compact row
                Row(
                  children: [
                    // Price
                    Expanded(
                      child: _buildInfoItemCompact(
                        context,
                        icon: Icons.payments_outlined,
                        label: loc.package_price,
                        value: '${package.actualPayment} ${loc.currency_egp}',
                      ),
                    ),
                    Container(
                      width: 1,
                      height: 30,
                      color: Colors.white.withValues(alpha: 0.3),
                    ),
                    // Valid until
                    Expanded(
                      child: _buildInfoItemCompact(
                        context,
                        icon: Icons.calendar_today_outlined,
                        label: loc.package_valid_until,
                        value: package.validUntil,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                // Remaining days indicator - compact
                _buildRemainingDaysIndicator(context),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    Color bgColor;
    String text;
    IconData icon;

    if (package.isExpired) {
      bgColor = Colors.red;
      text = loc.package_status_expired;
      icon = Icons.error_outline;
    } else if (package.isAboutToExpire) {
      bgColor = Colors.orange;
      text = loc.package_status_expiring;
      icon = Icons.warning_amber_outlined;
    } else {
      bgColor = const Color.fromARGB(255, 77, 190, 80);
      text = loc.package_status_active;
      icon = Icons.check_circle_outline;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bgColor.withValues(alpha:0.2),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: bgColor.withValues(alpha:0.5)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 14),
          const SizedBox(width: 4),
          Text(
            text,
            style: getSemiBoldStyle(
              fontSize: FontSize.size10,
              fontFamily: FontConstant.cairo,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoItemCompact(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: Colors.white.withValues(alpha: 0.8), size: 18),
        const SizedBox(width: 6),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: getSemiBoldStyle(
                fontSize: FontSize.size12,
                fontFamily: FontConstant.cairo,
                color: Colors.white.withValues(alpha: 0.7),
              ),
            ),
            Text(
              value,
              style: getBoldStyle(
                fontSize: FontSize.size15,
                fontFamily: FontConstant.cairo,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildRemainingDaysIndicator(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final days = package.remainingDays;
    final totalDays = _calculateTotalDays();
    final progress = totalDays > 0 
        ? (days / totalDays).clamp(0.0, 1.0) 
        : 0.0;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Text(
            loc.package_remaining_days,
            style: getRegularStyle(
              fontSize: FontSize.size11,
              fontFamily: FontConstant.cairo,
              color: Colors.white.withValues(alpha: 0.8),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: LinearProgressIndicator(
                value: progress,
                backgroundColor: Colors.white.withValues(alpha: 0.2),
                valueColor: AlwaysStoppedAnimation<Color>(
                  package.isAboutToExpire 
                      ? Colors.orange 
                      : Colors.white,
                ),
                minHeight: 5,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Text(
            '$days ${loc.package_days}',
            style: getBoldStyle(
              fontSize: FontSize.size12,
              fontFamily: FontConstant.cairo,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  int _calculateTotalDays() {
    try {
      final start = DateTime.parse(package.startAt);
      final end = DateTime.parse(package.validUntil);
      return end.difference(start).inDays;
    } catch (_) {
      return 30;
    }
  }
}
