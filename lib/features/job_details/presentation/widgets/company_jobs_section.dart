import 'package:amtalek_new/core/utils/constant/font_manger.dart';
import 'package:amtalek_new/core/utils/navigation/custom_page_route.dart';
import 'package:amtalek_new/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../data/models/job_details_response.dart';
import '../pages/job_details_page.dart';
import 'job_section_title.dart';

class CompanyJobsSection extends StatelessWidget {
  final List<CompanyJobItem> jobs;
  final String companyName;
  final AppLocalizations l10n;

  const CompanyJobsSection({
    super.key,
    required this.jobs,
    required this.companyName,
    required this.l10n,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha:0.06),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          JobSectionTitle(
            title: '${l10n.moreJobsFrom} $companyName',
            icon: FontAwesomeIcons.briefcase,
          ),
          const SizedBox(height: 14),

          // Jobs List
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: jobs.length > 5 ? 5 : jobs.length,
            separatorBuilder: (_, __) => const Divider(height: 20),
            itemBuilder: (context, index) {
              return _buildJobItem(context, jobs[index]);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildJobItem(BuildContext context, CompanyJobItem job) {
    final langCode = Localizations.localeOf(context).languageCode;
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          PageRoutes.slideAuto(
            page: JobDetailsPage(jobId: job.id),
            context: context,
          ),
        );
      },
      borderRadius: BorderRadius.circular(10),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            // Job Icon
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha:0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Center(
                child: FaIcon(
                  FontAwesomeIcons.briefcase,
                  size: 18,
                  color: AppColors.primary,
                ),
              ),
            ),
            const SizedBox(width: 12),

            // Job Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    job.getLocalizedTitle(langCode),
                    style: const TextStyle(
                      fontFamily: FontConstant.cairo,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      if (job.jobType != null) ...[
                        _buildTag(job.jobType!.getLocalizedTitle(langCode)),
                        const SizedBox(width: 8),
                      ],
                      if (job.category != null) _buildTag(job.category!.getLocalizedTitle(langCode)),
                    ],
                  ),
                ],
              ),
            ),

            // Arrow
            Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey[400]),
          ],
        ),
      ),
    );
  }

  Widget _buildTag(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontFamily: FontConstant.cairo,
          fontSize: 10,
          color: Colors.grey[600],
        ),
      ),
    );
  }
}
