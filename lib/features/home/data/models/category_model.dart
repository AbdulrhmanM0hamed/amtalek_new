class CategoryModel {
  final String id;
  final String name;
  final String iconUrl;
  final bool isSelected;

  CategoryModel({
    required this.id,
    required this.name,
    required this.iconUrl,
    this.isSelected = false,
  });
}
