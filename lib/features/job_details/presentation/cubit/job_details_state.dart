import '../../../../core/errors/api_exception.dart';
import '../../data/models/job_details_response.dart';

abstract class JobDetailsState {}

class JobDetailsInitial extends JobDetailsState {}

class JobDetailsLoading extends JobDetailsState {}

class JobDetailsLoaded extends JobDetailsState {
  final JobDetailsData jobDetails;
  final CompanyJobDetailsData? companyDetails;
  final List<CompanyJobItem> companyJobs;
  final bool isLoadingCompanyJobs;
  final bool isApplying;
  final bool hasApplied;

  JobDetailsLoaded({
    required this.jobDetails,
    this.companyDetails,
    this.companyJobs = const [],
    this.isLoadingCompanyJobs = false,
    this.isApplying = false,
    this.hasApplied = false,
  });

  JobDetailsLoaded copyWith({
    JobDetailsData? jobDetails,
    CompanyJobDetailsData? companyDetails,
    List<CompanyJobItem>? companyJobs,
    bool? isLoadingCompanyJobs,
    bool? isApplying,
    bool? hasApplied,
  }) {
    return JobDetailsLoaded(
      jobDetails: jobDetails ?? this.jobDetails,
      companyDetails: companyDetails ?? this.companyDetails,
      companyJobs: companyJobs ?? this.companyJobs,
      isLoadingCompanyJobs: isLoadingCompanyJobs ?? this.isLoadingCompanyJobs,
      isApplying: isApplying ?? this.isApplying,
      hasApplied: hasApplied ?? this.hasApplied,
    );
  }
}

class JobDetailsError extends JobDetailsState {
  final ApiException exception;

  JobDetailsError(this.exception);
}
