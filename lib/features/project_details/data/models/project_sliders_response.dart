/// Response model for project sliders API: /project/{id}/sliders
class ProjectSlidersResponse {
  final int status;
  final String message;
  final List<ProjectSliderImage> data;

  const ProjectSlidersResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory ProjectSlidersResponse.fromJson(Map<String, dynamic> json) {
    final dataList = json['data'] as List<dynamic>? ?? [];
    return ProjectSlidersResponse(
      status: json['status'] as int? ?? 0,
      message: json['message'] as String? ?? '',
      data: dataList
          .map((e) => ProjectSliderImage.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  bool get isSuccess => status == 1;
  
  List<String> get imageUrls => data.map((e) => e.image).toList();
}

class ProjectSliderImage {
  final int id;
  final String image;

  const ProjectSliderImage({
    required this.id,
    required this.image,
  });

  factory ProjectSliderImage.fromJson(Map<String, dynamic> json) {
    return ProjectSliderImage(
      id: json['id'] as int? ?? 0,
      image: json['image'] as String? ?? '',
    );
  }
}
