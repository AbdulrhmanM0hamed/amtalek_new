import 'models/property_model.dart';
import 'models/project_model.dart';
import 'models/city_model.dart';
import 'models/news_model.dart';
import 'models/category_model.dart';

class DummyData {
  static List<CategoryModel> getCategories() {
    return [
      CategoryModel(
        id: '1',
        name: 'شقق',
        iconUrl: 'https://cdn-icons-png.flaticon.com/512/3774/3774278.png',
        isSelected: true,
      ),
      CategoryModel(
        id: '2',
        name: 'فيلات',
        iconUrl: 'https://cdn-icons-png.flaticon.com/512/1670/1670068.png',
      ),
      CategoryModel(
        id: '3',
        name: 'شاليهات',
        iconUrl: 'https://cdn-icons-png.flaticon.com/512/2163/2163350.png',
      ),
      CategoryModel(
        id: '4',
        name: 'أراضي',
        iconUrl: 'https://cdn-icons-png.flaticon.com/512/2917/2917995.png',
      ),
      CategoryModel(
        id: '5',
        name: 'محلات',
        iconUrl: 'https://cdn-icons-png.flaticon.com/512/869/869636.png',
      ),
    ];
  }

  static List<PropertyModel> getProperties() {
    return [
      PropertyModel(
        id: '1',
        name: 'شقة فاخرة في التجمع الخامس',
        address: 'التجمع الخامس، القاهرة الجديدة',
        location: 'القاهرة',
        price: 3500000,
        propertyType: 'شقة',
        listingType: 'بيع',
        bedrooms: 3,
        bathrooms: 2,
        area: 180,
        imageUrl:
            'https://images.unsplash.com/photo-1545324418-cc1a3fa10c00?w=800',
        agencyLogo: 'https://cdn-icons-png.flaticon.com/512/3135/3135715.png',
        agencyName: 'عقارات النخبة',
        isFeatured: false,
      ),
      PropertyModel(
        id: '2',
        name: 'فيلا مودرن بحديقة خاصة',
        address: 'الشيخ زايد، 6 أكتوبر',
        location: 'الجيزة',
        price: 8500000,
        propertyType: 'فيلا',
        listingType: 'بيع',
        bedrooms: 5,
        bathrooms: 4,
        area: 450,
        imageUrl:
            'https://images.unsplash.com/photo-1613490493576-7fde63acd811?w=800',
        agencyLogo: 'https://cdn-icons-png.flaticon.com/512/3135/3135715.png',
        agencyName: 'الرائد العقاري',
        isFeatured: true,
      ),
      PropertyModel(
        id: '2',
        name: 'فيلا مودرن بحديقة خاصة',
        address: 'الشيخ زايد، 6 أكتوبر',
        location: 'الجيزة',
        price: 8500000,
        propertyType: 'فيلا',
        listingType: 'إيجار',
        bedrooms: 5,
        bathrooms: 4,
        area: 450,
        imageUrl:
            'https://images.unsplash.com/photo-1613490493576-7fde63acd811?w=800',
        agencyLogo: 'https://cdn-icons-png.flaticon.com/512/3135/3135715.png',
        agencyName: 'الرائد العقاري',
        isFeatured: true,
      ),
      PropertyModel(
        id: '2',
        name: 'فيلا مودرن بحديقة خاصة',
        address: 'الشيخ زايد، 6 أكتوبر',
        location: 'الجيزة',
        price: 8500000,
        propertyType: 'فيلا',
        listingType: 'بيع',
        bedrooms: 5,
        bathrooms: 4,
        area: 450,
        imageUrl:
            'https://images.unsplash.com/photo-1613490493576-7fde63acd811?w=800',
        agencyLogo: 'https://cdn-icons-png.flaticon.com/512/3135/3135715.png',
        agencyName: 'الرائد العقاري',
        isFeatured: true,
      ),
      PropertyModel(
        id: '2',
        name: 'فيلا مودرن بحديقة خاصة',
        address: 'الشيخ زايد، 6 أكتوبر',
        location: 'الجيزة',
        price: 8500000,
        propertyType: 'فيلا',
        listingType: 'إيجار',
        bedrooms: 5,
        bathrooms: 4,
        area: 450,
        imageUrl:
            'https://images.unsplash.com/photo-1613490493576-7fde63acd811?w=800',
        agencyLogo: 'https://cdn-icons-png.flaticon.com/512/3135/3135715.png',
        agencyName: 'الرائد العقاري',
        isFeatured: true,
      ),
      PropertyModel(
        id: '2',
        name: 'فيلا مودرن بحديقة خاصة',
        address: 'الشيخ زايد، 6 أكتوبر',
        location: 'الجيزة',
        price: 8500000,
        propertyType: 'فيلا',
        listingType: 'بيع',
        bedrooms: 5,
        bathrooms: 4,
        area: 450,
        imageUrl:
            'https://images.unsplash.com/photo-1613490493576-7fde63acd811?w=800',
        agencyLogo: 'https://cdn-icons-png.flaticon.com/512/3135/3135715.png',
        agencyName: 'الرائد العقاري',
        isFeatured: true,
      ),
      PropertyModel(
        id: '2',
        name: 'فيلا مودرن بحديقة خاصة',
        address: 'الشيخ زايد، 6 أكتوبر',
        location: 'الجيزة',
        price: 8500000,
        propertyType: 'فيلا',
        listingType: 'بيع',
        bedrooms: 5,
        bathrooms: 4,
        area: 450,
        imageUrl:
            'https://images.unsplash.com/photo-1613490493576-7fde63acd811?w=800',
        agencyLogo: 'https://cdn-icons-png.flaticon.com/512/3135/3135715.png',
        agencyName: 'الرائد العقاري',
        isFeatured: true,
      ),
      PropertyModel(
        id: '2',
        name: 'فيلا مودرن بحديقة خاصة',
        address: 'الشيخ زايد، 6 أكتوبر',
        location: 'الجيزة',
        price: 8500000,
        propertyType: 'فيلا',
        listingType: 'بيع',
        bedrooms: 5,
        bathrooms: 4,
        area: 450,
        imageUrl:
            'https://images.unsplash.com/photo-1613490493576-7fde63acd811?w=800',
        agencyLogo: 'https://cdn-icons-png.flaticon.com/512/3135/3135715.png',
        agencyName: 'الرائد العقاري',
        isFeatured: true,
      ),
      PropertyModel(
        id: '2',
        name: 'فيلا مودرن بحديقة خاصة',
        address: 'الشيخ زايد، 6 أكتوبر',
        location: 'الجيزة',
        price: 8500000,
        propertyType: 'فيلا',
        listingType: 'بيع',
        bedrooms: 5,
        bathrooms: 4,
        area: 450,
        imageUrl:
            'https://images.unsplash.com/photo-1613490493576-7fde63acd811?w=800',
        agencyLogo: 'https://cdn-icons-png.flaticon.com/512/3135/3135715.png',
        agencyName: 'الرائد العقاري',
        isFeatured: true,
      ),
      PropertyModel(
        id: '3',
        name: 'شقة للإيجار في المعادي',
        address: 'المعادي، القاهرة',
        location: 'القاهرة',
        price: 12000,
        propertyType: 'شقة',
        listingType: 'إيجار',
        bedrooms: 2,
        bathrooms: 2,
        area: 140,
        imageUrl:
            'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=800',
        agencyLogo: 'https://cdn-icons-png.flaticon.com/512/3135/3135715.png',
        agencyName: 'عقارات المدينة',
      ),
      PropertyModel(
        id: '6',
        name: 'محل تجاري في موقع حيوي',
        address: 'شارع فيصل، الجيزة',
        location: 'الجيزة',
        price: 2500000,
        propertyType: 'محل',
        listingType: 'بيع',
        bedrooms: 0,
        bathrooms: 1,
        area: 80,
        imageUrl:
            'https://images.unsplash.com/photo-1441986300917-64674bd600d8?w=800',
        agencyLogo: 'https://cdn-icons-png.flaticon.com/512/3135/3135715.png',
        agencyName: 'التجاري العقاري',
        isFeatured: true,
      ),
      PropertyModel(
        id: '7',
        name: 'محل واجهة زجاجية بمول تجاري',
        address: 'مول العرب، 6 أكتوبر',
        location: 'الجيزة',
        price: 3200000,
        propertyType: 'محل',
        listingType: 'بيع',
        bedrooms: 0,
        bathrooms: 1,
        area: 100,
        imageUrl:
            'https://images.unsplash.com/photo-1555529669-e69e7aa0ba9a?w=800',
        agencyLogo: 'https://cdn-icons-png.flaticon.com/512/3135/3135715.png',
        agencyName: 'المول العقاري',
        isFeatured: false,
      ),

      PropertyModel(
        id: '9',
        name: 'محل تجاري بمدخلين',
        address: 'مدينة نصر، القاهرة',
        location: 'القاهرة',
        price: 2800000,
        propertyType: 'محل',
        listingType: 'بيع',
        bedrooms: 0,
        bathrooms: 2,
        area: 120,
        imageUrl:
            'https://images.unsplash.com/photo-1567958451986-2de427a4a0be?w=800',
        agencyLogo: 'https://cdn-icons-png.flaticon.com/512/3135/3135715.png',
        agencyName: 'نصر العقارية',
        isFeatured: false,
      ),
      PropertyModel(
        id: '8',
        name: 'محل على شارع رئيسي',
        address: 'شارع الهرم، الجيزة',
        location: 'الجيزة',
        price: 1800000,
        propertyType: 'محل',
        listingType: 'إيجار',
        bedrooms: 0,
        bathrooms: 1,
        area: 60,
        imageUrl:
            'https://images.unsplash.com/photo-1604719312566-8912e9227c6a?w=800',
        agencyLogo: 'https://cdn-icons-png.flaticon.com/512/3135/3135715.png',
        agencyName: 'الهرم العقاري',
        isFeatured: true,
      ),

      PropertyModel(
        id: '4',
        name: 'شاليه على البحر مباشرة',
        address: 'الساحل الشمالي',
        location: 'مطروح',
        price: 4200000,
        propertyType: 'شاليه',
        listingType: 'بيع',
        bedrooms: 3,
        bathrooms: 2,
        area: 160,
        imageUrl:
            'https://images.unsplash.com/photo-1499793983690-e29da59ef1c2?w=800',
        agencyLogo: 'https://cdn-icons-png.flaticon.com/512/3135/3135715.png',
        agencyName: 'عقارات الساحل',
        isFeatured: true,
      ),
      PropertyModel(
        id: '5',
        name: 'دوبلكس في كمبوند راقي',
        address: 'مدينتي، القاهرة الجديدة',
        location: 'القاهرة',
        price: 5800000,
        propertyType: 'شقة',
        listingType: 'بيع',
        bedrooms: 4,
        bathrooms: 3,
        area: 280,
        imageUrl:
            'https://images.unsplash.com/photo-1512917774080-9991f1c4c750?w=800',
        agencyLogo: 'https://cdn-icons-png.flaticon.com/512/3135/3135715.png',
        agencyName: 'عقارات الشرق',
      ),
      PropertyModel(
        id: '6',
        name: 'فيلا بمسبح خاص',
        address: 'كمبوند بالم هيلز، 6 أكتوبر',
        location: 'الجيزة',
        price: 12000000,
        propertyType: 'فيلا',
        listingType: 'بيع',
        bedrooms: 6,
        bathrooms: 5,
        area: 600,
        imageUrl:
            'https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?w=800',
        agencyLogo: 'https://cdn-icons-png.flaticon.com/512/3135/3135715.png',
        agencyName: 'عقارات الغرب',
        isFeatured: true,
      ),
      PropertyModel(
        id: '7',
        name: 'استوديو مفروش للإيجار',
        address: 'وسط البلد، القاهرة',
        location: 'القاهرة',
        price: 6500,
        propertyType: 'شقة',
        listingType: 'إيجار',
        bedrooms: 1,
        bathrooms: 1,
        area: 60,
        imageUrl:
            'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?w=800',
        agencyLogo: 'https://cdn-icons-png.flaticon.com/512/3135/3135715.png',
        agencyName: 'عقارات المركز',
      ),
      PropertyModel(
        id: '8',
        name: 'بنتهاوس بإطلالة بانورامية',
        address: 'الرحاب، القاهرة الجديدة',
        location: 'القاهرة',
        price: 7500000,
        propertyType: 'شقة',
        listingType: 'بيع',
        bedrooms: 4,
        bathrooms: 3,
        area: 320,
        imageUrl:
            'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?w=800',
        agencyLogo: 'https://cdn-icons-png.flaticon.com/512/3135/3135715.png',
        agencyName: 'عقارات الرحاب',
        isFeatured: true,
      ),
    ];
  }

  static List<ProjectModel> getProjects() {
    return [
      ProjectModel(
        id: '1',
        name: 'كمبوند الماسة',
        location: 'التجمع الخامس',
        developerName: 'شركة الماسة للتطوير',
        developerLogo:
            'https://cdn-icons-png.flaticon.com/512/3135/3135789.png',
        startingPrice: 2500000,
        imageUrl:
            'https://images.unsplash.com/photo-1545324418-cc1a3fa10c00?w=800',
        isFeatured: true,
        badge: 'مميز',
      ),
      ProjectModel(
        id: '2',
        name: 'مشروع النخيل الساحلي',
        location: 'الساحل الشمالي',
        developerName: 'النخيل للاستثمار',
        developerLogo:
            'https://cdn-icons-png.flaticon.com/512/3135/3135789.png',
        startingPrice: 3200000,
        imageUrl:
            'https://images.unsplash.com/photo-1499793983690-e29da59ef1c2?w=800',
        isFeatured: true,
        badge: 'مميز',
      ),
      ProjectModel(
        id: '3',
        name: 'تاون هاوس الياسمين',
        location: 'الشيخ زايد',
        developerName: 'مجموعة الياسمين',
        developerLogo:
            'https://cdn-icons-png.flaticon.com/512/3135/3135789.png',
        startingPrice: 4800000,
        imageUrl:
            'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?w=800',
        badge: 'مميز',
      ),
      ProjectModel(
        id: '4',
        name: 'كمبوند الفردوس',
        location: 'العين السخنة',
        developerName: 'الفردوس للتنمية',
        developerLogo:
            'https://cdn-icons-png.flaticon.com/512/3135/3135789.png',
        startingPrice: 2800000,
        imageUrl:
            'https://images.unsplash.com/photo-1582268611958-ebfd161ef9cf?w=800',
        isFeatured: true,
        badge: 'مميز',
      ),
      ProjectModel(
        id: '5',
        name: 'مشروع الزهور',
        location: 'مدينة نصر',
        developerName: 'الزهور العقارية',
        developerLogo:
            'https://cdn-icons-png.flaticon.com/512/3135/3135789.png',
        startingPrice: 3500000,
        imageUrl:
            'https://images.unsplash.com/photo-1499793983690-e29da59ef1c2?w=800',
      ),
    ];
  }

  static List<CityModel> getCities() {
    return [
      CityModel(
        id: '1',
        name: 'القاهرة',
        imageUrl:
            'https://images.unsplash.com/photo-1572252009286-268acec5ca0a?w=800',
        projectCount: 245,
        rentPropertiesCount: 1250,
        salePropertiesCount: 890,
        compoundsCount: 45,
      ),
      CityModel(
        id: '2',
        name: 'الإسكندرية',
        imageUrl:
            'https://images.unsplash.com/photo-1553913861-c0fddf2619ee?w=800',
        projectCount: 128,
        rentPropertiesCount: 680,
        salePropertiesCount: 520,
        compoundsCount: 28,
      ),
      CityModel(
        id: '3',
        name: 'الساحل الشمالي',
        imageUrl:
            'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=800',
        projectCount: 89,
        rentPropertiesCount: 340,
        salePropertiesCount: 780,
        compoundsCount: 67,
      ),
      CityModel(
        id: '4',
        name: 'الغردقة',
        imageUrl:
            'https://images.unsplash.com/photo-1559827260-dc66d52bef19?w=800',
        projectCount: 67,
        rentPropertiesCount: 280,
        salePropertiesCount: 420,
        compoundsCount: 15,
      ),
      CityModel(
        id: '5',
        name: 'شرم الشيخ',
        imageUrl:
            'https://images.unsplash.com/photo-1583209814683-c6c6e8e3e3c5?w=800',
        projectCount: 54,
        rentPropertiesCount: 190,
        salePropertiesCount: 310,
        compoundsCount: 12,
      ),
    ];
  }

  static List<NewsModel> getNews() {
    return [
      NewsModel(
        id: '1',
        title: 'ارتفاع أسعار العقارات في القاهرة الجديدة بنسبة 15%',
        description:
            'شهدت منطقة القاهرة الجديدة ارتفاعاً ملحوظاً في أسعار العقارات خلال الربع الأول من العام',
        imageUrl:
            'https://images.unsplash.com/photo-1560518883-ce09059eeffa?w=800',
        publishDate: DateTime.now().subtract(const Duration(days: 2)),
        category: 'أخبار السوق',
      ),
      NewsModel(
        id: '2',
        title: 'إطلاق 5 مشاريع جديدة في الساحل الشمالي',
        description:
            'تستعد كبرى شركات التطوير العقاري لإطلاق مشاريع جديدة على الساحل الشمالي',
        imageUrl:
            'https://images.unsplash.com/photo-1512917774080-9991f1c4c750?w=800',
        publishDate: DateTime.now().subtract(const Duration(days: 5)),
        category: 'مشاريع جديدة',
      ),
      NewsModel(
        id: '3',
        title: 'نصائح للاستثمار العقاري الناجح في 2024',
        description: 'دليل شامل للمستثمرين الجدد في سوق العقارات المصري',
        imageUrl:
            'https://images.unsplash.com/photo-1454165804606-c3d57bc86b40?w=800',
        publishDate: DateTime.now().subtract(const Duration(days: 7)),
        category: 'نصائح',
      ),
      NewsModel(
        id: '4',
        title: 'تسهيلات جديدة في التمويل العقاري',
        description:
            'البنوك المصرية تعلن عن تسهيلات جديدة في برامج التمويل العقاري',
        imageUrl:
            'https://images.unsplash.com/photo-1450101499163-c8848c66ca85?w=800',
        publishDate: DateTime.now().subtract(const Duration(days: 10)),
        category: 'تمويل',
      ),
    ];
  }

  static List<String> getBannerImages() {
    return [
      'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?w=1200',
      'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?w=1200',
      'https://images.unsplash.com/photo-1600566753190-17f0baa2a6c3?w=1200',
      'https://images.unsplash.com/photo-1600047509807-ba8f99d2cdde?w=1200',
    ];
  }
}
