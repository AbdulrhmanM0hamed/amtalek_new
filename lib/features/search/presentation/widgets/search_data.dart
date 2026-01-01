import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class SearchData {
  
  // Locations data
  static const List<Map<String, dynamic>> locations = [
    {'name': 'القاهرة الجديدة', 'icon': FontAwesomeIcons.city},
    {'name': 'الشيخ زايد', 'icon': FontAwesomeIcons.building},
    {'name': '6 أكتوبر', 'icon': FontAwesomeIcons.locationDot},
    {'name': 'التجمع الخامس', 'icon': FontAwesomeIcons.mapLocationDot},
    {'name': 'المعادي', 'icon': FontAwesomeIcons.house},
    {'name': 'الزمالك', 'icon': FontAwesomeIcons.landmark},
  ];

  // Property types data
  static const List<Map<String, dynamic>> propertyTypes = [
    {'name': 'شقة', 'icon': FontAwesomeIcons.building},
    {'name': 'فيلا', 'icon': FontAwesomeIcons.house},
    {'name': 'دوبلكس', 'icon': FontAwesomeIcons.layerGroup},
    {'name': 'بنتهاوس', 'icon': FontAwesomeIcons.crown},
    {'name': 'استوديو', 'icon': FontAwesomeIcons.home},
    {'name': 'تاون هاوس', 'icon': FontAwesomeIcons.houseChimney},
  ];

  // Currencies
  static const List<String> currencies = [
    'جنيه مصري', 
    'دولار أمريكي', 
    'يورو'
  ];
  
  // Finishing types
  static const List<String> finishingTypes = [
    'بدون تشطيب',
    'نصف تشطيب', 
    'تشطيب كامل',
    'سوبر لوكس',
    'لوكس',
    'مفروش بالكامل'
  ];

  // Purposes
  static const List<String> purposes = [
    'للبيع', 
    'للإيجار', 
    'للإيجار المفروش'
  ];

  // Property features
  static const List<String> propertyFeatures = [
    'مكيف',
    'مصعد',
    'جراج',
    'حديقة',
    'بلكونة',
    'تراس',
    'مسبح',
    'جيم',
    'أمن وحراسة',
    'إنترنت',
    'كابل',
    'غاز طبيعي',
    'تدفئة مركزية',
    'مولد كهرباء',
    'خدمة تنظيف',
    'مطبخ مجهز',
    'دريسنج روم',
    'غرفة خادمة',
  ];

  // Price ranges for quick selection
  static const List<Map<String, dynamic>> priceRanges = [
    {'label': 'أقل من 500 ألف', 'min': 0.0, 'max': 500000.0},
    {'label': '500 ألف - مليون', 'min': 500000.0, 'max': 1000000.0},
    {'label': 'مليون - 2 مليون', 'min': 1000000.0, 'max': 2000000.0},
    {'label': '2 - 3 مليون', 'min': 2000000.0, 'max': 3000000.0},
    {'label': '3 - 5 مليون', 'min': 3000000.0, 'max': 5000000.0},
    {'label': 'أكثر من 5 مليون', 'min': 5000000.0, 'max': null},
  ];

  // Helper methods
  static List<String> getLocationNames() {
    return locations.map((loc) => loc['name'] as String).toList();
  }

  static List<String> getPropertyTypeNames() {
    return propertyTypes.map((type) => type['name'] as String).toList();
  }

  // Calculate results count based on filters
  static int calculateResultsCount({
    String? selectedLocation,
    String? selectedPropertyType,
    String? selectedFinishing,
    String? selectedPurpose,
    int? selectedRooms,
    int? selectedBathrooms,
    double? minArea,
    double? maxArea,
    double? minPrice,
    double? maxPrice,
    List<String> selectedFeatures = const [],
  }) {
    int baseCount = 1250; // عدد افتراضي من العقارات
    
    // تقليل العدد بناءً على الفلاتر المحددة
    if (selectedLocation != null) baseCount = (baseCount * 0.6).round();
    if (selectedPropertyType != null) baseCount = (baseCount * 0.7).round();
    if (selectedFinishing != null) baseCount = (baseCount * 0.8).round();
    if (selectedPurpose != null) baseCount = (baseCount * 0.9).round();
    if (selectedRooms != null) baseCount = (baseCount * 0.75).round();
    if (selectedBathrooms != null) baseCount = (baseCount * 0.85).round();
    if (minArea != null || maxArea != null) baseCount = (baseCount * 0.6).round();
    if (minPrice != null || maxPrice != null) baseCount = (baseCount * 0.7).round();
    if (selectedFeatures.isNotEmpty) {
      baseCount = (baseCount * (1 - selectedFeatures.length * 0.05)).round();
    }
    
    return baseCount.clamp(1, 1250);
  }
}
