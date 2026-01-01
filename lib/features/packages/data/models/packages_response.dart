import 'package_model.dart';
import 'dart:developer' as developer;

/// Response model for packages API
class PackagesResponse {
  final int status;
  final String message;
  final PackagesData data;

  const PackagesResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory PackagesResponse.fromJson(Map<String, dynamic> json) {
    developer.log('[PackagesResponse] Full JSON keys: ${json.keys}', name: 'PackagesResponse');
    developer.log('[PackagesResponse] Status: ${json['status']}', name: 'PackagesResponse');
    developer.log('[PackagesResponse] Data type: ${json['data'].runtimeType}', name: 'PackagesResponse');
    
    return PackagesResponse(
      status: json['status'] as int? ?? 0,
      message: json['message'] as String? ?? '',
      data: PackagesData.fromJson(json['data']),
    );
  }
}

/// Data container for packages
class PackagesData {
  final PackageCategory companies;
  final PackageCategory individuals;

  const PackagesData({
    required this.companies,
    required this.individuals,
  });

  factory PackagesData.fromJson(dynamic json) {
    developer.log('[PackagesData] Parsing PackagesData...', name: 'PackagesData');
    developer.log('[PackagesData] JSON type: ${json.runtimeType}', name: 'PackagesData');
    
    List<PackageModel> allPackages = [];
    
    // Handle when data is a direct List (new API format)
    if (json is List) {
      developer.log('[PackagesData] Data is a List with ${json.length} items', name: 'PackagesData');
      allPackages = json
          .map((e) => PackageModel.fromJson(e as Map<String, dynamic>))
          .toList();
      developer.log('[PackagesData] Parsed ${allPackages.length} packages', name: 'PackagesData');
      
      // Separate by type
      final companyPackages = allPackages.where((p) => p.type == 'broker').toList();
      final individualPackages = allPackages.where((p) => p.type == 'user').toList();
      
      developer.log('[PackagesData] Company packages: ${companyPackages.length}', name: 'PackagesData');
      developer.log('[PackagesData] Individual packages: ${individualPackages.length}', name: 'PackagesData');
      
      return PackagesData(
        companies: PackageCategory(
          packages: companyPackages,
          meta: PackageMeta(currentPage: 1, lastPage: 1, total: companyPackages.length, perPage: 10),
        ),
        individuals: PackageCategory(
          packages: individualPackages,
          meta: PackageMeta(currentPage: 1, lastPage: 1, total: individualPackages.length, perPage: 10),
        ),
      );
    }
    
    // Handle when data is a Map (old API format with companies/individuals)
    if (json is Map<String, dynamic>) {
      developer.log('[PackagesData] Data is a Map with keys: ${json.keys}', name: 'PackagesData');
      
      // Handle companies - can be either Map or List
      Map<String, dynamic> companiesMap;
      if (json['companies'] is List) {
        final companiesList = json['companies'] as List;
        companiesMap = {
          'data': json['companies'],
          'meta': {'current_page': 1, 'last_page': 1, 'total': companiesList.length, 'per_page': 10}
        };
      } else if (json['companies'] is Map<String, dynamic>) {
        companiesMap = json['companies'] as Map<String, dynamic>;
      } else {
        companiesMap = {};
      }
      
      // Handle individuals - can be either Map or List
      Map<String, dynamic> individualsMap;
      if (json['individuals'] is List) {
        individualsMap = {
          'data': json['individuals'],
          'meta': {'current_page': 1, 'last_page': 1, 'total': (json['individuals'] as List).length, 'per_page': 10}
        };
      } else if (json['individuals'] is Map<String, dynamic>) {
        individualsMap = json['individuals'] as Map<String, dynamic>;
      } else {
        individualsMap = {};
      }
      
      return PackagesData(
        companies: PackageCategory.fromJson(companiesMap),
        individuals: PackageCategory.fromJson(individualsMap),
      );
    }
    
    // Fallback - return empty data
    developer.log('[PackagesData] Unknown data format, returning empty', name: 'PackagesData');
    return const PackagesData(
      companies: PackageCategory(packages: [], meta: PackageMeta(currentPage: 1, lastPage: 1, total: 0, perPage: 10)),
      individuals: PackageCategory(packages: [], meta: PackageMeta(currentPage: 1, lastPage: 1, total: 0, perPage: 10)),
    );
  }
}

/// Category of packages (companies or individuals)
class PackageCategory {
  final List<PackageModel> packages;
  final PackageMeta meta;

  const PackageCategory({
    required this.packages,
    required this.meta,
  });

  factory PackageCategory.fromJson(Map<String, dynamic> json) {
    developer.log('[PackageCategory] Parsing JSON: ${json.keys}', name: 'PackageCategory');
    developer.log('[PackageCategory] Data field type: ${json['data'].runtimeType}', name: 'PackageCategory');
    
    List<PackageModel> parsedPackages = [];
    try {
      if (json['data'] is List) {
        final dataList = json['data'] as List<dynamic>;
        developer.log('[PackageCategory] Found ${dataList.length} items in data list', name: 'PackageCategory');
        parsedPackages = dataList
            .map((e) => PackageModel.fromJson(e as Map<String, dynamic>))
            .toList();
        developer.log('[PackageCategory] Successfully parsed ${parsedPackages.length} packages', name: 'PackageCategory');
      } else {
        developer.log('[PackageCategory] Data is not a List, it is: ${json['data'].runtimeType}', name: 'PackageCategory');
      }
    } catch (e, stackTrace) {
      developer.log('[PackageCategory] Error parsing packages: $e', name: 'PackageCategory', error: e, stackTrace: stackTrace);
    }
    
    return PackageCategory(
      packages: parsedPackages,
      meta: PackageMeta.fromJson(
          json['meta'] is Map<String, dynamic> ? json['meta'] : {}),
    );
  }
}

/// Pagination meta for packages
class PackageMeta {
  final int currentPage;
  final int lastPage;
  final int total;
  final int perPage;

  const PackageMeta({
    required this.currentPage,
    required this.lastPage,
    required this.total,
    required this.perPage,
  });

  factory PackageMeta.fromJson(Map<String, dynamic> json) {
    return PackageMeta(
      currentPage: json['current_page'] as int? ?? 1,
      lastPage: json['last_page'] as int? ?? 1,
      total: json['total'] as int? ?? 0,
      perPage: json['per_page'] as int? ?? 10,
    );
  }
}
