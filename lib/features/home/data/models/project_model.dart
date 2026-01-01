class ProjectModel {
  final String id;
  final String name;
  final String location;
  final String developerName;
  final String developerLogo;
  final double startingPrice;
  final String imageUrl;
  final bool isFeatured;
  final String badge; // "New", "Hot Deal", "Exclusive"

  ProjectModel({
    required this.id,
    required this.name,
    required this.location,
    required this.developerName,
    required this.developerLogo,
    required this.startingPrice,
    required this.imageUrl,
    this.isFeatured = false,
    this.badge = '',
  });
}
