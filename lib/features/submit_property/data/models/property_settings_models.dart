/// Property Purpose Model (سكني للبيع، تجاري للبيع...)
class PropertyPurpose {
  final int id;
  final String nameEn;
  final String nameAr;
  final String name;
  final String slug;

  const PropertyPurpose({
    required this.id,
    required this.nameEn,
    required this.nameAr,
    required this.name,
    required this.slug,
  });

  factory PropertyPurpose.fromJson(Map<String, dynamic> json) {
    return PropertyPurpose(
      id: json['id'] as int? ?? 0,
      nameEn: json['name_en'] as String? ?? '',
      nameAr: json['name_ar'] as String? ?? '',
      name: json['name'] as String? ?? '',
      slug: json['slug'] as String? ?? '',
    );
  }

  String getLocalizedName(String locale) => locale == 'ar' ? nameAr : nameEn;
}

/// Property Category Model (شقق، فيلات...)
class PropertyCategory {
  final int id;
  final String nameEn;
  final String nameAr;
  final String name;
  final String slug;
  final String image;

  const PropertyCategory({
    required this.id,
    required this.nameEn,
    required this.nameAr,
    required this.name,
    required this.slug,
    required this.image,
  });

  factory PropertyCategory.fromJson(Map<String, dynamic> json) {
    return PropertyCategory(
      id: json['id'] as int? ?? 0,
      nameEn: json['name_en'] as String? ?? '',
      nameAr: json['name_ar'] as String? ?? '',
      name: json['name'] as String? ?? '',
      slug: json['slug'] as String? ?? '',
      image: json['image'] as String? ?? '',
    );
  }

  String getLocalizedName(String locale) => locale == 'ar' ? nameAr : nameEn;
}

/// Property Type Model (شقة مفروشة، فيلا مفروشة...)
class PropertyType {
  final int id;
  final String nameEn;
  final String nameAr;
  final String name;
  final String slug;
  final String image;

  const PropertyType({
    required this.id,
    required this.nameEn,
    required this.nameAr,
    required this.name,
    required this.slug,
    required this.image,
  });

  factory PropertyType.fromJson(Map<String, dynamic> json) {
    return PropertyType(
      id: json['id'] as int? ?? 0,
      nameEn: json['name_en'] as String? ?? '',
      nameAr: json['name_ar'] as String? ?? '',
      name: json['name'] as String? ?? '',
      slug: json['slug'] as String? ?? '',
      image: json['image'] as String? ?? '',
    );
  }

  String getLocalizedName(String locale) => locale == 'ar' ? nameAr : nameEn;
}

/// Property Input Model (المساحة، الغرف، الحمامات...)
class PropertyInput {
  final int id;
  final String image;
  final String key;
  final String type; // 'text' | 'number' | 'dropdown' | 'checkbox'
  final String placeholder;
  final List<PropertyInputOption> options;

  const PropertyInput({
    required this.id,
    required this.image,
    required this.key,
    required this.type,
    required this.placeholder,
    required this.options,
  });

  factory PropertyInput.fromJson(Map<String, dynamic> json) {
    final valueList = json['value'] as List<dynamic>? ?? [];
    return PropertyInput(
      id: json['id'] as int? ?? 0,
      image: json['image'] as String? ?? '',
      key: json['key'] as String? ?? '',
      type: json['type'] as String? ?? 'text',
      placeholder: json['placeholder'] as String? ?? '',
      options: valueList
          .map((e) => PropertyInputOption.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  bool get isDropdown => type == 'dropdown';
  bool get isCheckbox => type == 'checkbox';
  bool get isNumber => type == 'number';
  bool get isText => type == 'text';
}

class PropertyInputOption {
  final int id;
  final String option;

  const PropertyInputOption({
    required this.id,
    required this.option,
  });

  factory PropertyInputOption.fromJson(Map<String, dynamic> json) {
    return PropertyInputOption(
      id: json['id'] as int? ?? 0,
      option: json['option'] as String? ?? '',
    );
  }
}

/// Amenity Model (مميزات العقار)
class PropertyAmenity {
  final int id;
  final String nameEn;
  final String nameAr;
  final String name;
  final String slug;
  final String image;

  const PropertyAmenity({
    required this.id,
    required this.nameEn,
    required this.nameAr,
    required this.name,
    required this.slug,
    required this.image,
  });

  factory PropertyAmenity.fromJson(Map<String, dynamic> json) {
    return PropertyAmenity(
      id: json['id'] as int? ?? 0,
      nameEn: json['name_en'] as String? ?? '',
      nameAr: json['name_ar'] as String? ?? '',
      name: json['name'] as String? ?? '',
      slug: json['slug'] as String? ?? '',
      image: json['image'] as String? ?? '',
    );
  }

  String getLocalizedName(String locale) => locale == 'ar' ? nameAr : nameEn;
}

/// Finishing Type Model (نوع التشطيب)
class FinishingType {
  final int id;
  final String nameEn;
  final String nameAr;
  final String name;
  final String slug;
  final String image;

  const FinishingType({
    required this.id,
    required this.nameEn,
    required this.nameAr,
    required this.name,
    required this.slug,
    required this.image,
  });

  factory FinishingType.fromJson(Map<String, dynamic> json) {
    return FinishingType(
      id: json['id'] as int? ?? 0,
      nameEn: json['name_en'] as String? ?? '',
      nameAr: json['name_ar'] as String? ?? '',
      name: json['name'] as String? ?? '',
      slug: json['slug'] as String? ?? '',
      image: json['image'] as String? ?? '',
    );
  }

  String getLocalizedName(String locale) => locale == 'ar' ? nameAr : nameEn;
}

/// Currency Model (العملة)
class PropertyCurrency {
  final int id;
  final String nameEn;
  final String nameAr;
  final String name;
  final String slug;

  const PropertyCurrency({
    required this.id,
    required this.nameEn,
    required this.nameAr,
    required this.name,
    required this.slug,
  });

  factory PropertyCurrency.fromJson(Map<String, dynamic> json) {
    return PropertyCurrency(
      id: json['id'] as int? ?? 0,
      nameEn: json['name_en'] as String? ?? '',
      nameAr: json['name_ar'] as String? ?? '',
      name: json['name'] as String? ?? '',
      slug: json['slug'] as String? ?? '',
    );
  }

  String getLocalizedName(String locale) => locale == 'ar' ? nameAr : nameEn;
}

/// Reception Floor Type Model (نوع أرضية الاستقبال)
class ReceptionFloorType {
  final int id;
  final String nameEn;
  final String nameAr;
  final String name;
  final String slug;
  final String image;

  const ReceptionFloorType({
    required this.id,
    required this.nameEn,
    required this.nameAr,
    required this.name,
    required this.slug,
    required this.image,
  });

  factory ReceptionFloorType.fromJson(Map<String, dynamic> json) {
    return ReceptionFloorType(
      id: json['id'] as int? ?? 0,
      nameEn: json['name_en'] as String? ?? '',
      nameAr: json['name_ar'] as String? ?? '',
      name: json['name'] as String? ?? '',
      slug: json['slug'] as String? ?? '',
      image: json['image'] as String? ?? '',
    );
  }

  String getLocalizedName(String locale) => locale == 'ar' ? nameAr : nameEn;
}
