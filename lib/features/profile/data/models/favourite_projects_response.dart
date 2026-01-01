import 'package:amtalek_new/features/profile/data/models/favourite_project_model.dart';
import 'package:amtalek_new/features/profile/data/models/pagination_meta.dart';

class FavouriteProjectsResponse {
  final List<FavouriteProjectModel> projects;
  final PaginationMeta meta;

  FavouriteProjectsResponse({required this.projects, required this.meta});

  factory FavouriteProjectsResponse.fromJson(Map<String, dynamic> json) {
    var outerDataNode = json['data'];

    if (outerDataNode is List) {
      return FavouriteProjectsResponse(
        projects: outerDataNode
            .map((e) => FavouriteProjectModel.fromJson(e))
            .toList(),
        meta: PaginationMeta(
          currentPage: 1,
          lastPage: 1,
          total: outerDataNode.length,
          perPage: 10,
        ),
      );
    }

    final outerData = outerDataNode as Map<String, dynamic>?;
    var innerDataNode = outerData?['data'];
    
    if (innerDataNode is List) {
      final metaData = outerData?['meta'] as Map<String, dynamic>?;
      return FavouriteProjectsResponse(
        projects: innerDataNode
            .map((e) => FavouriteProjectModel.fromJson(e))
            .toList(),
        meta: metaData != null
            ? PaginationMeta.fromJson(metaData)
            : PaginationMeta(currentPage: 1, lastPage: 1, total: innerDataNode.length, perPage: 10),
      );
    }

    final innerData = innerDataNode as Map<String, dynamic>?;
    final projectsData = innerData?['data'] as List?;
    final metaData = innerData?['meta'] as Map<String, dynamic>?;

    return FavouriteProjectsResponse(
      projects: projectsData
              ?.map((project) => FavouriteProjectModel.fromJson(project))
              .toList() ??
          [],
      meta: metaData != null
          ? PaginationMeta.fromJson(metaData)
          : PaginationMeta(currentPage: 1, lastPage: 1, total: 0, perPage: 10),
    );
  }
}
