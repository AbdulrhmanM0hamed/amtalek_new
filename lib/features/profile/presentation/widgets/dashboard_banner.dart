import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../core/network/app_state_service.dart';
import '../../../../core/services/service_locator.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../../../generated/app_localizations.dart';

class DashboardBanner extends StatelessWidget {
  const DashboardBanner({super.key});

  static const String _dashboardUrl = 'https://amtalek-react-dashboard.vercel.app/auth/signin';

  Future<void> _launchDashboard() async {
    final uri = Uri.parse(_dashboardUrl);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final appStateService = getIt<AppStateService>();
    final userType = appStateService.getUserType();
    
    // Only show for developer or broker from local storage
    if (userType != 'developer' && userType != 'broker') {
      return const SizedBox.shrink();
    }

    final isDeveloper = userType == 'developer';
    final l10n = AppLocalizations.of(context)!;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Icon container
        Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [AppColors.primary, AppColors.primarySecondary],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.4),
                blurRadius: 30,
                offset: const Offset(0, 15),
              ),
            ],
          ),
          child: Icon(
            isDeveloper ? Icons.business_rounded : Icons.handshake_rounded,
            color: Colors.white,
            size: 56,
          ),
        ),
        
        const SizedBox(height: 32),
        
        // Title
        Text(
          isDeveloper
              ? l10n.dashboard_banner_title_developer
              : l10n.dashboard_banner_title_broker,
          style: getBoldStyle(
            fontSize: FontSize.size24,
            fontFamily: FontConstant.cairo,
            color: AppColors.primarySecondary,
          ),
          textAlign: TextAlign.center,
        ),
        
        const SizedBox(height: 8),
        
        // Badge
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            isDeveloper ? 'Developer Account' : 'Broker Account',
            style: getMediumStyle(
              fontSize: FontSize.size14,
              fontFamily: FontConstant.cairo,
              color: AppColors.primary,
            ),
          ),
        ),
        
        const SizedBox(height: 24),
        
        // Description
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            l10n.dashboard_banner_subtitle,
            style: getRegularStyle(
              fontSize: FontSize.size15,
              fontFamily: FontConstant.cairo,
              color: AppColors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        
        const SizedBox(height: 40),
        
        // Action button
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton(
              onPressed: _launchDashboard,
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.zero,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 8,
                shadowColor: AppColors.primary.withValues(alpha: 0.4),
              ),
              child: Ink(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppColors.primary, AppColors.primarySecondary],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Container(
                  alignment: Alignment.center,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.dashboard_rounded,
                        color: Colors.white,
                        size: 22,
                      ),
                      const SizedBox(width: 10),
                      Text(
                        l10n.dashboard_banner_button,
                        style: getBoldStyle(
                          fontSize: FontSize.size16,
                          fontFamily: FontConstant.cairo,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        
        const SizedBox(height: 24),
        
        // Info text
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.info_outline_rounded,
              size: 16,
              color: AppColors.textSecondary,
            ),
            const SizedBox(width: 6),
            Text(
              isDeveloper 
                  ? 'Manage your projects & properties'
                  : 'Manage your listings & clients',
              style: getRegularStyle(
                fontSize: FontSize.size12,
                fontFamily: FontConstant.cairo,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
