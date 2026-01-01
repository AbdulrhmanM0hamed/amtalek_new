import 'package:amtalek_new/generated/app_localizations.dart';
import 'package:flutter/material.dart';

/// Response model for job details API
class JobDetailsResponse {
  final int status;
  final String message;
  final JobDetailsData data;

  JobDetailsResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory JobDetailsResponse.fromJson(Map<String, dynamic> json) {
    return JobDetailsResponse(
      status: json['status'] ?? 0,
      message: json['message'] ?? '',
      data: JobDetailsData.fromJson(json['data'] ?? {}),
    );
  }
}

/// Full job details data
class JobDetailsData {
  final int id;
  final String title;
  final String description;
  final String responsibility;
  final String requiredExperience;
  final int experienceFrom;
  final int experienceTo;
  final String workPalace;
  final String country;
  final String city;
  final String region;
  final String category;
  final String jobSector;
  final String jobType;
  final String salary;
  final List<String> qualifications;
  final JobCompanyDetails? companyData;
  final JobCurrencyDetails? currency;
  final String location;
  final String createdDate;
  final String createdTime;
  final int? countOfApplingCvs;

  JobDetailsData({
    required this.id,
    required this.title,
    required this.description,
    required this.responsibility,
    required this.requiredExperience,
    required this.experienceFrom,
    required this.experienceTo,
    required this.workPalace,
    required this.country,
    required this.city,
    required this.region,
    required this.category,
    required this.jobSector,
    required this.jobType,
    required this.salary,
    required this.qualifications,
    this.companyData,
    this.currency,
    required this.location,
    required this.createdDate,
    required this.createdTime,
    this.countOfApplingCvs,
  });

  factory JobDetailsData.fromJson(Map<String, dynamic> json) {
    return JobDetailsData(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      responsibility: json['responsibility'] ?? '',
      requiredExperience: json['required_experience'] ?? '',
      experienceFrom: json['experience_from'] ?? 0,
      experienceTo: json['experience_to'] ?? 0,
      workPalace: json['work_palace'] ?? '',
      country: json['country'] ?? '',
      city: json['city'] ?? '',
      region: json['region'] ?? '',
      category: json['category'] ?? '',
      jobSector: json['job_sector'] ?? '',
      jobType: json['job_type'] ?? '',
      salary: json['salary'] ?? '',
      qualifications: _parseQualifications(json['qualifications']),
      companyData: json['company_date'] != null
          ? JobCompanyDetails.fromJson(json['company_date'])
          : null,
      currency: json['currency'] != null
          ? JobCurrencyDetails.fromJson(json['currency'])
          : null,
      location: json['location'] ?? '',
      createdDate: json['created_date'] ?? '',
      createdTime: json['created_time'] ?? '',
      countOfApplingCvs: json['countOfApplingCvs'],
    );
  }

  static List<String> _parseQualifications(dynamic qualifications) {
    if (qualifications == null) return [];
    if (qualifications is List) {
      return qualifications.map((e) {
        // If it's a map (object), extract the title
        if (e is Map<String, dynamic>) {
          return e['title']?.toString() ?? '';
        }
        // If it's already a string, return it
        return e.toString();
      }).where((s) => s.isNotEmpty).toList();
    }
    return [];
  }

  String get experienceRange {
    if (experienceFrom == 0 && experienceTo == 0) return '';
    if (experienceFrom == experienceTo) return '$experienceFrom';
    return '$experienceFrom - $experienceTo';
  }

  String  salaryDisplay (BuildContext context) {
    if (salary.toLowerCase() == 'confedential' || 
        salary.toLowerCase() == 'confidential' || 
        salary.isEmpty) {
      return AppLocalizations.of(context)!.confedential; // Confidential in Arabic
    }
    return '$salary ${currency?.name ?? ''}';
  }
}

/// Company details in job
class JobCompanyDetails {
  final int? id;
  final String vendorType;
  final String companyName;
  final String companyEmail;
  final String companyPhone;
  final String? slug;
  final String? logo;
  final String? bio;
  final String? location;
  final String? map;
  final double rate;
  final String hasPackage;
  final bool isFav;
  final JobCompanyCounters? counters;

  JobCompanyDetails({
    this.id,
    required this.vendorType,
    required this.companyName,
    required this.companyEmail,
    required this.companyPhone,
    this.slug,
    this.logo,
    this.bio,
    this.location,
    this.map,
    this.rate = 0,
    this.hasPackage = 'no',
    this.isFav = false,
    this.counters,
  });

  factory JobCompanyDetails.fromJson(Map<String, dynamic> json) {
    return JobCompanyDetails(
      id: json['id'],
      vendorType: json['vendor_type'] ?? '',
      companyName: json['company_name'] ?? '',
      companyEmail: json['company_email'] ?? '',
      companyPhone: json['company_phone'] ?? '',
      slug: json['slug'],
      logo: json['logo'],
      bio: json['bio'],
      location: json['location'],
      map: json['map'],
      rate: (json['rate'] ?? 0).toDouble(),
      hasPackage: json['has_package'] ?? 'no',
      isFav: json['is_fav'] ?? false,
      counters: json['counters'] != null
          ? JobCompanyCounters.fromJson(json['counters'])
          : null,
    );
  }

  /// Check if this is an Amtalek job (admin vendor type OR null id)
  bool get isAmtalek => vendorType == 'admin' || id == null;
}

/// Company counters
class JobCompanyCounters {
  final int allProperties;
  final int forSaleProperties;
  final int forRentProperties;
  final int allProjects;
  final int allJobs;

  JobCompanyCounters({
    this.allProperties = 0,
    this.forSaleProperties = 0,
    this.forRentProperties = 0,
    this.allProjects = 0,
    this.allJobs = 0,
  });

  factory JobCompanyCounters.fromJson(Map<String, dynamic> json) {
    return JobCompanyCounters(
      allProperties: json['all_properties'] ?? 0,
      forSaleProperties: json['for_sale_properties'] ?? 0,
      forRentProperties: json['for_rent_properties'] ?? 0,
      allProjects: json['all_projects'] ?? 0,
      allJobs: json['all_jobs'] ?? 0,
    );
  }
}

/// Currency details
class JobCurrencyDetails {
  final int id;
  final String name;
  final String slug;

  JobCurrencyDetails({
    required this.id,
    required this.name,
    required this.slug,
  });

  factory JobCurrencyDetails.fromJson(Map<String, dynamic> json) {
    return JobCurrencyDetails(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      slug: json['slug'] ?? '',
    );
  }
}

/// Response for company job details
class CompanyJobDetailsResponse {
  final int status;
  final String message;
  final CompanyJobDetailsData? data;

  CompanyJobDetailsResponse({
    required this.status,
    required this.message,
    this.data,
  });

  factory CompanyJobDetailsResponse.fromJson(Map<String, dynamic> json) {
    CompanyJobDetailsData? parsedData;
    final dataJson = json['data'];

    if (dataJson != null &&
        dataJson is Map<String, dynamic> &&
        dataJson.isNotEmpty) {
      parsedData = CompanyJobDetailsData.fromJson(dataJson);
    }

    return CompanyJobDetailsResponse(
      status: json['status'] ?? 0,
      message: json['message'] ?? '',
      data: parsedData,
    );
  }
}

/// Company job details data
class CompanyJobDetailsData {
  final int? id;
  final String vendorType;
  final String companyName;
  final String companyEmail;
  final String companyPhone;
  final String? logo;
  final String? bio;
  final String hasPackage;
  final String? map;

  CompanyJobDetailsData({
    this.id,
    required this.vendorType,
    required this.companyName,
    required this.companyEmail,
    required this.companyPhone,
    this.logo,
    this.bio,
    this.hasPackage = 'no',
    this.map,
  });

  factory CompanyJobDetailsData.fromJson(Map<String, dynamic> json) {
    return CompanyJobDetailsData(
      id: json['id'],
      vendorType: json['vendor_type'] ?? '',
      companyName: json['company_name'] ?? '',
      companyEmail: json['company_email'] ?? '',
      companyPhone: json['company_phone'] ?? '',
      logo: json['logo'],
      bio: json['bio'],
      hasPackage: json['has_package'] ?? 'no',
      map: json['map'],
    );
  }

  /// Check if this is an Amtalek job (admin vendor type OR null id)
  bool get isAmtalek => vendorType == 'admin' || id == null;
}

/// Response for company job list
class CompanyJobListResponse {
  final int status;
  final String message;
  final CompanyJobListData data;

  CompanyJobListResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory CompanyJobListResponse.fromJson(Map<String, dynamic> json) {
    return CompanyJobListResponse(
      status: json['status'] ?? 0,
      message: json['message'] ?? '',
      data: CompanyJobListData.fromJson(json['data']),
    );
  }
}

/// Company job list data
class CompanyJobListData {
  final List<CompanyJobItem> jobs;
  final CompanyJobMeta? meta;

  CompanyJobListData({required this.jobs, this.meta});

  factory CompanyJobListData.fromJson(dynamic json) {
    // Handle case where data is null
    if (json == null) {
      return CompanyJobListData(jobs: [], meta: null);
    }

    // Handle case where data is a direct list
    if (json is List) {
      return CompanyJobListData(
        jobs: json
            .map((e) => CompanyJobItem.fromJson(e as Map<String, dynamic>))
            .toList(),
        meta: null,
      );
    }

    // Handle case where data is a map with nested data
    if (json is Map<String, dynamic>) {
      final dataList = json['data'];
      List<CompanyJobItem> jobs = [];

      if (dataList is List) {
        jobs = dataList
            .map((e) => CompanyJobItem.fromJson(e as Map<String, dynamic>))
            .toList();
      }

      return CompanyJobListData(
        jobs: jobs,
        meta: json['meta'] != null
            ? CompanyJobMeta.fromJson(json['meta'])
            : null,
      );
    }

    return CompanyJobListData(jobs: [], meta: null);
  }
}

/// Company job item
class CompanyJobItem {
  final int id;
  final String title;
  final String titleEn;
  final String titleAr;
  final String slug;
  final CompanyJobCategory? category;
  final CompanyJobType? jobType;
  final JobCompanyDetails? companyData;
  final String salary;
  final int appliedJob;
  final JobCurrencyDetails? currency;
  final String location;
  final String createdDate;
  final String createdTime;

  CompanyJobItem({
    required this.id,
    required this.title,
    required this.titleEn,
    required this.titleAr,
    required this.slug,
    this.category,
    this.jobType,
    this.companyData,
    required this.salary,
    this.appliedJob = 0,
    this.currency,
    required this.location,
    required this.createdDate,
    required this.createdTime,
  });

  factory CompanyJobItem.fromJson(Map<String, dynamic> json) {
    return CompanyJobItem(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      titleEn: json['title_en'] ?? '',
      titleAr: json['title_ar'] ?? '',
      slug: json['slug'] ?? '',
      category: json['category'] != null
          ? CompanyJobCategory.fromJson(json['category'])
          : null,
      jobType: json['job_type'] != null
          ? CompanyJobType.fromJson(json['job_type'])
          : null,
      companyData: json['company_date'] != null
          ? JobCompanyDetails.fromJson(json['company_date'])
          : null,
      salary: json['salary'] ?? '',
      appliedJob: json['applied_job'] ?? 0,
      currency: json['currency'] != null
          ? JobCurrencyDetails.fromJson(json['currency'])
          : null,
      location: json['location'] ?? '',
      createdDate: json['created_date'] ?? '',
      createdTime: json['created_time'] ?? '',
    );
  }

  String getLocalizedTitle(String languageCode) {
    if (languageCode == 'ar' && titleAr.isNotEmpty) return titleAr;
    if (languageCode == 'en' && titleEn.isNotEmpty) return titleEn;
    return title.isNotEmpty ? title : (titleEn.isNotEmpty ? titleEn : titleAr);
  }

  String getSalaryDisplay(String languageCode) {
    if (salary.toLowerCase() == 'confedential' || salary.isEmpty) {
      return languageCode == 'ar' ? 'راتب قابل للتفاوض' : 'Negotiable Salary';
    }
    return '$salary ${currency?.name ?? ''}';
  }
}

/// Company job category
class CompanyJobCategory {
  final int id;
  final String titleEn;
  final String titleAr;
  final String slug;

  CompanyJobCategory({
    required this.id,
    required this.titleEn,
    required this.titleAr,
    required this.slug,
  });

  factory CompanyJobCategory.fromJson(Map<String, dynamic> json) {
    return CompanyJobCategory(
      id: json['id'] ?? 0,
      titleEn: json['title_en'] ?? '',
      titleAr: json['title_ar'] ?? '',
      slug: json['slug'] ?? '',
    );
  }

  String getLocalizedTitle(String languageCode) {
    if (languageCode == 'ar' && titleAr.isNotEmpty) return titleAr;
    if (languageCode == 'en' && titleEn.isNotEmpty) return titleEn;
    return titleEn.isNotEmpty ? titleEn : titleAr;
  }
}

/// Company job type
class CompanyJobType {
  final int id;
  final String titleEn;
  final String titleAr;
  final int jobsCount;

  CompanyJobType({
    required this.id,
    required this.titleEn,
    required this.titleAr,
    this.jobsCount = 0,
  });

  factory CompanyJobType.fromJson(Map<String, dynamic> json) {
    return CompanyJobType(
      id: json['id'] ?? 0,
      titleEn: json['title_en'] ?? '',
      titleAr: json['title_ar'] ?? '',
      jobsCount: json['jobs_count'] ?? 0,
    );
  }

  String getLocalizedTitle(String languageCode) {
    if (languageCode == 'ar' && titleAr.isNotEmpty) return titleAr;
    if (languageCode == 'en' && titleEn.isNotEmpty) return titleEn;
    return titleEn.isNotEmpty ? titleEn : titleAr;
  }
}

/// Company job meta
class CompanyJobMeta {
  final int currentPage;
  final int lastPage;
  final int total;
  final int perPage;

  CompanyJobMeta({
    this.currentPage = 1,
    this.lastPage = 1,
    this.total = 0,
    this.perPage = 10,
  });

  factory CompanyJobMeta.fromJson(Map<String, dynamic> json) {
    return CompanyJobMeta(
      currentPage: json['current_page'] ?? 1,
      lastPage: json['last_page'] ?? 1,
      total: json['total'] ?? 0,
      perPage: json['per_page'] ?? 10,
    );
  }

  bool get hasMore => currentPage < lastPage;
}
