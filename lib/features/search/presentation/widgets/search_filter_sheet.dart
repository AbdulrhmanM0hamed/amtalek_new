// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import 'package:cached_network_image/cached_network_image.dart';
// import '../../../../core/utils/theme/app_colors.dart';
// import '../../../../core/utils/constant/styles_manger.dart';
// import '../../../../core/utils/constant/font_manger.dart';
// import '../../../../core/utils/animations/custom_progress_indcator.dart';
// import '../../../../generated/app_localizations.dart';
// import '../../data/models/search_filter_models.dart';
// import '../../data/models/search_params.dart';
// import '../cubit/property_search_cubit.dart';
// import '../cubit/property_search_state.dart';

// class SearchFilterSheet extends StatefulWidget {
//   final VoidCallback? onApply;
  
//   const SearchFilterSheet({super.key, this.onApply});

//   @override
//   State<SearchFilterSheet> createState() => _SearchFilterSheetState();
// }

// class _SearchFilterSheetState extends State<SearchFilterSheet> {
//   // Local state for filters before applying
//   int? _selectedPropertyType;
//   int? _selectedCurrency;
//   int? _selectedPurpose;
//   int? _selectedFinishing;
//   int? _selectedRegion;
//   String? _selectedForWhat;
//   double? _minPrice;
//   double? _maxPrice;
//   double? _minArea;
//   double? _maxArea;
//   Map<String, String> _dynamicInputs = {};

//   final TextEditingController _minPriceController = TextEditingController();
//   final TextEditingController _maxPriceController = TextEditingController();
//   final TextEditingController _minAreaController = TextEditingController();
//   final TextEditingController _maxAreaController = TextEditingController();

//   @override
//   void initState() {
//     super.initState();
//     _initFromCurrentState();
//   }

//   void _initFromCurrentState() {
//     final state = context.read<PropertySearchCubit>().state;
//     if (state is PropertySearchLoadedState) {
//       _selectedPropertyType = state.params.propertyType;
//       _selectedCurrency = state.params.currency;
//       _selectedPurpose = state.params.purpose;
//       _selectedFinishing = state.params.finishing;
//       _selectedRegion = state.params.region;
//       _selectedForWhat = state.params.forWhat;
//       _minPrice = state.params.minPrice;
//       _maxPrice = state.params.maxPrice;
//       _minArea = state.params.minArea;
//       _maxArea = state.params.maxArea;
//       _dynamicInputs = Map.from(state.params.dynamicInputs ?? {});

//       if (_minPrice != null) {
//         _minPriceController.text = _minPrice!.toInt().toString();
//       }
//       if (_maxPrice != null) {
//         _maxPriceController.text = _maxPrice!.toInt().toString();
//       }
//       if (_minArea != null) {
//         _minAreaController.text = _minArea!.toInt().toString();
//       }
//       if (_maxArea != null) {
//         _maxAreaController.text = _maxArea!.toInt().toString();
//       }
//     }
//   }

//   @override
//   void dispose() {
//     _minPriceController.dispose();
//     _maxPriceController.dispose();
//     _minAreaController.dispose();
//     _maxAreaController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final l10n = AppLocalizations.of(context)!;

//     return Container(
//       height: MediaQuery.of(context).size.height * 0.9,
//       decoration: const BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
//       ),
//       child: Column(
//         children: [
//           _buildHeader(context, l10n),
//           Expanded(
//             child: BlocBuilder<PropertySearchCubit, PropertySearchState>(
//               builder: (context, state) {
//                 if (state is PropertySearchLoadedState) {
//                   return _buildFiltersContent(context, state, l10n);
//                 }
//                 return const Center(child: CustomProgressIndicator());
//               },
//             ),
//           ),
//           _buildActionButtons(context, l10n),
//         ],
//       ),
//     );
//   }

//   Widget _buildHeader(BuildContext context, AppLocalizations l10n) {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withValues(alpha: 0.05),
//             blurRadius: 10,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Column(
//         children: [
//           Container(
//             width: 40,
//             height: 4,
//             decoration: BoxDecoration(
//               color: Colors.grey[300],
//               borderRadius: BorderRadius.circular(2),
//             ),
//           ),
//           const SizedBox(height: 16),
//           Row(
//             children: [
//               Container(
//                 padding: const EdgeInsets.all(10),
//                 decoration: BoxDecoration(
//                   color: AppColors.primary.withValues(alpha: 0.1),
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: const FaIcon(
//                   FontAwesomeIcons.sliders,
//                   size: 18,
//                   color: AppColors.primary,
//                 ),
//               ),
//               const SizedBox(width: 12),
//               Expanded(
//                 child: Text(
//                   l10n.advanced_filters,
//                   style: getBoldStyle(
//                     fontSize: FontSize.size18,
//                     fontFamily: FontConstant.cairo,
//                     color: AppColors.textPrimary,
//                   ),
//                 ),
//               ),
//               IconButton(
//                 onPressed: () => Navigator.pop(context),
//                 icon: const FaIcon(
//                   FontAwesomeIcons.xmark,
//                   size: 18,
//                   color: AppColors.textLight70,
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildFiltersContent(
//     BuildContext context,
//     PropertySearchLoadedState state,
//     AppLocalizations l10n,
//   ) {
//     return SingleChildScrollView(
//       padding: const EdgeInsets.all(16),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // For What (Sale/Rent)
//           _buildForWhatSection(l10n),
//           const SizedBox(height: 24),

//           // Property Types
//           if (state.propertyTypes.isNotEmpty) ...[
//             _buildPropertyTypesSection(state.propertyTypes, l10n),
//             const SizedBox(height: 24),
//           ],

//           // Purpose
//           if (state.purposes.isNotEmpty) ...[
//             _buildPurposesSection(state.purposes, l10n),
//             const SizedBox(height: 24),
//           ],

//           // Finishing
//           if (state.finishingTypes.isNotEmpty) ...[
//             _buildFinishingSection(state.finishingTypes, l10n),
//             const SizedBox(height: 24),
//           ],

//           // Currency
//           if (state.currencies.isNotEmpty) ...[
//             _buildCurrenciesSection(state.currencies, l10n),
//             const SizedBox(height: 24),
//           ],

//           // Regions
//           if (state.regions.isNotEmpty) ...[
//             _buildRegionsSection(state.regions, l10n),
//             const SizedBox(height: 24),
//           ],

//           // Dynamic Inputs (Bedrooms, Bathrooms, etc.)
//           if (state.dynamicInputs.isNotEmpty) ...[
//             ...state.dynamicInputs.map((input) => Column(
//               children: [
//                 _buildDynamicInputSection(input, l10n),
//                 const SizedBox(height: 24),
//               ],
//             )),
//           ],

//           // Price Range
//           _buildPriceRangeSection(l10n),
//           const SizedBox(height: 24),

//           // Area Range
//           _buildAreaRangeSection(l10n),
//           const SizedBox(height: 100),
//         ],
//       ),
//     );
//   }

//   Widget _buildSectionTitle(String title, IconData icon, {String? iconUrl}) {
//     return Row(
//       children: [
//         if (iconUrl != null && iconUrl.isNotEmpty)
//           CachedNetworkImage(
//             imageUrl: iconUrl,
//             width: 20,
//             height: 20,
//             errorWidget: (_, __, ___) => FaIcon(icon, size: 16, color: AppColors.primary),
//           )
//         else
//           FaIcon(icon, size: 16, color: AppColors.primary),
//         const SizedBox(width: 8),
//         Text(
//           title,
//           style: getBoldStyle(
//             fontSize: FontSize.size14,
//             fontFamily: FontConstant.cairo,
//             color: AppColors.textPrimary,
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildForWhatSection(AppLocalizations l10n) {
//     final options = [
//       {'value': 'for_sale', 'label': l10n.forSale, 'icon': FontAwesomeIcons.handHoldingDollar},
//       {'value': 'for_rent', 'label': l10n.forRent, 'icon': FontAwesomeIcons.key},
//     ];

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         _buildSectionTitle(l10n.listing_type, FontAwesomeIcons.tag),
//         const SizedBox(height: 12),
//         Row(
//           children: options.map((option) {
//             final isSelected = _selectedForWhat == option['value'];
//             return Expanded(
//               child: GestureDetector(
//                 onTap: () {
//                   setState(() {
//                     _selectedForWhat = isSelected ? null : option['value'] as String;
//                   });
//                 },
//                 child: Container(
//                   margin: const EdgeInsets.symmetric(horizontal: 4),
//                   padding: const EdgeInsets.symmetric(vertical: 12),
//                   decoration: BoxDecoration(
//                     color: isSelected ? AppColors.primary : Colors.grey[50],
//                     borderRadius: BorderRadius.circular(12),
//                     border: Border.all(
//                       color: isSelected ? AppColors.primary : Colors.grey[200]!,
//                     ),
//                   ),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       FaIcon(
//                         option['icon'] as IconData,
//                         size: 14,
//                         color: isSelected ? Colors.white : AppColors.textPrimary,
//                       ),
//                       const SizedBox(width: 8),
//                       Text(
//                         option['label'] as String,
//                         style: getMediumStyle(
//                           fontSize: FontSize.size13,
//                           fontFamily: FontConstant.cairo,
//                           color: isSelected ? Colors.white : AppColors.textPrimary,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             );
//           }).toList(),
//         ),
//       ],
//     );
//   }

//   Widget _buildPropertyTypesSection(List<SearchPropertyType> types, AppLocalizations l10n) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         _buildSectionTitle(l10n.property_type, FontAwesomeIcons.building),
//         const SizedBox(height: 12),
//         Wrap(
//           spacing: 8,
//           runSpacing: 8,
//           children: types.map((type) {
//             final isSelected = _selectedPropertyType == type.id;
//             return _buildFilterChip(
//               label: type.title,
//               count: type.count,
//               isSelected: isSelected,
//               iconUrl: type.icon,
//               onTap: () {
//                 setState(() {
//                   _selectedPropertyType = isSelected ? null : type.id;
//                 });
//               },
//             );
//           }).toList(),
//         ),
//       ],
//     );
//   }

//   Widget _buildPurposesSection(List<SearchPurpose> purposes, AppLocalizations l10n) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         _buildSectionTitle(l10n.purpose, FontAwesomeIcons.bullseye),
//         const SizedBox(height: 12),
//         Wrap(
//           spacing: 8,
//           runSpacing: 8,
//           children: purposes.map((purpose) {
//             final isSelected = _selectedPurpose == purpose.id;
//             return _buildFilterChip(
//               label: purpose.title,
//               count: purpose.count,
//               isSelected: isSelected,
//               iconUrl: purpose.icon,
//               onTap: () {
//                 setState(() {
//                   _selectedPurpose = isSelected ? null : purpose.id;
//                 });
//               },
//             );
//           }).toList(),
//         ),
//       ],
//     );
//   }

//   Widget _buildFinishingSection(List<SearchFinishing> finishingTypes, AppLocalizations l10n) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         _buildSectionTitle(l10n.finishing_type, FontAwesomeIcons.paintRoller),
//         const SizedBox(height: 12),
//         Wrap(
//           spacing: 8,
//           runSpacing: 8,
//           children: finishingTypes.map((finishing) {
//             final isSelected = _selectedFinishing == finishing.id;
//             return _buildFilterChip(
//               label: finishing.title,
//               count: finishing.count,
//               isSelected: isSelected,
//               iconUrl: finishing.icon,
//               onTap: () {
//                 setState(() {
//                   _selectedFinishing = isSelected ? null : finishing.id;
//                 });
//               },
//             );
//           }).toList(),
//         ),
//       ],
//     );
//   }

//   Widget _buildCurrenciesSection(List<SearchCurrency> currencies, AppLocalizations l10n) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         _buildSectionTitle(l10n.currency, FontAwesomeIcons.coins),
//         const SizedBox(height: 12),
//         Wrap(
//           spacing: 8,
//           runSpacing: 8,
//           children: currencies.map((currency) {
//             final isSelected = _selectedCurrency == currency.id;
//             return _buildFilterChip(
//               label: currency.title,
//               count: currency.count,
//               isSelected: isSelected,
//               onTap: () {
//                 setState(() {
//                   _selectedCurrency = isSelected ? null : currency.id;
//                 });
//               },
//             );
//           }).toList(),
//         ),
//       ],
//     );
//   }

//   Widget _buildRegionsSection(List<SearchRegion> regions, AppLocalizations l10n) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         _buildSectionTitle(l10n.region, FontAwesomeIcons.locationDot),
//         const SizedBox(height: 12),
//         Wrap(
//           spacing: 8,
//           runSpacing: 8,
//           children: regions.map((region) {
//             final isSelected = _selectedRegion == region.id;
//             return _buildFilterChip(
//               label: region.title,
//               count: region.count,
//               isSelected: isSelected,
//               onTap: () {
//                 setState(() {
//                   _selectedRegion = isSelected ? null : region.id;
//                 });
//               },
//             );
//           }).toList(),
//         ),
//       ],
//     );
//   }

//   Widget _buildDynamicInputSection(SearchDynamicInput input, AppLocalizations l10n) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         _buildSectionTitle(input.title, FontAwesomeIcons.hashtag, iconUrl: input.icon),
//         const SizedBox(height: 12),
//         Wrap(
//           spacing: 8,
//           runSpacing: 8,
//           children: input.values.map((value) {
//             final isSelected = _dynamicInputs[input.slug] == value.value;
//             return _buildFilterChip(
//               label: value.value,
//               count: value.count,
//               isSelected: isSelected,
//               onTap: () {
//                 setState(() {
//                   if (isSelected) {
//                     _dynamicInputs.remove(input.slug);
//                   } else {
//                     _dynamicInputs[input.slug] = value.value;
//                   }
//                 });
//               },
//             );
//           }).toList(),
//         ),
//       ],
//     );
//   }

//   Widget _buildFilterChip({
//     required String label,
//     required int count,
//     required bool isSelected,
//     String? iconUrl,
//     required VoidCallback onTap,
//   }) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//         decoration: BoxDecoration(
//           color: isSelected ? AppColors.primary : Colors.grey[50],
//           borderRadius: BorderRadius.circular(20),
//           border: Border.all(
//             color: isSelected ? AppColors.primary : Colors.grey[200]!,
//           ),
//         ),
//         child: Row(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             if (iconUrl != null && iconUrl.isNotEmpty) ...[
//               CachedNetworkImage(
//                 imageUrl: iconUrl,
//                 width: 16,
//                 height: 16,
//                 color: isSelected ? Colors.white : AppColors.textPrimary,
//                 errorWidget: (_, __, ___) => const SizedBox.shrink(),
//               ),
//               const SizedBox(width: 6),
//             ],
//             Text(
//               label,
//               style: getMediumStyle(
//                 fontSize: FontSize.size12,
//                 fontFamily: FontConstant.cairo,
//                 color: isSelected ? Colors.white : AppColors.textPrimary,
//               ),
//             ),
//             const SizedBox(width: 6),
//             Container(
//               padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
//               decoration: BoxDecoration(
//                 color: isSelected
//                     ? Colors.white.withValues(alpha: 0.2)
//                     : AppColors.primary.withValues(alpha: 0.1),
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               child: Text(
//                 count.toString(),
//                 style: getBoldStyle(
//                   fontSize: FontSize.size10,
//                   fontFamily: FontConstant.cairo,
//                   color: isSelected ? Colors.white : AppColors.primary,
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildPriceRangeSection(AppLocalizations l10n) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         _buildSectionTitle(l10n.price_range, FontAwesomeIcons.coins),
//         const SizedBox(height: 12),
//         Row(
//           children: [
//             Expanded(
//               child: _buildRangeInput(
//                 controller: _minPriceController,
//                 hint: l10n.min_price,
//                 onChanged: (value) {
//                   _minPrice = double.tryParse(value);
//                 },
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 12),
//               child: Text(
//                 '-',
//                 style: getBoldStyle(
//                   fontSize: FontSize.size16,
//                   fontFamily: FontConstant.cairo,
//                   color: AppColors.textLight70,
//                 ),
//               ),
//             ),
//             Expanded(
//               child: _buildRangeInput(
//                 controller: _maxPriceController,
//                 hint: l10n.max_price,
//                 onChanged: (value) {
//                   _maxPrice = double.tryParse(value);
//                 },
//               ),
//             ),
//           ],
//         ),
//       ],
//     );
//   }

//   Widget _buildAreaRangeSection(AppLocalizations l10n) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         _buildSectionTitle(l10n.area_range, FontAwesomeIcons.rulerCombined),
//         const SizedBox(height: 12),
//         Row(
//           children: [
//             Expanded(
//               child: _buildRangeInput(
//                 controller: _minAreaController,
//                 hint: l10n.min_area,
//                 suffix: 'م²',
//                 onChanged: (value) {
//                   _minArea = double.tryParse(value);
//                 },
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 12),
//               child: Text(
//                 '-',
//                 style: getBoldStyle(
//                   fontSize: FontSize.size16,
//                   fontFamily: FontConstant.cairo,
//                   color: AppColors.textLight70,
//                 ),
//               ),
//             ),
//             Expanded(
//               child: _buildRangeInput(
//                 controller: _maxAreaController,
//                 hint: l10n.max_area,
//                 suffix: 'م²',
//                 onChanged: (value) {
//                   _maxArea = double.tryParse(value);
//                 },
//               ),
//             ),
//           ],
//         ),
//       ],
//     );
//   }

//   Widget _buildRangeInput({
//     required TextEditingController controller,
//     required String hint,
//     String? suffix,
//     required ValueChanged<String> onChanged,
//   }) {
//     return TextField(
//       controller: controller,
//       keyboardType: TextInputType.number,
//       onChanged: onChanged,
//       style: getRegularStyle(
//         fontSize: FontSize.size14,
//         fontFamily: FontConstant.cairo,
//         color: AppColors.textPrimary,
//       ),
//       decoration: InputDecoration(
//         hintText: hint,
//         hintStyle: getRegularStyle(
//           fontSize: FontSize.size14,
//           fontFamily: FontConstant.cairo,
//           color: AppColors.textLight70,
//         ),
//         suffixText: suffix,
//         filled: true,
//         fillColor: Colors.grey[50],
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: BorderSide(color: Colors.grey[200]!),
//         ),
//         enabledBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: BorderSide(color: Colors.grey[200]!),
//         ),
//         focusedBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: const BorderSide(color: AppColors.primary),
//         ),
//         contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//       ),
//     );
//   }

//   Widget _buildActionButtons(BuildContext context, AppLocalizations l10n) {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withValues(alpha: 0.1),
//             blurRadius: 10,
//             offset: const Offset(0, -2),
//           ),
//         ],
//       ),
//       child: SafeArea(
//         child: Row(
//           children: [
//             Expanded(
//               child: OutlinedButton(
//                 onPressed: _clearFilters,
//                 style: OutlinedButton.styleFrom(
//                   padding: const EdgeInsets.symmetric(vertical: 14),
//                   side: const BorderSide(color: AppColors.primary),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                 ),
//                 child: Text(
//                   l10n.clear_all,
//                   style: getMediumStyle(
//                     fontSize: FontSize.size14,
//                     fontFamily: FontConstant.cairo,
//                     color: AppColors.primary,
//                   ),
//                 ),
//               ),
//             ),
//             const SizedBox(width: 12),
//             Expanded(
//               flex: 2,
//               child: ElevatedButton(
//                 onPressed: () => _applyFilters(context),
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: AppColors.primary,
//                   padding: const EdgeInsets.symmetric(vertical: 14),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                 ),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     const FaIcon(
//                       FontAwesomeIcons.magnifyingGlass,
//                       size: 14,
//                       color: Colors.white,
//                     ),
//                     const SizedBox(width: 8),
//                     Text(
//                       l10n.apply_filters,
//                       style: getBoldStyle(
//                         fontSize: FontSize.size14,
//                         fontFamily: FontConstant.cairo,
//                         color: Colors.white,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   void _clearFilters() {
//     setState(() {
//       _selectedPropertyType = null;
//       _selectedCurrency = null;
//       _selectedPurpose = null;
//       _selectedFinishing = null;
//       _selectedRegion = null;
//       _selectedForWhat = null;
//       _minPrice = null;
//       _maxPrice = null;
//       _minArea = null;
//       _maxArea = null;
//       _dynamicInputs.clear();
//       _minPriceController.clear();
//       _maxPriceController.clear();
//       _minAreaController.clear();
//       _maxAreaController.clear();
//     });
//   }

//   void _applyFilters(BuildContext context) {
//     final cubit = context.read<PropertySearchCubit>();
//     final currentState = cubit.state;
    
//     PropertySearchParams newParams;
//     if (currentState is PropertySearchLoadedState) {
//       newParams = currentState.params.copyWith(
//         propertyType: _selectedPropertyType,
//         currency: _selectedCurrency,
//         purpose: _selectedPurpose,
//         finishing: _selectedFinishing,
//         region: _selectedRegion,
//         forWhat: _selectedForWhat,
//         minPrice: _minPrice,
//         maxPrice: _maxPrice,
//         minArea: _minArea,
//         maxArea: _maxArea,
//         dynamicInputs: _dynamicInputs.isNotEmpty ? _dynamicInputs : null,
//         clearPropertyType: _selectedPropertyType == null,
//         clearCurrency: _selectedCurrency == null,
//         clearPurpose: _selectedPurpose == null,
//         clearFinishing: _selectedFinishing == null,
//         clearRegion: _selectedRegion == null,
//         clearForWhat: _selectedForWhat == null,
//         clearMinPrice: _minPrice == null,
//         clearMaxPrice: _maxPrice == null,
//         clearMinArea: _minArea == null,
//         clearMaxArea: _maxArea == null,
//         clearDynamicInputs: _dynamicInputs.isEmpty,
//       );
//     } else {
//       newParams = PropertySearchParams(
//         propertyType: _selectedPropertyType,
//         currency: _selectedCurrency,
//         purpose: _selectedPurpose,
//         finishing: _selectedFinishing,
//         region: _selectedRegion,
//         forWhat: _selectedForWhat,
//         minPrice: _minPrice,
//         maxPrice: _maxPrice,
//         minArea: _minArea,
//         maxArea: _maxArea,
//         dynamicInputs: _dynamicInputs.isNotEmpty ? _dynamicInputs : null,
//       );
//     }

//     cubit.updateFilters(newParams);
    
//     // Use callback if provided, otherwise just close
//     if (widget.onApply != null) {
//       widget.onApply!();
//     } else {
//       Navigator.pop(context);
//     }
//   }
// }
