import 'dart:io';
import 'property_settings_models.dart';

/// Form data model that holds all property submission data
class SubmitPropertyFormData {
  // Step 1: Purpose
  PropertyPurpose? purpose;
  
  // Step 2: Category
  PropertyCategory? category;
  
  // Step 3: Property Type
  PropertyType? propertyType;
  
  // Step 4: Location
  int? countryId;
  String? countryName;
  int? cityId;
  String? cityName;
  int? regionId;
  String? regionName;
  int? subRegionId;
  String? subRegionName;
  
  // Step 5: Details
  String titleEn;
  String titleAr;
  String addressEn;
  String addressAr;
  String descriptionEn;
  String descriptionAr;
  String? videoUrl;
  String? locationIframe;
  
  // Step 6: Dynamic Inputs
  Map<int, dynamic> inputValues; // inputId -> value
  
  // Step 7: Finishing
  FinishingType? finishing;
  ReceptionFloorType? receptionFloorType;
  
  // Step 8: Amenities
  List<int> selectedAmenityIds;
  
  // Step 9: Images
  File? primaryImage;
  List<File> sliderImages;
  
  // Step 10: Pricing
  String forWhat; // 'for_sale' | 'for_rent' | 'for_both'
  double? salePrice;
  double? rentPrice;
  String? rentDuration; // 'daily' | 'weekly' | 'monthly' | 'yearly'
  PropertyCurrency? currency;
  String priority; // 'normal' | 'featured' | 'premium'
  
  // Fixed values (defaults)
  final String calcRoi = 'no';
  final String sold = 'no';
  final String onSite = 'yes';
  final String ourCommission = '0';

  SubmitPropertyFormData({
    this.purpose,
    this.category,
    this.propertyType,
    this.countryId,
    this.countryName,
    this.cityId,
    this.cityName,
    this.regionId,
    this.regionName,
    this.subRegionId,
    this.subRegionName,
    this.titleEn = '',
    this.titleAr = '',
    this.addressEn = '',
    this.addressAr = '',
    this.descriptionEn = '',
    this.descriptionAr = '',
    this.videoUrl,
    this.locationIframe,
    Map<int, dynamic>? inputValues,
    this.finishing,
    this.receptionFloorType,
    List<int>? selectedAmenityIds,
    this.primaryImage,
    List<File>? sliderImages,
    this.forWhat = 'for_sale',
    this.salePrice,
    this.rentPrice,
    this.rentDuration,
    this.currency,
    this.priority = 'normal',
  })  : inputValues = inputValues ?? {},
        selectedAmenityIds = selectedAmenityIds ?? [],
        sliderImages = sliderImages ?? [];

  /// Check if step 1 is complete
  bool get isStep1Complete => purpose != null;

  /// Check if step 2 is complete
  bool get isStep2Complete => category != null;

  /// Check if step 3 is complete
  bool get isStep3Complete => propertyType != null;

  /// Check if step 4 is complete
  bool get isStep4Complete =>
      countryId != null && cityId != null && regionId != null;

  /// Check if step 5 is complete
  bool get isStep5Complete =>
      titleEn.isNotEmpty &&
      titleAr.isNotEmpty &&
      addressEn.isNotEmpty &&
      addressAr.isNotEmpty &&
      descriptionEn.isNotEmpty &&
      descriptionAr.isNotEmpty;

  /// Check if step 5 has valid data (language + length validation)
  bool get isStep5Valid {
    if (!isStep5Complete) return false;
    
    // Validate all fields
    if (validateTitleAr != null) return false;
    if (validateTitleEn != null) return false;
    if (validateAddressAr != null) return false;
    if (validateAddressEn != null) return false;
    if (validateDescriptionAr != null) return false;
    if (validateDescriptionEn != null) return false;
    
    return true;
  }

  // Helper methods for validation
  bool _containsArabic(String text) {
    final arabicRegex = RegExp(r'[\u0600-\u06FF\u0750-\u077F]');
    return arabicRegex.hasMatch(text);
  }

  bool _containsEnglish(String text) {
    final englishRegex = RegExp(r'[a-zA-Z]');
    return englishRegex.hasMatch(text);
  }

  /// Validate Arabic title
  String? get validateTitleAr {
    if (titleAr.isEmpty) return null;
    if (_containsEnglish(titleAr)) return 'arabic_only';
    final length = titleAr.trim().length;
    if (length < 5) return 'title_min_length';
    if (length > 100) return 'title_max_length';
    return null;
  }

  /// Validate English title
  String? get validateTitleEn {
    if (titleEn.isEmpty) return null;
    if (_containsArabic(titleEn)) return 'english_only';
    final length = titleEn.trim().length;
    if (length < 5) return 'title_min_length';
    if (length > 100) return 'title_max_length';
    return null;
  }

  /// Validate Arabic address
  String? get validateAddressAr {
    if (addressAr.isEmpty) return null;
    if (_containsEnglish(addressAr)) return 'arabic_only';
    final length = addressAr.trim().length;
    if (length < 5) return 'address_min_length';
    if (length > 200) return 'address_max_length';
    return null;
  }

  /// Validate English address
  String? get validateAddressEn {
    if (addressEn.isEmpty) return null;
    if (_containsArabic(addressEn)) return 'english_only';
    final length = addressEn.trim().length;
    if (length < 5) return 'address_min_length';
    if (length > 200) return 'address_max_length';
    return null;
  }

  /// Validate Arabic description
  String? get validateDescriptionAr {
    if (descriptionAr.isEmpty) return null;
    if (_containsEnglish(descriptionAr)) return 'arabic_only';
    final length = descriptionAr.trim().length;
    if (length < 20) return 'description_min_length';
    if (length > 2000) return 'description_max_length';
    return null;
  }

  /// Validate English description
  String? get validateDescriptionEn {
    if (descriptionEn.isEmpty) return null;
    if (_containsArabic(descriptionEn)) return 'english_only';
    final length = descriptionEn.trim().length;
    if (length < 20) return 'description_min_length';
    if (length > 2000) return 'description_max_length';
    return null;
  }

  /// Check if step 6 is complete (at least some inputs filled)
  bool get isStep6Complete => inputValues.isNotEmpty;

  /// Check if step 7 is complete
  bool get isStep7Complete => finishing != null;

  /// Check if step 8 is complete (optional, can be empty)
  bool get isStep8Complete => true;

  /// Check if step 9 is complete
  bool get isStep9Complete => primaryImage != null;

  /// Check if step 10 is complete
  bool get isStep10Complete {
    if (currency == null) return false;
    if (forWhat == 'for_sale' && salePrice == null) return false;
    if (forWhat == 'for_rent' && (rentPrice == null || rentDuration == null)) return false;
    if (forWhat == 'for_both' && (salePrice == null || rentPrice == null || rentDuration == null)) return false;
    return true;
  }

  /// Get completion percentage
  double get completionPercentage {
    int completed = 0;
    if (isStep1Complete) completed++;
    if (isStep2Complete) completed++;
    if (isStep3Complete) completed++;
    if (isStep4Complete) completed++;
    if (isStep5Complete) completed++;
    if (isStep6Complete) completed++;
    if (isStep7Complete) completed++;
    if (isStep8Complete) completed++;
    if (isStep9Complete) completed++;
    if (isStep10Complete) completed++;
    return completed / 10;
  }

  /// Check if form is ready for submission
  bool get isReadyForSubmission =>
      isStep1Complete &&
      isStep2Complete &&
      isStep3Complete &&
      isStep4Complete &&
      isStep5Complete &&
      isStep7Complete &&
      isStep9Complete &&
      isStep10Complete;

  /// Create a copy with updated values
  SubmitPropertyFormData copyWith({
    PropertyPurpose? purpose,
    PropertyCategory? category,
    PropertyType? propertyType,
    int? countryId,
    String? countryName,
    int? cityId,
    String? cityName,
    int? regionId,
    String? regionName,
    int? subRegionId,
    String? subRegionName,
    String? titleEn,
    String? titleAr,
    String? addressEn,
    String? addressAr,
    String? descriptionEn,
    String? descriptionAr,
    String? videoUrl,
    String? locationIframe,
    Map<int, dynamic>? inputValues,
    FinishingType? finishing,
    ReceptionFloorType? receptionFloorType,
    List<int>? selectedAmenityIds,
    File? primaryImage,
    List<File>? sliderImages,
    String? forWhat,
    double? salePrice,
    double? rentPrice,
    String? rentDuration,
    PropertyCurrency? currency,
    String? priority,
    bool clearPurpose = false,
    bool clearCategory = false,
    bool clearPropertyType = false,
    bool clearPrimaryImage = false,
  }) {
    return SubmitPropertyFormData(
      purpose: clearPurpose ? null : (purpose ?? this.purpose),
      category: clearCategory ? null : (category ?? this.category),
      propertyType: clearPropertyType ? null : (propertyType ?? this.propertyType),
      countryId: countryId ?? this.countryId,
      countryName: countryName ?? this.countryName,
      cityId: cityId ?? this.cityId,
      cityName: cityName ?? this.cityName,
      regionId: regionId ?? this.regionId,
      regionName: regionName ?? this.regionName,
      subRegionId: subRegionId ?? this.subRegionId,
      subRegionName: subRegionName ?? this.subRegionName,
      titleEn: titleEn ?? this.titleEn,
      titleAr: titleAr ?? this.titleAr,
      addressEn: addressEn ?? this.addressEn,
      addressAr: addressAr ?? this.addressAr,
      descriptionEn: descriptionEn ?? this.descriptionEn,
      descriptionAr: descriptionAr ?? this.descriptionAr,
      videoUrl: videoUrl ?? this.videoUrl,
      locationIframe: locationIframe ?? this.locationIframe,
      inputValues: inputValues ?? this.inputValues,
      finishing: finishing ?? this.finishing,
      receptionFloorType: receptionFloorType ?? this.receptionFloorType,
      selectedAmenityIds: selectedAmenityIds ?? this.selectedAmenityIds,
      primaryImage: clearPrimaryImage ? null : (primaryImage ?? this.primaryImage),
      sliderImages: sliderImages ?? this.sliderImages,
      forWhat: forWhat ?? this.forWhat,
      salePrice: salePrice ?? this.salePrice,
      rentPrice: rentPrice ?? this.rentPrice,
      rentDuration: rentDuration ?? this.rentDuration,
      currency: currency ?? this.currency,
      priority: priority ?? this.priority,
    );
  }

  /// Reset form to initial state
  void reset() {
    purpose = null;
    category = null;
    propertyType = null;
    countryId = null;
    countryName = null;
    cityId = null;
    cityName = null;
    regionId = null;
    regionName = null;
    subRegionId = null;
    subRegionName = null;
    titleEn = '';
    titleAr = '';
    addressEn = '';
    addressAr = '';
    descriptionEn = '';
    descriptionAr = '';
    videoUrl = null;
    locationIframe = null;
    inputValues.clear();
    finishing = null;
    receptionFloorType = null;
    selectedAmenityIds.clear();
    primaryImage = null;
    sliderImages.clear();
    forWhat = 'for_sale';
    salePrice = null;
    rentPrice = null;
    rentDuration = null;
    currency = null;
    priority = 'normal';
  }
}
