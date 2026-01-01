import 'package:amtalek_new/core/utils/common/custom_button.dart';
import 'package:amtalek_new/core/utils/constant/font_manger.dart';
import 'package:amtalek_new/features/job_details/data/models/job_details_response.dart';
import 'package:amtalek_new/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_html/flutter_html.dart' as html;
import '../../../../core/services/service_locator.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/animations/custom_progress_indcator.dart';
import '../../../../core/error_widgets/generic_error_widget.dart';
import '../../../../core/errors/api_error_type.dart';
import '../cubit/job_details_cubit.dart';
import '../cubit/job_details_state.dart';
import '../widgets/job_apply_dialog.dart';
import '../widgets/company_jobs_section.dart';
import '../widgets/job_company_location_section.dart';

class JobDetailsPage extends StatelessWidget {
  final int jobId;

  const JobDetailsPage({super.key, required this.jobId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<JobDetailsCubit>()..loadJobDetails(jobId),
      child: _JobDetailsContent(jobId: jobId),
    );
  }
}

class _JobDetailsContent extends StatefulWidget {
  final int jobId;

  const _JobDetailsContent({required this.jobId});

  @override
  State<_JobDetailsContent> createState() => _JobDetailsContentState();
}

class _JobDetailsContentState extends State<_JobDetailsContent>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late ScrollController _scrollController;
  bool _showTitle = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _scrollController = ScrollController()
      ..addListener(() {
        final shouldShowTitle = _scrollController.hasClients && 
                                _scrollController.offset > 100;
        if (shouldShowTitle != _showTitle) {
          setState(() => _showTitle = shouldShowTitle);
        }
      });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: BlocBuilder<JobDetailsCubit, JobDetailsState>(
        builder: (context, state) {
          if (state is JobDetailsLoading) {
            return const Center(child: CustomProgressIndicator());
          }

          if (state is JobDetailsError) {
            return GenericErrorWidget(
              errorType: ApiErrorType.other,
              onRetry: () =>
                  context.read<JobDetailsCubit>().retry(widget.jobId),
            );
          }

          if (state is JobDetailsLoaded) {
            return _buildContent(context, state, l10n);
          }

          return const SizedBox.shrink();
        },
      ),
      bottomNavigationBar: BlocBuilder<JobDetailsCubit, JobDetailsState>(
        builder: (context, state) {
          if (state is JobDetailsLoaded) {
            return _buildBottomBar(context, l10n);
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildContent(
    BuildContext context,
    JobDetailsLoaded state,
    AppLocalizations l10n,
  ) {
    final job = state.jobDetails;

    return NestedScrollView(
      controller: _scrollController,
      headerSliverBuilder: (context, innerBoxIsScrolled) {
        return [
          // Custom App Bar with title on scroll
          SliverAppBar(
            expandedHeight: 60,
            floating: false,
            pinned: true,
            backgroundColor: AppColors.primary,
            elevation: 0,
            centerTitle: true,
            title: AnimatedOpacity(
              opacity: _showTitle ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 200),
              child: Text(
                job.title,
                style: const TextStyle(
                  fontFamily: FontConstant.cairo,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            leading: IconButton(
              onPressed: () => Navigator.pop(context),
              icon: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.arrow_back_ios_new,
                  color: Colors.white,
                  size: 18,
                ),
              ),
            ),
            actions: [
              IconButton(
                onPressed: () {},
                icon: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.share, color: Colors.white, size: 20),
                ),
              ),
            ],
          ),

          // Header Info Section
          SliverToBoxAdapter(
            child: _buildHeaderSection(job, state.companyDetails, l10n),
          ),

          // Tab Bar
          SliverPersistentHeader(
            pinned: true,
            delegate: _TabBarDelegate(
              tabController: _tabController,
              l10n: l10n,
            ),
          ),
        ];
      },
      body: TabBarView(
        controller: _tabController,
        children: [
          // Job Details Tab
          _buildJobDetailsTab(job, l10n),
          // Company Info Tab
          _buildCompanyInfoTab(job, state, l10n),
        ],
      ),
    );
  }

  Widget _buildHeaderSection(
    JobDetailsData job,
    CompanyJobDetailsData? companyDetails,
    AppLocalizations l10n,
  ) {
    final companyData = job.companyData;
    final logo = companyData?.logo ?? companyDetails?.logo;
    final companyName = companyData?.companyName ?? companyDetails?.companyName ?? '';

    return Container(
      color: AppColors.primary,
      child: Column(
        children: [
          const SizedBox(height: 12),
          
          // Company Logo and Job Title
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                // Company Logo
                Container(
                  width: 90,
                  height: 90,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.white, width: 2.5),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.2),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(13.5),
                    child: logo != null
                        ? CachedNetworkImage(
                            imageUrl: logo,
                            fit: BoxFit.cover,
                            placeholder: (_, __) => _buildLogoPlaceholder(),
                            errorWidget: (_, __, ___) => _buildLogoPlaceholder(),
                          )
                        : _buildLogoPlaceholder(),
                  ),
                ),
                
                const SizedBox(height: 12),
                
                // Job Title
                Text(
                  job.title,
                  style: const TextStyle(
                    fontFamily: FontConstant.cairo,
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    height: 1.3,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                
                const SizedBox(height: 6),
                
                // Company Name
                if (companyName.isNotEmpty)
                  Text(
                    companyName,
                    style: TextStyle(
                      fontFamily: FontConstant.cairo,
                      fontSize: 14,
                      color: Colors.white.withValues(alpha: 0.9),
                    ),
                    textAlign: TextAlign.center,
                  ),
                
                const SizedBox(height: 12),
                
                // Location and Date Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Date
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.access_time, color: Colors.white70, size: 13),
                          const SizedBox(width: 5),
                          Text(
                            '${l10n.since} ${job.createdDate}',
                            style: const TextStyle(
                              fontFamily: FontConstant.cairo,
                              fontSize: 11,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    const SizedBox(width: 10),
                    
                    // Location
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.location_on,
                            color: Colors.white70,
                            size: 13,
                          ),
                          const SizedBox(width: 5),
                          Text(
                            job.location.split('|').first.trim(),
                            style: const TextStyle(
                              fontFamily: FontConstant.cairo,
                              fontSize: 11,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Salary Card
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.white24),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const FaIcon(
                    FontAwesomeIcons.coins,
                    color: Colors.white,
                    size: 18,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.salary,
                        style: TextStyle(
                          fontFamily: FontConstant.cairo,
                          fontSize: 11,
                          color: Colors.white.withValues(alpha: 0.8),
                        ),
                      ),
                      Text(
                        job.salaryDisplay(context),
                        style: const TextStyle(
                          fontFamily: FontConstant.cairo,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
                if (job.currency?.name != null && 
                    job.salaryDisplay(context).isNotEmpty)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      job.currency!.name,
                      style: const TextStyle(
                        fontFamily: FontConstant.cairo,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
              ],
            ),
          ),

          const SizedBox(height: 14),

          // Stats Row (Experience + Applicants)
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                // Applicants Count
                Expanded(
                  child: _buildStatCard(
                    icon: FontAwesomeIcons.users,
                    title: l10n.number_of_applicants,
                    value: '${job.countOfApplingCvs ?? 45}',
                  ),
                ),
                const SizedBox(width: 10),
                // Experience Required
                Expanded(
                  child: _buildStatCard(
                    icon: FontAwesomeIcons.chartLine,
                    title: l10n.experience,
                    value: job.experienceRange.isNotEmpty
                        ? '${job.experienceRange} ${l10n.years}'
                        : '${job.experienceFrom} - ${job.experienceTo} ${l10n.years}',
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Curved Bottom
          Container(
            height: 20,
            decoration: BoxDecoration(
              color: Colors.grey[50],
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha:0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          FaIcon(icon, size: 22, color: AppColors.primary),
          const SizedBox(height: 8),
          Text(
            title,
            style: TextStyle(
              fontFamily: FontConstant.cairo,
              fontSize: 11,
              color: Colors.grey[600],
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontFamily: FontConstant.cairo,
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildJobDetailsTab(JobDetailsData job, AppLocalizations l10n) {
    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Job Details Section
          _buildSectionCard(
            title: l10n.jobDetails,
            icon: FontAwesomeIcons.briefcase,
            child: Column(
              children: [
                if (job.jobType.isNotEmpty)
                  _buildDetailRow(
                    l10n.jobType,
                    job.jobType,
                    FontAwesomeIcons.clock,
                    Colors.blue,
                  ),
                if (job.category.isNotEmpty)
                  _buildDetailRow(
                    l10n.category,
                    job.category,
                    FontAwesomeIcons.tag,
                    Colors.orange,
                  ),
                if (job.workPalace.isNotEmpty)
                  _buildDetailRow(
                    l10n.workPlace,
                    job.workPalace,
                    FontAwesomeIcons.building,
                    Colors.green,
                  ),
                if (job.experienceRange.isNotEmpty)
                  _buildDetailRow(
                    l10n.experience,
                    '${job.experienceRange} ${l10n.years}',
                    FontAwesomeIcons.chartLine,
                    Colors.purple,
                  ),
                if (job.jobSector.isNotEmpty)
                  _buildDetailRow(
                    l10n.jobSector,
                    job.jobSector,
                    FontAwesomeIcons.industry,
                    Colors.teal,
                  ),
              ],
            ),
          ),

          // Job Description Section
          if (job.description.isNotEmpty)
            _buildSectionCard(
              title: l10n.jobDescription,
              icon: FontAwesomeIcons.fileLines,
              child: html.Html(
                data: job.description,
                style: {
                  "body": html.Style(
                    fontFamily: FontConstant.cairo,
                    fontSize: html.FontSize.medium,
                    color: AppColors.textPrimary,
                    margin: html.Margins.zero,
                    padding: html.HtmlPaddings.zero,
                  ),
                  "ul": html.Style(padding: html.HtmlPaddings.only(right: 16)),
                  "li": html.Style(margin: html.Margins.only(bottom: 6)),
                },
              ),
            ),

          // Responsibilities Section
          if (job.responsibility.isNotEmpty)
            _buildSectionCard(
              title: l10n.responsibilities,
              icon: FontAwesomeIcons.listCheck,
              child: html.Html(
                data: job.responsibility,
                style: {
                  "body": html.Style(
                    fontFamily: FontConstant.cairo,
                    fontSize: html.FontSize.medium,
                    color: AppColors.textPrimary,
                    margin: html.Margins.zero,
                    padding: html.HtmlPaddings.zero,
                  ),
                },
              ),
            ),

          // Qualifications/Skills Section
          if (job.qualifications.isNotEmpty)
            _buildSectionCard(
              title: l10n.skills,
              icon: FontAwesomeIcons.graduationCap,
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: job.qualifications.map((q) {
                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          AppColors.primary.withValues(alpha:0.1),
                          AppColors.primary.withValues(alpha:0.05),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: AppColors.primary.withValues(alpha:0.2),
                      ),
                    ),
                    child: Text(
                      q,
                      style: const TextStyle(
                        fontFamily: FontConstant.cairo,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: AppColors.primary,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildCompanyInfoTab(
    JobDetailsData job,
    JobDetailsLoaded state,
    AppLocalizations l10n,
  ) {
    // Show loading indicator while company data is being fetched
    if (state.isLoadingCompanyJobs) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(32.0),
          child: CustomProgressIndicator(),
        ),
      );
    }

    final companyData = job.companyData;
    final companyDetails = state.companyDetails;
    final name = companyData?.companyName ?? companyDetails?.companyName ?? '';
    final email =
        companyData?.companyEmail ?? companyDetails?.companyEmail ?? '';
    final phone =
        companyData?.companyPhone ?? companyDetails?.companyPhone ?? '';
    final logo = companyData?.logo ?? companyDetails?.logo;
    final bio = companyData?.bio ?? companyDetails?.bio;

    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        children: [
          // Company Header Card
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha:0.08),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              children: [
                // Logo and Name
                Row(
                  children: [
                    _buildCompanyLogo(logo),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            name,
                            style: const TextStyle(
                              fontFamily: FontConstant.cairo,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          if (email.isNotEmpty) ...[
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                FaIcon(
                                  FontAwesomeIcons.envelope,
                                  size: 12,
                                  color: Colors.grey[500],
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    email,
                                    style: TextStyle(
                                      fontFamily: FontConstant.cairo,
                                      fontSize: 12,
                                      color: Colors.grey[600],
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ],
                          if (phone.isNotEmpty) ...[
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                FaIcon(
                                  FontAwesomeIcons.phone,
                                  size: 12,
                                  color: Colors.grey[500],
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  phone,
                                  style: TextStyle(
                                    fontFamily: FontConstant.cairo,
                                    fontSize: 12,
                                    color: Colors.grey[600],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),

                // Bio
                if (bio != null && bio.isNotEmpty) ...[
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    child: Divider(height: 1),
                  ),
                  Text(
                    bio,
                    style: TextStyle(
                      fontFamily: FontConstant.cairo,
                      fontSize: 14,
                      height: 1.6,
                      color: Colors.grey[700],
                    ),
                  ),
                ],

                // Stats
                if (companyData?.counters != null) ...[
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    child: Divider(height: 1),
                  ),
                  Row(
                    children: [
                      _buildCompanyStatChip(
                        l10n.properties,
                        companyData!.counters!.allProperties.toString(),
                        FontAwesomeIcons.building,
                      ),
                      const SizedBox(width: 12),
                      _buildCompanyStatChip(
                        l10n.projects,
                        companyData.counters!.allProjects.toString(),
                        FontAwesomeIcons.city,
                      ),
                      const SizedBox(width: 12),
                      _buildCompanyStatChip(
                        l10n.jobs,
                        companyData.counters!.allJobs.toString(),
                        FontAwesomeIcons.briefcase,
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),

          // Company Location
          if (companyData?.map != null || companyDetails?.map != null)
            JobCompanyLocationSection(
              mapIframe: companyData?.map ?? companyDetails!.map!,
              l10n: l10n,
              companyName: name,
            ),

          // Company Jobs
          if (state.companyJobs.isNotEmpty)
            CompanyJobsSection(
              jobs: state.companyJobs,
              companyName: name,
              l10n: l10n,
            ),
        ],
      ),
    );
  }

  Widget _buildCompanyLogo(String? logo) {
    return Container(
      width: 70,
      height: 70,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.grey[200]!, width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha:0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: logo != null
            ? CachedNetworkImage(
                imageUrl: logo,
                fit: BoxFit.cover,
                placeholder: (_, __) => _buildLogoPlaceholder(),
                errorWidget: (_, __, ___) => _buildLogoPlaceholder(),
              )
            : _buildLogoPlaceholder(),
      ),
    );
  }

  Widget _buildLogoPlaceholder() {
    return Container(
      color: Colors.grey[100],
      child: const Icon(Icons.business, color: AppColors.primary, size: 32),
    );
  }

  Widget _buildCompanyStatChip(String label, String value, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.primary.withValues(alpha:0.1),
              AppColors.primary.withValues(alpha:0.05),
            ],
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            FaIcon(icon, size: 16, color: AppColors.primary),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                fontFamily: FontConstant.cairo,
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
            Text(
              label,
              style: TextStyle(
                fontFamily: FontConstant.cairo,
                fontSize: 10,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionCard({
    required String title,
    required IconData icon,
    required Widget child,
  }) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha:0.06),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha:0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: FaIcon(icon, size: 16, color: AppColors.primary),
              ),
              const SizedBox(width: 12),
              Text(
                title,
                style: const TextStyle(
                  fontFamily: FontConstant.cairo,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }

  Widget _buildDetailRow(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withValues(alpha:0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: FaIcon(icon, size: 14, color: color),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontFamily: FontConstant.cairo,
                    fontSize: 11,
                    color: Colors.grey[500],
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    fontFamily: FontConstant.cairo,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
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

  Widget _buildBottomBar(BuildContext context, AppLocalizations l10n) {
    return BlocBuilder<JobDetailsCubit, JobDetailsState>(
      builder: (context, state) {
        if (state is! JobDetailsLoaded) return const SizedBox.shrink();
        
        final job = state.jobDetails;
        
        return Container(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(24),
              topRight: Radius.circular(24),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha:0.1),
                blurRadius: 20,
                offset: const Offset(0, -8),
              ),
            ],
          ),
          child: SafeArea(
            child: SizedBox(
              height: 56,
              width: double.infinity,
              child: CustomButton(
                onPressed: state.hasApplied 
                    ? null 
                    : () => JobApplyDialog.show(context, job.id, job.title),
                text: state.hasApplied ? l10n.alreadyApplied : l10n.applyForJob,
                prefix: FaIcon(
                  state.hasApplied 
                      ? FontAwesomeIcons.circleCheck 
                      : FontAwesomeIcons.paperPlane,
                  size: 18,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _TabBarDelegate extends SliverPersistentHeaderDelegate {
  final TabController tabController;
  final AppLocalizations l10n;

  _TabBarDelegate({required this.tabController, required this.l10n});

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      color: Colors.grey[50],
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(14),
        ),
        child: TabBar(
          controller: tabController,
          indicator: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha:0.3),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          indicatorSize: TabBarIndicatorSize.tab,
          dividerColor: Colors.transparent,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.grey[600],
          labelStyle: const TextStyle(
            fontFamily: FontConstant.cairo,
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
          unselectedLabelStyle: const TextStyle(
            fontFamily: FontConstant.cairo,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
          padding: const EdgeInsets.all(4),
          tabs: [
            Tab(text: l10n.jobDetails),
            Tab(text: l10n.companyInfo),
          ],
        ),
      ),
    );
  }

  @override
  double get maxExtent => 70;

  @override
  double get minExtent => 70;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) =>
      false;
}
