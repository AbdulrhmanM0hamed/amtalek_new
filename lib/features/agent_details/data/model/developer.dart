class Developer {
  final String id;
  final String name;
  final String image;
  final String phone;
  final String email;
  final String website;
  final String location;
  final int propertiesCount;
  final int projectsCount;
  final double rating;
  final int reviewsCount;
  final bool isVerified;
  final String description;
  final List<String> specializations;
  final int establishedYear;

  const Developer({
    required this.id,
    required this.name,
    required this.image,
    required this.phone,
    required this.email,
    required this.website,
    required this.location,
    required this.propertiesCount,
    required this.projectsCount,
    required this.rating,
    required this.reviewsCount,
    required this.isVerified,
    required this.description,
    required this.specializations,
    required this.establishedYear,
  });
}
