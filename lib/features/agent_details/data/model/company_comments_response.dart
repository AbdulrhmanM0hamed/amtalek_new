class CompanyCommentsResponse {
  final List<CompanyComment> data;
  final CommentMeta meta;

  CompanyCommentsResponse({
    required this.data,
    required this.meta,
  });

  factory CompanyCommentsResponse.fromJson(Map<String, dynamic> json) {
    return CompanyCommentsResponse(
      data: (json['data'] as List)
          .map((item) => CompanyComment.fromJson(item))
          .toList(),
      meta: CommentMeta.fromJson(json['meta']),
    );
  }
}

class CompanyComment {
  final int id;
  final CommentUserInfo userInfo;
  final String message;
  final String starsCount;
  final String createdDate;
  final String createdTime;

  CompanyComment({
    required this.id,
    required this.userInfo,
    required this.message,
    required this.starsCount,
    required this.createdDate,
    required this.createdTime,
  });

  factory CompanyComment.fromJson(Map<String, dynamic> json) {
    return CompanyComment(
      id: json['id'] ?? 0,
      userInfo: CommentUserInfo.fromJson(json['user_info']),
      message: json['message'] ?? '',
      starsCount: json['stars_count'] ?? '0',
      createdDate: json['created_date'] ?? '',
      createdTime: json['created_time'] ?? '',
    );
  }

  // Convenience getters
  int get rating => int.tryParse(starsCount) ?? 0;
  double get ratingDouble => double.tryParse(starsCount) ?? 0.0;
  
  String get formattedDate {
    try {
      final parts = createdDate.split('-');
      if (parts.length == 3) {
        final year = parts[0];
        final month = parts[1];
        final day = parts[2];
        return '$day/$month/$year';
      }
    } catch (e) {
      // If parsing fails, return original
    }
    return createdDate;
  }

  String get dateTimeDisplay => '$formattedDate في $createdTime';
}

class CommentUserInfo {
  final int id;
  final String companyName;
  final String email;
  final String hasPackage;
  final String logo;
  final dynamic company;

  CommentUserInfo({
    required this.id,
    required this.companyName,
    required this.email,
    required this.hasPackage,
    required this.logo,
    this.company,
  });

  factory CommentUserInfo.fromJson(Map<String, dynamic> json) {
    return CommentUserInfo(
      id: json['id'] ?? 0,
      companyName: json['company_name'] ?? '',
      email: json['email'] ?? '',
      hasPackage: json['has_package'] ?? 'no',
      logo: json['logo'] ?? '',
      company: json['company'],
    );
  }

  bool get isPremium => hasPackage == 'yes';
}

class CommentMeta {
  final int currentPage;
  final int lastPage;
  final int total;
  final int perPage;

  CommentMeta({
    required this.currentPage,
    required this.lastPage,
    required this.total,
    required this.perPage,
  });

  factory CommentMeta.fromJson(Map<String, dynamic> json) {
    return CommentMeta(
      currentPage: json['current_page'] ?? 1,
      lastPage: json['last_page'] ?? 1,
      total: json['total'] ?? 0,
      perPage: json['per_page'] ?? 10,
    );
  }

  bool get hasNextPage => currentPage < lastPage;
  bool get hasPreviousPage => currentPage > 1;
}

class AddRatingRequest {
  final int starsCount;
  final int companyId;
  final String message;
  final String comeFrom;

  AddRatingRequest({
    required this.starsCount,
    required this.companyId,
    required this.message,
    this.comeFrom = 'application',
  });

  Map<String, dynamic> toJson() {
    return {
      'stars_count': starsCount,
      'company_id': companyId,
      'message': message,
      'come_from': comeFrom,
    };
  }
}

class AddRatingResponse {
  final int status;
  final String message;
  final dynamic data;

  AddRatingResponse({
    required this.status,
    required this.message,
    this.data,
  });

  factory AddRatingResponse.fromJson(Map<String, dynamic> json) {
    return AddRatingResponse(
      status: json['status'] ?? 0,
      message: json['message'] ?? '',
      data: json['data'],
    );
  }

  bool get isSuccess => status == 1;
}
