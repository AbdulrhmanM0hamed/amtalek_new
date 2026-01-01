import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../../../core/utils/widgets/custom_snackbar.dart';
import '../../../../generated/app_localizations.dart';
import 'master_plan_gallery.dart';

class ProjectActionButtonsNew extends StatelessWidget {
  final String? mapUrl;
  final List<String> masterPlanImages;

  const ProjectActionButtonsNew({
    super.key,
    this.mapUrl,
    required this.masterPlanImages,
  });

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          // Map Button
          Expanded(
            child: _ActionButton(
              icon: Icons.map_outlined,
              label: loc.view_map,
              color: AppColors.primary,
              onTap: () => _openMap(context),
            ),
          ),

          const SizedBox(width: 12),

          // Master Plan Button
          Expanded(
            child: _ActionButton(
              icon: Icons.architecture_outlined,
              label: loc.master_plan,
              color: const Color(0xFF2ECC71),
              onTap: () => _openMasterPlan(context),
            ),
          ),
        ],
      ),
    );
  }

  void _openMap(BuildContext context) async {
    final loc = AppLocalizations.of(context)!;
    
    if (mapUrl == null || mapUrl!.isEmpty) {
      CustomSnackbar.showWarning(
        context: context,
        message: loc.map_not_available,
      );
      return;
    }

    final uri = Uri.parse(mapUrl!);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      CustomSnackbar.showError(
        context: context,
        message: loc.cannot_open_map,
      );
    }
  }

  void _openMasterPlan(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    
    if (masterPlanImages.isEmpty) {
      CustomSnackbar.showWarning(
        context: context,
        message: loc.master_plan_not_available,
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => MasterPlanGallery(
          images: masterPlanImages,
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: color.withValues(alpha:0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: color.withValues(alpha:0.3),
            width: 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 20, color: color),
            const SizedBox(width: 8),
            Text(
              label,
              style: getMediumStyle(
                fontFamily: FontConstant.cairo,
                fontSize: FontSize.size14,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
