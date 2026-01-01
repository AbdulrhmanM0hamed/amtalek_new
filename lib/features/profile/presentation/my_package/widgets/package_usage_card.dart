import 'package:amtalek_new/core/cubit/language_cubit.dart';
import 'package:amtalek_new/core/utils/constant/font_manger.dart';
import 'package:amtalek_new/core/utils/constant/styles_manger.dart';
import 'package:amtalek_new/core/utils/theme/app_colors.dart';
import 'package:amtalek_new/features/profile/data/models/current_package_model.dart';
import 'package:amtalek_new/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PackageUsageCard extends StatelessWidget {
  final List<PackageUsageDetail> usageDetails;

  const PackageUsageCard({super.key, required this.usageDetails});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    if (usageDetails.isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha:0.05),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha:0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.analytics_outlined,
                  color: AppColors.primary,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      loc.package_usage_title,
                      style: getBoldStyle(
                        fontSize: FontSize.size16,
                        fontFamily: FontConstant.cairo,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    Text(
                      loc.package_usage_subtitle,
                      style: getRegularStyle(
                        fontSize: FontSize.size12,
                        fontFamily: FontConstant.cairo,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          // Usage items
          ...usageDetails.map((detail) => _buildUsageItem(context, detail)),
        ],
      ),
    );
  }

  Widget _buildUsageItem(BuildContext context, PackageUsageDetail detail) {
    final langCode = context.watch<LanguageCubit>().state.locale.languageCode;
    final loc = AppLocalizations.of(context)!;
    final title = detail.getLocalizedTitle(langCode);
    
    // Determine color based on usage
    Color progressColor;
    Color bgColor;
    IconData statusIcon;
    
    if (detail.isExhausted) {
      progressColor = Colors.red;
      bgColor = Colors.red.withValues(alpha:0.1);
      statusIcon = Icons.error_outline;
    } else if (detail.isRunningLow) {
      progressColor = Colors.orange;
      bgColor = Colors.orange.withValues(alpha:0.1);
      statusIcon = Icons.warning_amber_outlined;
    } else {
      progressColor = AppColors.primary;
      bgColor = AppColors.primary.withValues(alpha:0.1);
      statusIcon = Icons.check_circle_outline;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: progressColor.withValues(alpha:0.2),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          // Title row
          Row(
            children: [
              Icon(
                _getIconForUsage(detail.titleEn),
                color: progressColor,
                size: 20,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: getSemiBoldStyle(
                    fontSize: FontSize.size14,
                    fontFamily: FontConstant.cairo,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              // Status icon
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: progressColor.withValues(alpha:0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  statusIcon,
                  color: progressColor,
                  size: 14,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Progress bar
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: 1.0 - detail.usagePercentage,
              backgroundColor: Colors.grey.withValues(alpha: 0.1),
              valueColor: AlwaysStoppedAnimation<Color>(progressColor),
              minHeight: 10,
            ),
          ),
          const SizedBox(height: 10),
          // Stats row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildStatChip(
                loc.package_used,
                '${detail.usage}',
                progressColor,
              ),
              _buildStatChip(
                loc.package_remaining,
                '${detail.remaining}',
                Colors.green,
              ),
              _buildStatChip(
                loc.package_total,
                '${detail.quantityInt}',
                AppColors.textSecondary,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatChip(String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha:0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            value,
            style: getBoldStyle(
              fontSize: FontSize.size14,
              fontFamily: FontConstant.cairo,
              color: color,
            ),
          ),
          Text(
            label,
            style: getRegularStyle(
              fontSize: FontSize.size10,
              fontFamily: FontConstant.cairo,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  IconData _getIconForUsage(String titleEn) {
    final lower = titleEn.toLowerCase();
    if (lower.contains('featured')) return Icons.star_outline;
    if (lower.contains('listing') || lower.contains('normal')) return Icons.home_outlined;
    if (lower.contains('message')) return Icons.message_outlined;
    if (lower.contains('agent') || lower.contains('crm')) return Icons.people_outline;
    if (lower.contains('cv') || lower.contains('download')) return Icons.download_outlined;
    if (lower.contains('project')) return Icons.apartment_outlined;
    if (lower.contains('job')) return Icons.work_outline;
    if (lower.contains('lead')) return Icons.person_add_outlined;
    if (lower.contains('supervisor')) return Icons.admin_panel_settings_outlined;
    return Icons.inventory_2_outlined;
  }
}
