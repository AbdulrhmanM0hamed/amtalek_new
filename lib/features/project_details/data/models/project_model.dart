class ProjectModel {
  final String id;
  final String name;
  final String address;
  final String location;
  final double startingPrice;
  final double resalePrice;
  final String currency;
  final String status; // 'completed', 'under_construction', 'upcoming'
  final double greenSpacePercentage;
  final double totalArea;
  final List<String> images;
  final String description;
  final ProjectDeveloper developer;
  final List<InstallmentPlan> installmentPlans;
  final List<ProjectFeature> features;
  final List<ProjectDetail> details;
  final String? mapUrl;
  final String? engineeringPlanUrl;
  final List<ProjectProperty> properties;

  ProjectModel({
    required this.id,
    required this.name,
    required this.address,
    required this.location,
    required this.startingPrice,
    required this.resalePrice,
    required this.currency,
    required this.status,
    required this.greenSpacePercentage,
    required this.totalArea,
    required this.images,
    required this.description,
    required this.developer,
    required this.installmentPlans,
    required this.features,
    required this.details,
    this.mapUrl,
    this.engineeringPlanUrl,
    required this.properties,
  });

  // Dummy data factory
  factory ProjectModel.dummy() {
    return ProjectModel(
      id: '1',
      name: 'كمبوند الماسة الخضراء',
      address: 'التجمع الخامس، القاهرة الجديدة',
      location: 'القاهرة، مصر',
      startingPrice: 2500000,
      resalePrice: 3200000,
      currency: 'ج.م',
      status: 'under_construction',
      greenSpacePercentage: 75,
      totalArea: 150000,
      images: [
        'https://newdashboard.amtalek.com/public/images/properties/691466eb7619f_1762944747.png',
        'https://newdashboard.amtalek.com/public/images/properties/691466eb84028_1762944747.png',
        'https://newdashboard.amtalek.com/public/images/properties/691466eb84fc9_1762944747.png',
        'https://newdashboard.amtalek.com/public/images/properties/691466eb7619f_1762944747.png',
      ],
      description:
          'كمبوند الماسة الخضراء هو مشروع سكني فاخر يقع في قلب التجمع الخامس، يمتد على مساحة 150 فدان. يتميز المشروع بتصميم معماري عصري يجمع بين الفخامة والراحة، مع توفير 75% مساحات خضراء ومرافق ترفيهية متكاملة.\n\nيضم المشروع مجموعة متنوعة من الوحدات السكنية تشمل شقق وفيلات بمساحات مختلفة تناسب جميع الاحتياجات. كما يوفر المشروع خدمات أمنية على مدار الساعة، نادي رياضي، حمامات سباحة، مناطق لعب للأطفال، ومول تجاري متكامل.\n\nالموقع الاستراتيجي للمشروع يوفر سهولة الوصول إلى أهم المناطق الحيوية في القاهرة الجديدة، مع قربه من الجامعة الأمريكية، مطار القاهرة الدولي، والطريق الدائري.',
      developer: ProjectDeveloper(
        id: '1',
        name: 'شركة الماسة للتطوير العقاري',
        logo:
            'https://newdashboard.amtalek.com/public/images/properties/691466eb84028_1762944747.png',
        description: 'شركة رائدة في مجال التطوير العقاري منذ 1995',
        phone: '+20 123 456 7890',
        email: 'info@almasa-developments.com',
        whatsapp: '+20 123 456 7890',
      ),
      installmentPlans: [
        InstallmentPlan(
          id: '1',
          downPaymentPercentage: 10,
          installmentYears: 7,
          monthlyInstallment: 35000,
          title: 'خطة التقسيط الأساسية',
          description: 'دفعة مقدمة 10% والباقي على 7 سنوات',
        ),
        InstallmentPlan(
          id: '2',
          downPaymentPercentage: 15,
          installmentYears: 8,
          monthlyInstallment: 30000,
          title: 'خطة التقسيط المريحة',
          description: 'دفعة مقدمة 15% والباقي على 8 سنوات',
        ),
        InstallmentPlan(
          id: '3',
          downPaymentPercentage: 20,
          installmentYears: 10,
          monthlyInstallment: 25000,
          title: 'خطة التقسيط الممتدة',
          description: 'دفعة مقدمة 20% والباقي على 10 سنوات',
        ),
      ],
      features: [
        ProjectFeature(icon: 'security', title: 'أمن وحراسة 24/7'),
        ProjectFeature(icon: 'pool', title: 'حمامات سباحة'),
        ProjectFeature(icon: 'gym', title: 'نادي رياضي'),
        ProjectFeature(icon: 'parking', title: 'جراجات خاصة'),
        ProjectFeature(icon: 'garden', title: 'حدائق ومساحات خضراء'),
        ProjectFeature(icon: 'playground', title: 'ملاعب للأطفال'),
        ProjectFeature(icon: 'mall', title: 'مول تجاري'),
        ProjectFeature(icon: 'mosque', title: 'مسجد'),
        ProjectFeature(icon: 'school', title: 'مدارس دولية'),
        ProjectFeature(icon: 'medical', title: 'عيادات طبية'),
      ],
      details: [
        ProjectDetail(
          icon: 'status',
          title: 'حالة المشروع',
          value: 'تحت الإنشاء',
        ),
        ProjectDetail(
          icon: 'delivery',
          title: 'موعد التسليم',
          value: '2026',
        ),
        ProjectDetail(
          icon: 'units',
          title: 'عدد الوحدات',
          value: '850 وحدة',
        ),
        ProjectDetail(
          icon: 'green',
          title: 'المساحة الخضراء',
          value: '75%',
        ),
        ProjectDetail(
          icon: 'area',
          title: 'المساحة الكلية',
          value: '150 فدان',
        ),
        ProjectDetail(
          icon: 'buildings',
          title: 'عدد المباني',
          value: '45 مبنى',
        ),
      ],
      mapUrl: 'https://maps.google.com',
      engineeringPlanUrl: 'https://example.com/plan.pdf',
      properties: [
        ProjectProperty(
          id: '1',
          name: 'شقة 150 متر - الماسة الخضراء',
          price: 2500000,
          area: 150,
          bedrooms: 3,
          bathrooms: 2,
          imageUrl:
              'https://newdashboard.amtalek.com/public/images/properties/691466eb7619f_1762944747.png',
        ),
        ProjectProperty(
          id: '2',
          name: 'فيلا 300 متر - الماسة الخضراء',
          price: 5000000,
          area: 300,
          bedrooms: 5,
          bathrooms: 4,
          imageUrl:
              'https://newdashboard.amtalek.com/public/images/properties/691466eb84028_1762944747.png',
        ),
        ProjectProperty(
          id: '3',
          name: 'دوبلكس 200 متر - الماسة الخضراء',
          price: 3500000,
          area: 200,
          bedrooms: 4,
          bathrooms: 3,
          imageUrl:
              'https://newdashboard.amtalek.com/public/images/properties/691466eb84fc9_1762944747.png',
        ),
      ],
    );
  }
}

class ProjectDeveloper {
  final String id;
  final String name;
  final String logo;
  final String description;
  final String phone;
  final String email;
  final String whatsapp;

  ProjectDeveloper({
    required this.id,
    required this.name,
    required this.logo,
    required this.description,
    required this.phone,
    required this.email,
    required this.whatsapp,
  });
}

class InstallmentPlan {
  final String id;
  final double downPaymentPercentage;
  final int installmentYears;
  final double monthlyInstallment;
  final String title;
  final String description;

  InstallmentPlan({
    required this.id,
    required this.downPaymentPercentage,
    required this.installmentYears,
    required this.monthlyInstallment,
    required this.title,
    required this.description,
  });
}

class ProjectFeature {
  final String icon;
  final String title;

  ProjectFeature({
    required this.icon,
    required this.title,
  });
}

class ProjectDetail {
  final String icon;
  final String title;
  final String value;

  ProjectDetail({
    required this.icon,
    required this.title,
    required this.value,
  });
}

class ProjectProperty {
  final String id;
  final String name;
  final double price;
  final double area;
  final int bedrooms;
  final int bathrooms;
  final String imageUrl;

  ProjectProperty({
    required this.id,
    required this.name,
    required this.price,
    required this.area,
    required this.bedrooms,
    required this.bathrooms,
    required this.imageUrl,
  });
}
