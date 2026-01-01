import 'package:amtalek_new/features/jobs/data/models/job_api_model.dart';

class JobsResponse {
  final JobsData data;

  JobsResponse({required this.data});

  factory JobsResponse.fromJson(Map<String, dynamic> json) {
    final dataMap = json['data'] as Map<String, dynamic>? ?? json;
    return JobsResponse(data: JobsData.fromJson(dataMap));
  }
}

class JobsData {
  final List<JobApiModel> jobs;
  final JobsPaginationMeta meta;

  JobsData({required this.jobs, required this.meta});

  factory JobsData.fromJson(Map<String, dynamic> json) {
    final jobsList = json['data'] as List<dynamic>? ?? [];
    return JobsData(
      jobs: jobsList.map((e) => JobApiModel.fromJson(e as Map<String, dynamic>)).toList(),
      meta: JobsPaginationMeta.fromJson(json['meta'] as Map<String, dynamic>? ?? {}),
    );
  }
}

class JobsPaginationMeta {
  final int currentPage;
  final int lastPage;
  final int total;
  final int perPage;

  JobsPaginationMeta({
    required this.currentPage,
    required this.lastPage,
    required this.total,
    required this.perPage,
  });

  bool get hasMore => currentPage < lastPage;

  factory JobsPaginationMeta.fromJson(Map<String, dynamic> json) {
    return JobsPaginationMeta(
      currentPage: json['current_page'] as int? ?? 1,
      lastPage: json['last_page'] as int? ?? 1,
      total: json['total'] as int? ?? 0,
      perPage: json['per_page'] as int? ?? 10,
    );
  }
}
