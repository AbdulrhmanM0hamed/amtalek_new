class PropertyModel {
  final String id;
  final String name;
  final String address;
  final String location;
  final double price;
  final String propertyType; // apartment, villa, chalet
  final String listingType; // rent, sale
  final int bedrooms;
  final int bathrooms;
  final double area;
  final String imageUrl;
  final String agencyLogo;
  final String agencyName;
  final bool isFeatured;

  PropertyModel({
    required this.id,
    required this.name,
    required this.address,
    required this.location,
    required this.price,
    required this.propertyType,
    required this.listingType,
    required this.bedrooms,
    required this.bathrooms,
    required this.area,
    required this.imageUrl,
    required this.agencyLogo,
    required this.agencyName,
    this.isFeatured = false,
  });
}
