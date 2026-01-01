class CityModel {
  final String id;
  final String name;
  final String imageUrl;
  final int projectCount;
  final int rentPropertiesCount;
  final int salePropertiesCount;
  final int compoundsCount;

  CityModel({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.projectCount,
    required this.rentPropertiesCount,
    required this.salePropertiesCount,
    required this.compoundsCount,
  });
}
