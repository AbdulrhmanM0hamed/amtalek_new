class CurrencyModel {
  final int id;
  final String nameEn;
  final String nameAr;
  final String name;

  CurrencyModel({
    required this.id,
    required this.nameEn,
    required this.nameAr,
    required this.name,
  });

  factory CurrencyModel.fromJson(Map<String, dynamic> json) {
    return CurrencyModel(
      id: json['id'] ?? 0,
      nameEn: json['name_en'] ?? '',
      nameAr: json['name_ar'] ?? '',
      name: json['name'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name_en': nameEn, 'name_ar': nameAr, 'name': name};
  }
}
