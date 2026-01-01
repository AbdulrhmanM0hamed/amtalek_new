import 'package:amtalek_new/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/utils/constant/font_manger.dart';

class JobsEmptyState extends StatelessWidget {
  final VoidCallback onClearFilters;

  const JobsEmptyState({super.key, required this.onClearFilters});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.primary.withValues(alpha:0.1),
                  AppColors.primary.withValues(alpha:0.05),
                ],
              ),
              borderRadius: BorderRadius.circular(100),
            ),
            child: const Center(
              child: FaIcon(FontAwesomeIcons.magnifyingGlass, size: 80, color: AppColors.primary),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            l10n.noMatchingJobs,
            style: getBoldStyle(
              fontFamily: FontConstant.cairo,
              fontSize: FontSize.size18,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.tryDifferentSearch,
            style: getRegularStyle(
              fontFamily: FontConstant.cairo,
              fontSize: FontSize.size14,
              color: Colors.grey[600]!,
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: onClearFilters,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: Text(
              l10n.clearAllFilters,
              style: getMediumStyle(
                fontFamily: FontConstant.cairo,
                fontSize: FontSize.size14,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
