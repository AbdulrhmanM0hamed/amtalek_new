import 'package:flutter/material.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../../../generated/app_localizations.dart';

class ProjectDetailsInfoSection extends StatelessWidget {
  final String status;
  final String? deliveryDate;
  final String totalUnits;
  final String? greenArea;
  final int propertiesCount;

  const ProjectDetailsInfoSection({
    super.key,
    required this.status,
    this.deliveryDate,
    required this.totalUnits,
    this.greenArea,
    required this.propertiesCount,
  });

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        children: [
          // First Row - Status & Delivery Date
          Row(
            children: [
              Expanded(
                child: _buildInfoCard(
                  icon: Icons.info_outline,
                  iconColor: AppColors.primary,
                  title: loc.project_status,
                  value: _getStatusLabel(status, loc),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildInfoCard(
                  icon: Icons.calendar_today_outlined,
                  iconColor: AppColors.primary,
                  title: loc.delivery_date,
                  value: deliveryDate ?? '-',
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 12),
          
          // Second Row - Total Units & Green Area
          Row(
            children: [
              Expanded(
                child: _buildInfoCard(
                  icon: Icons.apartment_rounded,
                  iconColor: AppColors.primary,
                  title: loc.total_units,
                  value: '$totalUnits ${loc.unit}',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildInfoCard(
                  icon: Icons.eco_outlined,
                  iconColor: AppColors.primary,
                  title: loc.green_area,
                  value: greenArea != null ? '$greenArea%' : '-',
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 12),
          
          // Third Row - Available Properties (full width or with another item)
          Row(
            children: [
              Expanded(
                child: _buildInfoCard(
                  icon: Icons.home_work_outlined,
                  iconColor: AppColors.primary,
                  title: loc.available_properties,
                  value: '$propertiesCount',
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(child: SizedBox()),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.grey[200]!,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha:0.03),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Icon on the right
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: iconColor.withValues(alpha:0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              size: 22,
              color: iconColor,
            ),
          ),
          
          const SizedBox(width: 12),
          
          // Text on the left
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: getRegularStyle(
                    fontFamily: FontConstant.cairo,
                    fontSize: FontSize.size12,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: getBoldStyle(
                    fontFamily: FontConstant.cairo,
                    fontSize: FontSize.size14,
                    color: iconColor,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _getStatusLabel(String status, AppLocalizations loc) {
    switch (status.toLowerCase()) {
      case 'completed':
        return loc.status_completed;
      case 'under_construction':
        return loc.status_under_construction;
      case 'upcoming':
        return loc.status_upcoming;
      default:
        return status;
    }
  }
}
