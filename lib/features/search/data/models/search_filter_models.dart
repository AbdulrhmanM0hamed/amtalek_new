/// Model for property types with counts
/// Response: /search-all-mobile-property-types
class SearchPropertyType {
  final int id;
  final String name;
  final String nameAr;
  final String nameEn;
  final String slug;
  final String? image;
  final int propertiesCount;

  SearchPropertyType({
    required this.id,
    required this.name,
    required this.nameAr,
    required this.nameEn,
    required this.slug,
    this.image,
    required this.propertiesCount,
  });

  factory SearchPropertyType.fromJson(Map<String, dynamic> json) {
    return SearchPropertyType(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      nameAr: json['name_ar'] ?? '',
      nameEn: json['name_en'] ?? '',
      slug: json['slug'] ?? '',
      image: json['image'],
      propertiesCount: json['properties_count'] ?? 0,
    );
  }
}

/// Response for /search-all-mobile-property-types
class PropertyTypesResponse {
  final int status;
  final String message;
  final List<SearchPropertyType> data;
  final PropertyTypesMeta? meta;

  PropertyTypesResponse({
    required this.status,
    required this.message,
    required this.data,
    this.meta,
  });

  factory PropertyTypesResponse.fromJson(Map<String, dynamic> json) {
    final dataObj = json['data'] as Map<String, dynamic>? ?? {};
    final dataList = dataObj['data'] as List<dynamic>? ?? [];
    final metaJson = dataObj['meta'] as Map<String, dynamic>?;
    return PropertyTypesResponse(
      status: json['status'] ?? 0,
      message: json['message'] ?? '',
      data: dataList
          .map((item) => SearchPropertyType.fromJson(item as Map<String, dynamic>))
          .toList(),
      meta: metaJson != null ? PropertyTypesMeta.fromJson(metaJson) : null,
    );
  }
}

/// Meta for property types pagination
class PropertyTypesMeta {
  final int currentPage;
  final int lastPage;
  final int total;
  final int perPage;

  PropertyTypesMeta({
    required this.currentPage,
    required this.lastPage,
    required this.total,
    required this.perPage,
  });

  factory PropertyTypesMeta.fromJson(Map<String, dynamic> json) {
    return PropertyTypesMeta(
      currentPage: json['current_page'] ?? 1,
      lastPage: json['last_page'] ?? 1,
      total: json['total'] ?? 0,
      perPage: json['per_page'] ?? 10,
    );
  }

  bool get hasMorePages => currentPage < lastPage;
}

/// Model for dynamic inputs (bedrooms, bathrooms, etc.)
/// Response: /search-mobile-property-inputs
class SearchDynamicInput {
  final int id;
  final String label;
  final String slug;
  final String? image;
  /// Map of value -> count (e.g., {"1": 0, "2": 5, "3": 10})
  final Map<String, int> propertiesCount;

  SearchDynamicInput({
    required this.id,
    required this.label,
    required this.slug,
    this.image,
    required this.propertiesCount,
  });

  factory SearchDynamicInput.fromJson(Map<String, dynamic> json) {
    final countMap = <String, int>{};
    final rawCount = json['properties_count'];
    if (rawCount is Map) {
      rawCount.forEach((key, value) {
        countMap[key.toString()] = (value as num?)?.toInt() ?? 0;
      });
    }
    
    // Generate slug from label
    String label = json['label'] ?? '';
    String slug = label.toLowerCase().replaceAll(' ', '-');
    
    return SearchDynamicInput(
      id: json['id'] ?? 0,
      label: label,
      slug: slug,
      image: json['image'],
      propertiesCount: countMap,
    );
  }
  
  /// Get count for a specific value
  int getCountForValue(String value) => propertiesCount[value] ?? 0;
  
  /// Get total count across all values
  int get totalCount => propertiesCount.values.fold(0, (a, b) => a + b);
}

/// Response for /search-mobile-property-inputs
class PropertyInputsResponse {
  final int status;
  final String message;
  final List<SearchDynamicInput> data;

  PropertyInputsResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory PropertyInputsResponse.fromJson(Map<String, dynamic> json) {
    final dataList = json['data'] as List<dynamic>? ?? [];
    return PropertyInputsResponse(
      status: json['status'] ?? 0,
      message: json['message'] ?? '',
      data: dataList
          .map((item) => SearchDynamicInput.fromJson(item as Map<String, dynamic>))
          .toList(),
    );
  }
}

/// Model for currencies
/// Response: /search-mobile-property-currencies
class SearchCurrency {
  final int id;
  final String name;
  final String slug;
  final int propertiesCount;

  SearchCurrency({
    required this.id,
    required this.name,
    required this.slug,
    required this.propertiesCount,
  });

  factory SearchCurrency.fromJson(Map<String, dynamic> json) {
    return SearchCurrency(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      slug: json['slug'] ?? '',
      propertiesCount: json['properties_count'] ?? 0,
    );
  }
}

/// Response for /search-mobile-property-currencies
class CurrenciesResponse {
  final int status;
  final String message;
  final List<SearchCurrency> data;

  CurrenciesResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory CurrenciesResponse.fromJson(Map<String, dynamic> json) {
    final dataList = json['data'] as List<dynamic>? ?? [];
    return CurrenciesResponse(
      status: json['status'] ?? 0,
      message: json['message'] ?? '',
      data: dataList
          .map((item) => SearchCurrency.fromJson(item as Map<String, dynamic>))
          .toList(),
    );
  }
}

/// Model for purpose types
/// Response: /search-mobile-property-purpose
class SearchPurpose {
  final int id;
  final String name;
  final String nameAr;
  final String nameEn;
  final String slug;
  final int propertiesCount;

  SearchPurpose({
    required this.id,
    required this.name,
    required this.nameAr,
    required this.nameEn,
    required this.slug,
    required this.propertiesCount,
  });

  factory SearchPurpose.fromJson(Map<String, dynamic> json) {
    return SearchPurpose(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      nameAr: json['name_ar'] ?? '',
      nameEn: json['name_en'] ?? '',
      slug: json['slug'] ?? '',
      propertiesCount: json['properties_count'] ?? 0,
    );
  }
}

/// Response for /search-mobile-property-purpose
class PurposesResponse {
  final int status;
  final String message;
  final List<SearchPurpose> data;

  PurposesResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory PurposesResponse.fromJson(Map<String, dynamic> json) {
    final dataObj = json['data'] as Map<String, dynamic>? ?? {};
    final dataList = dataObj['data'] as List<dynamic>? ?? [];
    return PurposesResponse(
      status: json['status'] ?? 0,
      message: json['message'] ?? '',
      data: dataList
          .map((item) => SearchPurpose.fromJson(item as Map<String, dynamic>))
          .toList(),
    );
  }
}

/// Model for finishing types
/// Response: /search-mobile-property-finishing
class SearchFinishing {
  final int id;
  final String name;
  final String nameAr;
  final String nameEn;
  final String slug;
  final String? image;
  final int propertiesCount;

  SearchFinishing({
    required this.id,
    required this.name,
    required this.nameAr,
    required this.nameEn,
    required this.slug,
    this.image,
    required this.propertiesCount,
  });

  factory SearchFinishing.fromJson(Map<String, dynamic> json) {
    return SearchFinishing(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      nameAr: json['name_ar'] ?? '',
      nameEn: json['name_en'] ?? '',
      slug: json['slug'] ?? '',
      image: json['image'],
      propertiesCount: json['properties_count'] ?? 0,
    );
  }
}

/// Response for /search-mobile-property-finishing
class FinishingResponse {
  final int status;
  final String message;
  final List<SearchFinishing> data;

  FinishingResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory FinishingResponse.fromJson(Map<String, dynamic> json) {
    final dataObj = json['data'] as Map<String, dynamic>? ?? {};
    final dataList = dataObj['data'] as List<dynamic>? ?? [];
    return FinishingResponse(
      status: json['status'] ?? 0,
      message: json['message'] ?? '',
      data: dataList
          .map((item) => SearchFinishing.fromJson(item as Map<String, dynamic>))
          .toList(),
    );
  }
}

/// Model for regions
/// Response: /search-mobile-regions
class SearchRegion {
  final int id;
  final String title;
  final String slug;
  final int propertiesCount;

  SearchRegion({
    required this.id,
    required this.title,
    required this.slug,
    required this.propertiesCount,
  });

  factory SearchRegion.fromJson(Map<String, dynamic> json) {
    return SearchRegion(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      slug: json['slug'] ?? '',
      propertiesCount: json['properties_count'] ?? 0,
    );
  }
}

/// Response for /search-mobile-regions
class RegionsResponse {
  final int status;
  final String message;
  final List<SearchRegion> data;
  final RegionsMeta? meta;

  RegionsResponse({
    required this.status,
    required this.message,
    required this.data,
    this.meta,
  });

  factory RegionsResponse.fromJson(Map<String, dynamic> json) {
    final dataObj = json['data'] as Map<String, dynamic>? ?? {};
    final dataList = dataObj['data'] as List<dynamic>? ?? [];
    final metaJson = dataObj['meta'] as Map<String, dynamic>?;
    return RegionsResponse(
      status: json['status'] ?? 0,
      message: json['message'] ?? '',
      data: dataList
          .map((item) => SearchRegion.fromJson(item as Map<String, dynamic>))
          .toList(),
      meta: metaJson != null ? RegionsMeta.fromJson(metaJson) : null,
    );
  }
}

/// Meta for regions pagination
class RegionsMeta {
  final int currentPage;
  final int lastPage;
  final int total;
  final int perPage;

  RegionsMeta({
    required this.currentPage,
    required this.lastPage,
    required this.total,
    required this.perPage,
  });

  factory RegionsMeta.fromJson(Map<String, dynamic> json) {
    return RegionsMeta(
      currentPage: json['current_page'] ?? 1,
      lastPage: json['last_page'] ?? 1,
      total: json['total'] ?? 0,
      perPage: json['per_page'] ?? 50,
    );
  }

  bool get hasMorePages => currentPage < lastPage;
}


/// Model for amenities
/// Response: /search-mobile-aminities
class SearchAmenity {
  final int id;
  final String name;
  final String? image;
  final int propertiesCount;

  SearchAmenity({
    required this.id,
    required this.name,
    this.image,
    required this.propertiesCount,
  });

  factory SearchAmenity.fromJson(Map<String, dynamic> json) {
    return SearchAmenity(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      image: json['image'],
      propertiesCount: json['properties_count'] ?? 0,
    );
  }
}

/// Response for /search-mobile-aminities
class AmenitiesResponse {
  final int status;
  final String message;
  final List<SearchAmenity> data;
  final AmenitiesMeta? meta;

  AmenitiesResponse({
    required this.status,
    required this.message,
    required this.data,
    this.meta,
  });

  factory AmenitiesResponse.fromJson(Map<String, dynamic> json) {
    final dataObj = json['data'] as Map<String, dynamic>? ?? {};
    final dataList = dataObj['data'] as List<dynamic>? ?? [];
    final metaJson = dataObj['meta'] as Map<String, dynamic>?;
    return AmenitiesResponse(
      status: json['status'] ?? 0,
      message: json['message'] ?? '',
      data: dataList
          .map((item) => SearchAmenity.fromJson(item as Map<String, dynamic>))
          .toList(),
      meta: metaJson != null ? AmenitiesMeta.fromJson(metaJson) : null,
    );
  }
}

/// Meta for amenities pagination
class AmenitiesMeta {
  final int currentPage;
  final int lastPage;
  final int total;
  final int perPage;

  AmenitiesMeta({
    required this.currentPage,
    required this.lastPage,
    required this.total,
    required this.perPage,
  });

  factory AmenitiesMeta.fromJson(Map<String, dynamic> json) {
    return AmenitiesMeta(
      currentPage: json['current_page'] ?? 1,
      lastPage: json['last_page'] ?? 1,
      total: json['total'] ?? 0,
      perPage: json['per_page'] ?? 10,
    );
  }

  bool get hasMorePages => currentPage < lastPage;
}


/// Model for search tags (quick search suggestions)
/// Response: /search-mobile-tags
class SearchTag {
  final int id;
  final String tagText;
  final int repeatingNumber;
  final int searchResultCount;

  SearchTag({
    required this.id,
    required this.tagText,
    required this.repeatingNumber,
    required this.searchResultCount,
  });

  factory SearchTag.fromJson(Map<String, dynamic> json) {
    return SearchTag(
      id: json['id'] ?? 0,
      tagText: json['tag_text'] ?? '',
      repeatingNumber: int.tryParse(json['repeating_number']?.toString() ?? '0') ?? 0,
      searchResultCount: int.tryParse(json['search_result_count']?.toString() ?? '0') ?? 0,
    );
  }
}

/// Response for /search-mobile-tags
class SearchTagsResponse {
  final int status;
  final String message;
  final List<SearchTag> data;
  final SearchTagsMeta? meta;

  SearchTagsResponse({
    required this.status,
    required this.message,
    required this.data,
    this.meta,
  });

  factory SearchTagsResponse.fromJson(Map<String, dynamic> json) {
    final dataObj = json['data'] as Map<String, dynamic>? ?? {};
    final dataList = dataObj['data'] as List<dynamic>? ?? [];
    final metaJson = dataObj['meta'] as Map<String, dynamic>?;
    return SearchTagsResponse(
      status: json['status'] ?? 0,
      message: json['message'] ?? '',
      data: dataList
          .map((item) => SearchTag.fromJson(item as Map<String, dynamic>))
          .toList(),
      meta: metaJson != null ? SearchTagsMeta.fromJson(metaJson) : null,
    );
  }
}

/// Meta for search tags pagination
class SearchTagsMeta {
  final int currentPage;
  final int lastPage;
  final int total;
  final int perPage;

  SearchTagsMeta({
    required this.currentPage,
    required this.lastPage,
    required this.total,
    required this.perPage,
  });

  factory SearchTagsMeta.fromJson(Map<String, dynamic> json) {
    return SearchTagsMeta(
      currentPage: json['current_page'] ?? 1,
      lastPage: json['last_page'] ?? 1,
      total: json['total'] ?? 0,
      perPage: json['per_page'] ?? 10,
    );
  }

  bool get hasMorePages => currentPage < lastPage;
}
