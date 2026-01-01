import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../../agents/data/models/agents.dart';
import '../../../../generated/app_localizations.dart';

class AgentAboutSection extends StatelessWidget {
  final Agent agent;
  final bool isUser;
  final bool isDeveloper;

  const AgentAboutSection({
    super.key,
    required this.agent,
    this.isUser = false,
    this.isDeveloper = false,
  });

  String _getTitle(AppLocalizations l10n) {
    if (isUser) return l10n.about_owner;
    if (isDeveloper) return l10n.about_developer;
    return l10n.about_agent;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.primary, AppColors.primarySecondary],
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const FaIcon(
                  FontAwesomeIcons.circleInfo,
                  color: Colors.white,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                _getTitle(l10n),
                style: getBoldStyle(
                  fontFamily: FontConstant.cairo,
                  fontSize: FontSize.size18,
                  color: AppColors.charcoalGray,
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          Text(
            agent.bio ?? l10n.no_agent_info_available,
            style: getRegularStyle(
              fontFamily: FontConstant.cairo,
              fontSize: FontSize.size14,
              color: AppColors.charcoalGray,
            ),
          ),
        ],
      ),
    );
  }
}
