// import 'package:flutter/material.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import 'package:amtalek_new/core/utils/theme/app_colors.dart';
// import 'package:amtalek_new/core/utils/constant/styles_manger.dart';
// import 'package:amtalek_new/core/utils/constant/font_manger.dart';
// import 'package:amtalek_new/core/models/property_card_model.dart';

// import '../../data/dummy_data.dart';
// import '../../data/models/property_model.dart';
// import '../widgets/banner_carousel.dart';
// import '../widgets/property_card_new.dart';
// import '../widgets/section_header.dart';

// class SearchPropertiesPage extends StatefulWidget {
//   const SearchPropertiesPage({super.key});

//   @override
//   State<SearchPropertiesPage> createState() => _SearchPropertiesPageState();
// }

// class _SearchPropertiesPageState extends State<SearchPropertiesPage> {
//   late final List<PropertyModel> _apartments;
//   late final List<PropertyModel> _rentProperties;
//   late final List<PropertyModel> _commercialProperties;
//   late final List<String> _bannerImages;

//   @override
//   void initState() {
//     super.initState();
//     final properties = DummyData.getProperties();
//     _apartments = properties
//         .where((p) => p.propertyType == 'شقة')
//         .toList();
//     _rentProperties = properties
//         .where((p) => p.listingType == 'إيجار')
//         .toList();
//     _commercialProperties = properties
//         .where((p) => p.propertyType == 'محل')
//         .toList();
//     _bannerImages = DummyData.getBannerImages();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         elevation: 0,
//         centerTitle: true,
//         iconTheme: const IconThemeData(color: AppColors.textPrimary),
//         title: Text(
//           'ابحث عن عقارك',
//           style: getBoldStyle(
//             fontFamily: FontConstant.cairo,
//             fontSize: FontSize.size16,
//             color: AppColors.textPrimary,
//           ),
//         ),
//       ),
//       body: Stack(
//         children: [
//           Positioned.fill(
//             child: SingleChildScrollView(
//               padding: const EdgeInsets.only(bottom: 120),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   _buildSearchHeader(),
//                   const SizedBox(height: 8),
//                   _buildQuickFilterIconsRow(),
//                   const SizedBox(height: 12),

//                   // Banner Section
//                   BannerCarousel(bannerImages: _bannerImages),
//                   const SizedBox(height: 12),

//                   // Apartments Section
//                   const SectionHeader(
//                     title: 'شقق مختارة لك',
//                     subtitle: 'أفضل الشقق المناسبة لاحتياجاتك',
//                   ),
//                   _buildHorizontalPropertiesList(_apartments),
//                   const SizedBox(height: 16),

//                   // Rent Section
//                   const SectionHeader(
//                     title: 'عقارات للإيجار',
//                     subtitle: 'وحدات جاهزة للسكن فوراً',
//                   ),
//                   _buildHorizontalPropertiesList(_rentProperties),
//                   const SizedBox(height: 16),

//                   // Commercial Section
//                   const SectionHeader(
//                     title: 'عقارات تجارية',
//                     subtitle: 'محلات ومكاتب لمشاريعك التجارية',
//                   ),
//                   _buildHorizontalPropertiesList(_commercialProperties),
//                   const SizedBox(height: 24),
//                 ],
//               ),
//             ),
//           ),

//           // Bottom Filter Button
//           Positioned(
//             left: 0,
//             right: 0,
//             bottom: 16,
//             child: SafeArea(
//               top: false,
//               child: _buildBottomFilterButton(),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildSearchHeader() {
//     return Padding(
//       padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             'ابحث عن عقار مثالي',
//             style: getBoldStyle(
//               fontFamily: FontConstant.cairo,
//               fontSize: FontSize.size18,
//               color: AppColors.textPrimary,
//             ),
//           ),
//           const SizedBox(height: 4),
//           Text(
//             'استكشف أفضل الشقق والوحدات في مختلف المدن المصرية',
//             style: getRegularStyle(
//               fontFamily: FontConstant.cairo,
//               fontSize: FontSize.size12,
//               color: AppColors.textLight70,
//             ),
//           ),
//           const SizedBox(height: 12),
//           _buildSearchField(),
//         ],
//       ),
//     );
//   }

//   Widget _buildSearchField() {
//     return Container(
//       height: 50,
//       decoration: BoxDecoration(
//         color: AppColors.white,
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withValues(alpha: 0.06),
//             blurRadius: 10,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: const TextField(
//         textAlign: TextAlign.right,
//         decoration: InputDecoration(
//           prefixIcon: Icon(
//             Icons.search,
//             color: AppColors.grey,
//           ),
//           hintText: 'ابحث عن مدينة، كمبوند، أو كود عقار...',
//           border: InputBorder.none,
//           contentPadding: EdgeInsets.symmetric(
//             horizontal: 16,
//             vertical: 12,
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildQuickFilterIconsRow() {
//     final filters = [
//       {
//         'icon': FontAwesomeIcons.locationDot,
//         'label': 'الموقع',
//       },
//       {
//         'icon': FontAwesomeIcons.building,
//         'label': 'نوع العقار',
//       },
//       {
//         'icon': FontAwesomeIcons.bullseye,
//         'label': 'الغرض',
//       },
//       {
//         'icon': FontAwesomeIcons.coins,
//         'label': 'الميزانية',
//       },
//       {
//         'icon': FontAwesomeIcons.rulerCombined,
//         'label': 'المساحة',
//       },
//       {
//         'icon': FontAwesomeIcons.arrowDownWideShort,
//         'label': 'الترتيب',
//       },
//     ];

//     return SizedBox(
//       height: 60,
//       child: ListView.separated(
//         padding: const EdgeInsets.symmetric(horizontal: 16),
//         scrollDirection: Axis.horizontal,
//         itemCount: filters.length,
//         separatorBuilder: (_, __) => const SizedBox(width: 8),
//         itemBuilder: (context, index) {
//           final item = filters[index];
//           return _buildFilterIconChip(
//             item['icon'] as IconData,
//             item['label'] as String,
//           );
//         },
//       ),
//     );
//   }

//   Widget _buildFilterIconChip(IconData icon, String label) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//       decoration: BoxDecoration(
//         color: AppColors.white,
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(
//           color: AppColors.borderColor.withValues(alpha: 0.6),
//           width: 1,
//         ),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withValues(alpha: 0.04),
//             blurRadius: 6,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           FaIcon(icon, size: 14, color: AppColors.primary),
//           const SizedBox(width: 6),
//           Text(
//             label,
//             style: getMediumStyle(
//               fontFamily: FontConstant.cairo,
//               fontSize: FontSize.size11,
//               color: AppColors.textPrimary,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildHorizontalPropertiesList(List<PropertyModel> properties) {
//     if (properties.isEmpty) {
//       return const SizedBox.shrink();
//     }

//     return SizedBox(
//       height: 330,
//       child: ListView.separated(
//         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//         scrollDirection: Axis.horizontal,
//         itemCount: properties.length,
//         separatorBuilder: (_, __) => const SizedBox(width: 12),
//         itemBuilder: (context, index) {
//           final property = properties[index];
//           return PropertyCardNew(
//             property: PropertyCardModel.fromPropertyModel(property),
//           );
//         },
//       ),
//     );
//   }

//   Widget _buildBottomFilterButton() {
//     return Center(
//       child: GestureDetector(
//         onTap: _openFilterSheet,
//         child: Container(
//           padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               colors: [
//                 AppColors.primary,
//                 AppColors.primary.withValues(alpha: 0.85),
//               ],
//             ),
//             borderRadius: BorderRadius.circular(24),
//             boxShadow: [
//               BoxShadow(
//                 color: AppColors.primary.withValues(alpha: 0.35),
//                 blurRadius: 16,
//                 offset: const Offset(0, 6),
//               ),
//             ],
//           ),
//           child: Row(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               const FaIcon(
//                 FontAwesomeIcons.sliders,
//                 color: Colors.white,
//                 size: 16,
//               ),
//               const SizedBox(width: 8),
//               Text(
//                 'تصفية و ترتيب النتائج',
//                 style: getBoldStyle(
//                   fontFamily: FontConstant.cairo,
//                   fontSize: FontSize.size13,
//                   color: AppColors.white,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   void _openFilterSheet() {
//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       backgroundColor: AppColors.white,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
//       ),
//       builder: (context) {
//         return FractionallySizedBox(
//           heightFactor: 0.9,
//           child: Column(
//             children: [
//               Padding(
//                 padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
//                 child: Row(
//                   children: [
//                     Container(
//                       padding: const EdgeInsets.all(8),
//                       decoration: BoxDecoration(
//                         color: AppColors.primary.withValues(alpha: 0.08),
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       child: const FaIcon(
//                         FontAwesomeIcons.sliders,
//                         size: 16,
//                         color: AppColors.primary,
//                       ),
//                     ),
//                     const SizedBox(width: 10),
//                     Text(
//                       'فلترة و ترتيب النتائج',
//                       style: getBoldStyle(
//                         fontFamily: FontConstant.cairo,
//                         fontSize: FontSize.size15,
//                         color: AppColors.textPrimary,
//                       ),
//                     ),
//                     const Spacer(),
//                     TextButton(
//                       onPressed: () {},
//                       child: Text(
//                         'إعادة تعيين',
//                         style: getRegularStyle(
//                           fontFamily: FontConstant.cairo,
//                           fontSize: FontSize.size12,
//                           color: AppColors.primary,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               const SizedBox(height: 4),
//               Expanded(
//                 child: SingleChildScrollView(
//                   padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       _buildFilterGroup(
//                         title: 'الموقع',
//                         icon: FontAwesomeIcons.locationDot,
//                         options: DummyData
//                             .getCities()
//                             .map((c) => c.name)
//                             .take(6)
//                             .toList(),
//                       ),
//                       const SizedBox(height: 16),
//                       _buildFilterGroup(
//                         title: 'نوع العقار',
//                         icon: FontAwesomeIcons.building,
//                         options: const [
//                           'شقة',
//                           'فيلا',
//                           'شاليه',
//                           'محل',
//                           'أرض',
//                           'استوديو',
//                         ],
//                       ),
//                       const SizedBox(height: 16),
//                       _buildFilterGroup(
//                         title: 'الغرض',
//                         icon: FontAwesomeIcons.bullseye,
//                         options: const [
//                           'سكني',
//                           'تجاري',
//                           'إداري',
//                           'سكني / تجاري',
//                         ],
//                       ),
//                       const SizedBox(height: 16),
//                       _buildFilterGroup(
//                         title: 'حالة العقار',
//                         icon: FontAwesomeIcons.layerGroup,
//                         options: const [
//                           'تحت الإنشاء',
//                           'جاهز للسكن',
//                           'قيد التسليم',
//                         ],
//                       ),
//                       const SizedBox(height: 16),
//                       _buildFilterGroup(
//                         title: 'العملة',
//                         icon: FontAwesomeIcons.coins,
//                         options: const [
//                           'جنيه مصري',
//                           'دولار أمريكي',
//                           'ريال سعودي',
//                         ],
//                       ),
//                       const SizedBox(height: 16),
//                       _buildFilterGroup(
//                         title: 'ترتيب النتائج',
//                         icon: FontAwesomeIcons.arrowDownWideShort,
//                         options: const [
//                           'الأحدث',
//                           'الأقل سعراً',
//                           'الأعلى سعراً',
//                           'الأقرب للموقع',
//                           'الأكثر مشاهدة',
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//               SafeArea(
//                 top: false,
//                 child: Padding(
//                   padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
//                   child: SizedBox(
//                     width: double.infinity,
//                     child: ElevatedButton(
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: AppColors.primary,
//                         padding: const EdgeInsets.symmetric(vertical: 14),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(16),
//                         ),
//                         elevation: 4,
//                       ),
//                       onPressed: () {
//                         Navigator.pop(context);
//                       },
//                       child: Text(
//                         'عرض النتائج',
//                         style: getBoldStyle(
//                           fontFamily: FontConstant.cairo,
//                           fontSize: FontSize.size14,
//                           color: AppColors.white,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }

//   Widget _buildFilterGroup({
//     required String title,
//     required IconData icon,
//     required List<String> options,
//   }) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           children: [
//             Container(
//               padding: const EdgeInsets.all(8),
//               decoration: BoxDecoration(
//                 color: AppColors.primary.withValues(alpha: 0.06),
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               child: FaIcon(
//                 icon,
//                 size: 14,
//                 color: AppColors.primary,
//               ),
//             ),
//             const SizedBox(width: 8),
//             Text(
//               title,
//               style: getBoldStyle(
//                 fontFamily: FontConstant.cairo,
//                 fontSize: FontSize.size14,
//                 color: AppColors.textPrimary,
//               ),
//             ),
//           ],
//         ),
//         const SizedBox(height: 8),
//         Wrap(
//           spacing: 8,
//           runSpacing: 8,
//           children: options.map(_buildFilterChip).toList(),
//         ),
//       ],
//     );
//   }

//   Widget _buildFilterChip(String label) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//       decoration: BoxDecoration(
//         color: AppColors.scaffoldBackground,
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(
//           color: AppColors.borderColor.withValues(alpha: 0.7),
//           width: 1,
//         ),
//       ),
//       child: Text(
//         label,
//         style: getRegularStyle(
//           fontFamily: FontConstant.cairo,
//           fontSize: FontSize.size11,
//           color: AppColors.textPrimary,
//         ),
//       ),
//     );
//   }
// }
