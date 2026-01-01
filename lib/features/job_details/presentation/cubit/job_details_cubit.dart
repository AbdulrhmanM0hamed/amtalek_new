import 'dart:io';
import 'dart:developer' as developer;
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repo/job_details_repository.dart';
import '../../data/models/job_details_response.dart';
import 'job_details_state.dart';

class JobDetailsCubit extends Cubit<JobDetailsState> {
  final JobDetailsRepository _repository;

  JobDetailsCubit(this._repository) : super(JobDetailsInitial());

  /// Load job details and company info
  Future<void> loadJobDetails(int jobId) async {
    emit(JobDetailsLoading());

    final result = await _repository.getJobDetails(jobId);

    result.when(
      success: (response) {
        developer.log('[JobDetailsCubit] Job loaded: ${response.data.title}');
        developer.log('[JobDetailsCubit] Company data: vendorType=${response.data.companyData?.vendorType}, id=${response.data.companyData?.id}');
        
        emit(JobDetailsLoaded(
          jobDetails: response.data,
          isLoadingCompanyJobs: true,
        ));
        
        // Load company details and jobs
        _loadCompanyData(response.data.companyData);
      },
      failure: (exception) => emit(JobDetailsError(exception)),
    );
  }

  /// Load company details and job list
  Future<void> _loadCompanyData(JobCompanyDetails? companyData) async {
    if (companyData == null) {
      developer.log('[JobDetailsCubit] No company data, skipping company load');
      return;
    }

    final currentState = state;
    if (currentState is! JobDetailsLoaded) return;

    final companyType = companyData.isAmtalek ? 'amtalek' : 'vendor';
    final companyId = companyData.isAmtalek ? null : companyData.id;

    developer.log('[JobDetailsCubit] Loading company data: type=$companyType, id=$companyId, isAmtalek=${companyData.isAmtalek}');

    // Load company details and jobs in parallel
    final results = await Future.wait([
      _repository.getCompanyJobDetails(
        companyType: companyType,
        companyId: companyId,
      ),
      _repository.getCompanyJobList(
        companyType: companyType,
        companyId: companyId,
      ),
    ]);

    CompanyJobDetailsData? companyDetails;
    List<CompanyJobItem> companyJobs = [];

    results[0].when(
      success: (data) {
        companyDetails = (data as CompanyJobDetailsResponse).data;
        developer.log('[JobDetailsCubit] Company details loaded: ${companyDetails?.companyName}');
      },
      failure: (error) {
        developer.log('[JobDetailsCubit] Company details error: $error');
      },
    );

    results[1].when(
      success: (data) {
        companyJobs = (data as CompanyJobListResponse).data.jobs;
        developer.log('[JobDetailsCubit] Company jobs loaded: ${companyJobs.length} jobs');
      },
      failure: (error) {
        developer.log('[JobDetailsCubit] Company jobs error: $error');
      },
    );

    emit(currentState.copyWith(
      companyDetails: companyDetails,
      companyJobs: companyJobs,
      isLoadingCompanyJobs: false,
    ));
  }

  /// Apply for job
  Future<bool> applyForJob({
    required int jobId,
    required String name,
    required String phone,
    required String email,
    required int yearsOfExperience,
    required File cvFile,
  }) async {
    final currentState = state;
    if (currentState is! JobDetailsLoaded) return false;

    emit(currentState.copyWith(isApplying: true));

    final result = await _repository.applyForJob(
      jobId: jobId,
      name: name,
      phone: phone,
      email: email,
      yearsOfExperience: yearsOfExperience,
      cvFile: cvFile,
    );

    bool success = false;
    result.when(
      success: (response) {
        developer.log('[JobDetailsCubit] Job application success: ${response.message}');
        success = response.success;
        emit(currentState.copyWith(isApplying: false, hasApplied: success));
      },
      failure: (error) {
        developer.log('[JobDetailsCubit] Job application error: $error');
        emit(currentState.copyWith(isApplying: false));
      },
    );

    return success;
  }

  void retry(int jobId) => loadJobDetails(jobId);
}
