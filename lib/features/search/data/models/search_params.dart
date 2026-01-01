/// Search parameters model for property search
/// All filter endpoints use the same query params
class PropertySearchParams {
  final String? keyword;
  final String? priority; // 'featured' | 'normal'
  final String? currency; // slug
  final String? purpose; // slug
  final String? propertyType; // slug
  final String? finishing; // slug
  final String? receptionFloorType;
  final int? countryId; // Required for some endpoints
  final String? city; // slug
  final String? region; // slug
  final String? subRegion; // slug
  final String? forWhat; // 'for_rent' | 'for_sale' | 'for_both'
  final double? minPrice;
  final double? maxPrice;
  final String? totalPropertySize; // Single area value as string
  final String? amenities; // comma separated
  final int page;
  final int limit;
  final String? sort;
  
  /// Dynamic inputs map (slug -> value)
  /// e.g., {'bedrooms-no': '3', 'bathroom-no': '2'}
  final Map<String, String>? dynamicInputs;

  PropertySearchParams({
    this.keyword,
    this.priority,
    this.currency,
    this.purpose,
    this.propertyType,
    this.finishing,
    this.receptionFloorType,
    this.countryId,
    this.city,
    this.region,
    this.subRegion,
    this.forWhat,
    this.minPrice,
    this.maxPrice,
    this.totalPropertySize,
    this.amenities,
    this.page = 1,
    this.limit = 10,
    this.sort,
    this.dynamicInputs,
  });

  /// Convert to query parameters map - used by ALL endpoints
  Map<String, dynamic> toQueryParams() {
    final params = <String, dynamic>{};
    
    if (keyword != null && keyword!.isNotEmpty) {
      params['keyword'] = keyword;
    }
    if (priority != null) params['priority'] = priority;
    if (currency != null) params['currency'] = currency;
    if (purpose != null) params['purpose'] = purpose;
    if (propertyType != null) params['property_type'] = propertyType;
    if (finishing != null) params['finishing'] = finishing;
    if (receptionFloorType != null) params['reception_floor_type'] = receptionFloorType;
    if (countryId != null) params['country_id'] = countryId;
    if (city != null) params['city'] = city;
    if (region != null) params['region'] = region;
    if (subRegion != null) params['sub_region'] = subRegion;
    if (forWhat != null) params['for_what'] = forWhat;
    if (minPrice != null) params['min_price'] = minPrice;
    if (maxPrice != null) params['max_price'] = maxPrice;
    
    // Send area as single value
    if (totalPropertySize != null && totalPropertySize!.isNotEmpty) {
      params['area'] = totalPropertySize;
    }
    
    if (amenities != null && amenities!.isNotEmpty) {
      params['amenities'] = amenities;
    }
    params['page'] = page;
    params['limit'] = limit;
    if (sort != null) params['sort'] = sort;
    
    // Add dynamic inputs (bedrooms-no, bathroom-no, etc.)
    if (dynamicInputs != null) {
      dynamicInputs!.forEach((slug, value) {
        params[slug] = value;
      });
    }
    
    return params;
  }

  /// Create a copy with updated values
  PropertySearchParams copyWith({
    String? keyword,
    String? priority,
    String? currency,
    String? purpose,
    String? propertyType,
    String? finishing,
    String? receptionFloorType,
    int? countryId,
    String? city,
    String? region,
    String? subRegion,
    String? forWhat,
    double? minPrice,
    double? maxPrice,
    String? totalPropertySize,
    String? amenities,
    int? page,
    int? limit,
    String? sort,
    Map<String, String>? dynamicInputs,
    // Clear flags
    bool clearKeyword = false,
    bool clearPriority = false,
    bool clearCurrency = false,
    bool clearPurpose = false,
    bool clearPropertyType = false,
    bool clearFinishing = false,
    bool clearCountryId = false,
    bool clearCity = false,
    bool clearRegion = false,
    bool clearSubRegion = false,
    bool clearForWhat = false,
    bool clearMinPrice = false,
    bool clearMaxPrice = false,
    bool clearTotalPropertySize = false,
    bool clearAmenities = false,
    bool clearDynamicInputs = false,
  }) {
    return PropertySearchParams(
      keyword: clearKeyword ? null : (keyword ?? this.keyword),
      priority: clearPriority ? null : (priority ?? this.priority),
      currency: clearCurrency ? null : (currency ?? this.currency),
      purpose: clearPurpose ? null : (purpose ?? this.purpose),
      propertyType: clearPropertyType ? null : (propertyType ?? this.propertyType),
      finishing: clearFinishing ? null : (finishing ?? this.finishing),
      receptionFloorType: receptionFloorType ?? this.receptionFloorType,
      countryId: clearCountryId ? null : (countryId ?? this.countryId),
      city: clearCity ? null : (city ?? this.city),
      region: clearRegion ? null : (region ?? this.region),
      subRegion: clearSubRegion ? null : (subRegion ?? this.subRegion),
      forWhat: clearForWhat ? null : (forWhat ?? this.forWhat),
      minPrice: clearMinPrice ? null : (minPrice ?? this.minPrice),
      maxPrice: clearMaxPrice ? null : (maxPrice ?? this.maxPrice),
      totalPropertySize: clearTotalPropertySize ? null : (totalPropertySize ?? this.totalPropertySize),
      amenities: clearAmenities ? null : (amenities ?? this.amenities),
      page: page ?? this.page,
      limit: limit ?? this.limit,
      sort: sort ?? this.sort,
      dynamicInputs: clearDynamicInputs ? null : (dynamicInputs ?? this.dynamicInputs),
    );
  }

  /// Check if any filter is applied
  bool get hasFilters {
    return keyword != null ||
        priority != null ||
        currency != null ||
        purpose != null ||
        propertyType != null ||
        finishing != null ||
        city != null ||
        region != null ||
        subRegion != null ||
        forWhat != null ||
        minPrice != null ||
        maxPrice != null ||
        (totalPropertySize != null && totalPropertySize!.isNotEmpty) ||
        (amenities != null && amenities!.isNotEmpty) ||
        (dynamicInputs != null && dynamicInputs!.isNotEmpty);
  }

  /// Get count of active filters
  int get activeFiltersCount {
    int count = 0;
    if (keyword != null && keyword!.isNotEmpty) count++;
    if (priority != null) count++;
    if (currency != null) count++;
    if (purpose != null) count++;
    if (propertyType != null) count++;
    if (finishing != null) count++;
    if (city != null) count++;
    if (region != null) count++;
    if (subRegion != null) count++;
    if (forWhat != null) count++;
    if (minPrice != null || maxPrice != null) count++;
    if (totalPropertySize != null && totalPropertySize!.isNotEmpty) count++;
    if (amenities != null && amenities!.isNotEmpty) count++;
    if (dynamicInputs != null) count += dynamicInputs!.length;
    return count;
  }

  /// Reset all filters (keep countryId)
  PropertySearchParams reset({int? countryId}) {
    return PropertySearchParams(
      page: 1,
      limit: limit,
      countryId: countryId ?? this.countryId,
    );
  }
  
  @override
  String toString() {
    return 'PropertySearchParams(${toQueryParams()})';
  }
}
