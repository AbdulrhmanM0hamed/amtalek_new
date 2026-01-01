import 'package:amtalek_new/core/cubit/language_cubit.dart';
import 'package:amtalek_new/core/utils/constant/font_manger.dart';
import 'package:amtalek_new/core/utils/constant/styles_manger.dart';
import 'package:amtalek_new/core/utils/theme/app_colors.dart';
import 'package:amtalek_new/features/profile/data/models/current_package_model.dart';
import 'package:amtalek_new/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Compact package card for drawer
class DrawerPackageCard extends StatelessWidget {
  final CurrentPackageModel package;
  final VoidCallback? onTap;

  const DrawerPackageCard({
    super.key,
    required this.package,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final isArabic = context.watch<LanguageCubit>().state.locale.languageCode == 'ar';
    final packageName = isArabic 
        ? package.packageInfo.nameAr 
        : package.packageInfo.nameEn;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(left: 16, right: 16, top: 0, bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 10 , vertical: 6),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: package.packageInfo.isFeatured
                ? [AppColors.primarySecondary, AppColors.primarySecondary.withValues(alpha: 0.85)]
                : [AppColors.primary, AppColors.primary.withValues(alpha: 0.85)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: (package.packageInfo.isFeatured
                      ? AppColors.primarySecondary
                      : AppColors.primary)
                  .withValues(alpha: 0.3),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // "My Package" label at top
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.inventory_2_outlined,
                    color: Colors.white,
                    size: 12,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    isArabic ? 'باقتي' : 'My Package',
                    style: getBoldStyle(
                      fontSize: FontSize.size12,
                      fontFamily: FontConstant.cairo,
                      color: Colors.white,

                    ),
                  ),
                ],
              ),
            ),
            // Top row: Package name + Status
            Row(
              children: [
                // Featured badge
                if (package.packageInfo.isFeatured)
                  Container(
                    margin: const EdgeInsets.only(left: 6, right: 6),
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.amber,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Icon(
                      Icons.star_rounded,
                      size: 12,
                      color: Colors.black87,
                    ),
                  ),
                // Package name
                Expanded(
                  child: Text(
                    packageName.isNotEmpty ? packageName : package.packageInfo.name,
                    style: getBoldStyle(
                      fontSize: FontSize.size14,
                      fontFamily: FontConstant.cairo,
                      color: Colors.white,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                // Status badge
                _buildStatusBadge(context),
              ],
            ),
            const SizedBox(height: 4),
            // Middle row: Price + Valid until
            Row(
              children: [
                // Price
                Expanded(
                  child: Row(
                    children: [
                      Icon(
                        Icons.payments_outlined,
                        color: Colors.white.withValues(alpha: 0.8),
                        size: 14,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${package.actualPayment} ${loc.currency_egp}',
                        style: getSemiBoldStyle(
                          fontSize: FontSize.size12,
                          fontFamily: FontConstant.cairo,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 1,
                  height: 16,
                  color: Colors.white.withValues(alpha: 0.3),
                ),
                // Valid until
                Expanded(
                  child: Column(
                    children: [
                      Text(
                        loc.package_valid_until,
                        style: getSemiBoldStyle(
                          fontSize: FontSize.size11,
                          fontFamily: FontConstant.cairo,
                          color: Colors.white.withValues(alpha: 0.8),
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.calendar_today_outlined,
                            color: Colors.white.withValues(alpha: 0.8),
                            size: 14,
                          ),
                          const SizedBox(width: 4),
                          Flexible(
                            child: Text(
                              package.validUntil,
                              style: getSemiBoldStyle(
                                fontSize: FontSize.size11,
                                fontFamily: FontConstant.cairo,
                                color: Colors.white,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            // Bottom row: Remaining days progress
            _buildRemainingDaysRow(context),
          ],
        ),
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
      bgColor = const Color(0xFF4DBE50);
      text = loc.package_status_active;
      icon = Icons.check_circle_outline;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        color: bgColor.withValues(alpha: 0.25),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: bgColor.withValues(alpha: 0.5), width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 10),
          const SizedBox(width: 3),
          Text(
            text,
            style: getSemiBoldStyle(
              fontSize: FontSize.size8,
              fontFamily: FontConstant.cairo,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRemainingDaysRow(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final days = package.remainingDays;
    final totalDays = _calculateTotalDays();
    final progress = totalDays > 0 
        ? (days / totalDays).clamp(0.0, 1.0) 
        : 0.0;

    return Row(
      children: [
        Text(
          loc.package_remaining_days,
          style: getRegularStyle(
            fontSize: FontSize.size10,
            fontFamily: FontConstant.cairo,
            color: Colors.white.withValues(alpha: 0.8),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: progress,
              backgroundColor: Colors.white.withValues(alpha: 0.2),
              valueColor: AlwaysStoppedAnimation<Color>(
                package.isAboutToExpire ? Colors.orange : Colors.white,
              ),
              minHeight: 4,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          '$days ${loc.package_days}',
          style: getBoldStyle(
            fontSize: FontSize.size10,
            fontFamily: FontConstant.cairo,
            color: Colors.white,
          ),
        ),
      ],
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
