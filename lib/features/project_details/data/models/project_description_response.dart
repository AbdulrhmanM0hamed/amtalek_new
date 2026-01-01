/// Response model for project description API: /project/{id}/description
class ProjectDescriptionResponse {
  final int status;
  final String message;
  final ProjectDescriptionData data;

  const ProjectDescriptionResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory ProjectDescriptionResponse.fromJson(Map<String, dynamic> json) {
    return ProjectDescriptionResponse(
      status: json['status'] as int? ?? 0,
      message: json['message'] as String? ?? '',
      data: ProjectDescriptionData.fromJson(
        json['data'] is Map<String, dynamic> ? json['data'] : {},
      ),
    );
  }

  bool get isSuccess => status == 1;
}

class ProjectDescriptionData {
  final String description;

  const ProjectDescriptionData({
    required this.description,
  });

  factory ProjectDescriptionData.fromJson(Map<String, dynamic> json) {
    return ProjectDescriptionData(
      description: json['description'] as String? ?? '',
    );
  }

  /// Returns plain text without HTML tags
  String get plainText {
    return description
        .replaceAll(RegExp(r'<[^>]*>'), '')
        .replaceAll('&nbsp;', ' ')
        .replaceAll('&amp;', '&')
        .replaceAll('&lt;', '<')
        .replaceAll('&gt;', '>')
        .replaceAll('&quot;', '"')
        .trim();
  }
}
