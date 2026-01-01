import '../../../agents/data/models/agents.dart';

class CompanyDetailsResponse {
  final int status;
  final String message;
  final Agent data;

  const CompanyDetailsResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory CompanyDetailsResponse.fromJson(Map<String, dynamic> json) {
    return CompanyDetailsResponse(
      status: json['status'] as int,
      message: json['message'] as String,
      data: Agent.fromJson(json['data'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'data': data.toJson(),
    };
  }
}
