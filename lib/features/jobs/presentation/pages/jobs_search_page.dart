import 'package:amtalek_new/core/utils/navigation/custom_page_route.dart';
import 'package:amtalek_new/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../../../core/services/service_locator.dart';
import '../cubit/jobs_cubit.dart';
import '../cubit/jobs_state.dart';
import '../widgets/job_card.dart';
import '../widgets/jobs_shimmer.dart';
import '../widgets/jobs_empty_state.dart';
import '../widgets/jobs_filter_bottom_sheet.dart';
import '../../../job_details/presentation/pages/job_details_page.dart';

class JobsSearchPage extends StatefulWidget {
  const JobsSearchPage({super.key});

  @override
  State<JobsSearchPage> createState() => _JobsSearchPageState();
}

class _JobsSearchPageState extends State<JobsSearchPage> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  late JobsCubit _jobsCubit;

  @override
  void initState() {
    super.initState();
    _jobsCubit = getIt<JobsCubit>();
    _jobsCubit.loadFilterOptions();
    _jobsCubit.fetchJobs(refresh: true);
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      _jobsCubit.fetchMoreJobs();
    }
  }

  void _onSearch(String value) {
    _jobsCubit.setKeyword(value.isEmpty ? null : value);
  }

  void _showFiltersBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => JobsFilterBottomSheet(
        cubit: _jobsCubit,
        onApply: () => Navigator.pop(context),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _jobsCubit,
      child: Scaffold(
        backgroundColor: Colors.grey[50],
        appBar: _buildAppBar(),
        body: Column(
          children: [
            _buildSearchSection(),
            _buildQuickFilters(),
            _buildResultsHeader(),
            Expanded(child: _buildJobsList()),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    final l10n = AppLocalizations.of(context)!;
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      title: Text(
        l10n.searchJobs,
        style: getBoldStyle(
          fontFamily: FontConstant.cairo,
          fontSize: FontSize.size20,
          color: AppColors.textPrimary,
        ),
      ),
      centerTitle: true,
    );
  }

  Widget _buildSearchSection() {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey[200]!, width: 1),
              ),
              child: TextField(
                controller: _searchController,
                textAlign: TextAlign.right,
                style: getRegularStyle(
                  fontFamily: FontConstant.cairo,
                  fontSize: FontSize.size14,
                  color: AppColors.textPrimary,
                ),
                decoration: InputDecoration(
                  hintText: l10n.searchJobsHint,
                  hintStyle: getRegularStyle(
                    fontFamily: FontConstant.cairo,
                    fontSize: FontSize.size14,
                    color: Colors.grey[500]!,
                  ),
                  prefixIcon: const Padding(
                    padding: EdgeInsets.all(12),
                    child: FaIcon(
                      FontAwesomeIcons.magnifyingGlass,
                      size: 18,
                      color: Colors.grey,
                    ),
                  ),
                  suffixIcon: _searchController.text.isNotEmpty
                      ? IconButton(
                          onPressed: () {
                            _searchController.clear();
                            _onSearch('');
                          },
                          icon: const Icon(Icons.clear, color: Colors.grey),
                        )
                      : null,
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                ),
                onChanged: _onSearch,
              ),
            ),
          ),
          const SizedBox(width: 12),
          _buildFilterButton(),
        ],
      ),
    );
  }

  Widget _buildFilterButton() {
    return BlocBuilder<JobsCubit, JobsState>(
      builder: (context, state) {
        final hasFilters = _jobsCubit.hasActiveFilters;
        return GestureDetector(
          onTap: _showFiltersBottomSheet,
          child: Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              gradient: hasFilters
                  ? LinearGradient(
                      colors: [
                        AppColors.primary,
                        AppColors.primary.withValues(alpha: 0.8),
                      ],
                    )
                  : null,
              color: hasFilters ? null : Colors.grey[100],
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: hasFilters ? AppColors.primary : Colors.grey[300]!,
                width: 1,
              ),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                FaIcon(
                  FontAwesomeIcons.sliders,
                  size: 18,
                  color: hasFilters ? Colors.white : AppColors.primary,
                ),
                if (hasFilters)
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      width: 10,
                      height: 10,
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildQuickFilters() {
    final langCode = Localizations.localeOf(context).languageCode;
    return BlocBuilder<JobsCubit, JobsState>(
      builder: (context, state) {
        final jobTypes = _jobsCubit.jobTypes;
        if (jobTypes.isEmpty) return const SizedBox.shrink();

        return Container(
          color: Colors.white,
          padding: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: jobTypes.map((type) {
                final isSelected = _jobsCubit.typeId == type.id;
                return Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: GestureDetector(
                    onTap: () =>
                        _jobsCubit.setJobType(isSelected ? null : type.id),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        gradient: isSelected
                            ? LinearGradient(
                                colors: [
                                  AppColors.primary,
                                  AppColors.primary.withValues(alpha: 0.8),
                                ],
                              )
                            : null,
                        color: isSelected ? null : Colors.grey[100],
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isSelected
                              ? AppColors.primary
                              : Colors.grey[300]!,
                          width: 1,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          FaIcon(
                            FontAwesomeIcons.briefcase,
                            size: 12,
                            color: isSelected
                                ? Colors.white
                                : AppColors.primary,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            type.getLocalizedTitle(langCode),
                            style: getMediumStyle(
                              fontFamily: FontConstant.cairo,
                              fontSize: FontSize.size12,
                              color: isSelected
                                  ? Colors.white
                                  : AppColors.primary,
                            ),
                          ),
                          if (type.jobsCount > 0) ...[
                            const SizedBox(width: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? Colors.white.withValues(alpha: 0.2)
                                    : AppColors.primary.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                '${type.jobsCount}',
                                style: getMediumStyle(
                                  fontFamily: FontConstant.cairo,
                                  fontSize: FontSize.size10,
                                  color: isSelected
                                      ? Colors.white
                                      : AppColors.primary,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        );
      },
    );
  }

  Widget _buildResultsHeader() {
    final l10n = AppLocalizations.of(context)!;
    return BlocBuilder<JobsCubit, JobsState>(
      builder: (context, state) {
        int count = 0;
        if (state is JobsLoaded) count = state.meta.total;
        if (state is JobsLoadingMore) count = state.currentJobs.length;

        return Container(
          color: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  l10n.jobsFoundCount(count),
                  style: getMediumStyle(
                    fontFamily: FontConstant.cairo,
                    fontSize: FontSize.size14,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              if (_jobsCubit.hasActiveFilters)
                GestureDetector(
                  onTap: () {
                    _searchController.clear();
                    _jobsCubit.clearFilters();
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.red[50],
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.red[200]!, width: 1),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const FaIcon(
                          FontAwesomeIcons.xmark,
                          size: 12,
                          color: Colors.red,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          l10n.clearAll,
                          style: getMediumStyle(
                            fontFamily: FontConstant.cairo,
                            fontSize: FontSize.size12,
                            color: Colors.red,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildJobsList() {
    final l10n = AppLocalizations.of(context)!;
    return BlocBuilder<JobsCubit, JobsState>(
      builder: (context, state) {
        if (state is JobsLoading) {
          return const JobsShimmer();
        }

        if (state is JobsError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const FaIcon(
                  FontAwesomeIcons.circleExclamation,
                  size: 60,
                  color: Colors.grey,
                ),
                const SizedBox(height: 16),
                Text(
                  l10n.errorLoadingJobs,
                  style: getMediumStyle(
                    fontFamily: FontConstant.cairo,
                    fontSize: FontSize.size16,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => _jobsCubit.retry(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                  ),
                  child: Text(
                    l10n.retry,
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

        if (state is JobsLoaded && state.jobs.isEmpty) {
          return JobsEmptyState(
            onClearFilters: () {
              _searchController.clear();
              _jobsCubit.clearFilters();
            },
          );
        }

        final jobs = state is JobsLoaded
            ? state.jobs
            : (state is JobsLoadingMore ? state.currentJobs : []);
        final isLoadingMore = state is JobsLoadingMore;

        return ListView.builder(
          controller: _scrollController,
          padding: const EdgeInsets.all(16),
          itemCount: jobs.length + (isLoadingMore ? 1 : 0),
          itemBuilder: (context, index) {
            if (index == jobs.length) {
              return const JobsLoadingMoreShimmer();
            }
            return JobCard(
              job: jobs[index],
              onTap: () {
                Navigator.push(
                  context,

                  PageRoutes.slideAuto(
                    page: JobDetailsPage(jobId: jobs[index].id),
                    context: context,
                  ),
                );
              },
            );
          },
        );
      },
    );
  }
}
