// import 'package:amtalek_new/generated/app_localizations.dart';
// import 'package:flutter/material.dart';
// import 'package:amtalek_new/core/utils/constant/styles_manger.dart';
// import 'package:amtalek_new/core/utils/constant/font_manger.dart';
// import 'package:amtalek_new/core/utils/theme/app_colors.dart';
// import 'custom_image_view.dart';

// /// Bottom navigation bar icons
// class BottomBarIcons {
//   static const String home = 'assets/bottom_nav/home.svg';
//   static const String shop = 'assets/bottom_nav/shop.svg';
//   static const String bundels = 'assets/bottom_nav/bundels.svg';
//   static const String profile = 'assets/bottom_nav/profile.svg';
// }

// /// CustomBottomBar - A reusable bottom navigation bar component with Arabic text support
// /// 
// /// Features:
// /// - Supports multiple navigation items with icons and text
// /// - Active/inactive state management with different icon styles
// /// - Shadow effect and custom background color
// /// - Responsive design using SizeUtils
// /// - Navigation callback support
// /// 
// /// @param bottomBarItemList List of navigation items to display
// /// @param selectedIndex Currently selected tab index (default: 0)
// /// @param onChanged Callback function when tab is tapped, receives index
// class CustomBottomBar extends StatelessWidget {
//   const CustomBottomBar({
//     super.key,
//     required this.bottomBarItemList,
//     required this.onChanged,
//     this.selectedIndex = 0,
//   });

//   /// List of bottom bar items with their properties
//   final List<CustomBottomBarItem> bottomBarItemList;

//   /// Current selected index of the bottom bar
//   final int selectedIndex;

//   /// Callback function triggered when a bottom bar item is tapped
//   final Function(int) onChanged;

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       height: 80.0,
//       decoration: BoxDecoration(
//         color: Colors.white,
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withValues(alpha:0.1),
//             offset: Offset(0, 1),
//             blurRadius: 4.0,
//             spreadRadius: 0,
//           ),
//         ],
//       ),
//       child: LayoutBuilder(
//         builder: (context, constraints) {
//           final itemWidth = constraints.maxWidth / bottomBarItemList.length;
          
//           return Stack(
//             children: List.generate(bottomBarItemList.length, (index) {
//               final isSelected = selectedIndex == index;
//               final item = bottomBarItemList[index];
//               final leftPosition = index * itemWidth;

//               return Positioned(
//                 left: leftPosition,
//                 top: 0,
//                 width: itemWidth,
//                 height: constraints.maxHeight,
//                 child: InkWell(
//                   onTap: () => onChanged(index),
//                   child: _buildBottomBarItem(item, isSelected),
//                 ),
//               );
//             }),
//           );
//         },
//       ),
//     );
//   }

//   /// Builds individual bottom bar item with icon and text
//   Widget _buildBottomBarItem(CustomBottomBarItem item, bool isSelected) {
//     return Container(
//       width: double.infinity,
//       height: double.infinity,
//       padding: EdgeInsets.symmetric(vertical: 8.0),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Container(
//             padding: EdgeInsets.all(8.0),
//             decoration: isSelected
//                 ? BoxDecoration(
//                     color: AppColors.primary,
//                     borderRadius: BorderRadius.circular(12.0),
//                   )
//                 : null,
//             child: CustomImageView(
//               imagePath: item.icon,
//               height: 26.0,
//               width: 26.0,
//               color: isSelected ? AppColors.white : AppColors.textSecondary,
//             ),
//           ),
//           SizedBox(height: 4.0),
//           Flexible(
//             child: Text(
//               item.title ?? '',
//               style: getMediumStyle(
//                 fontSize: FontSize.size12,
//                 fontFamily: FontConstant.cairo,
//                 color: isSelected ? AppColors.primary : AppColors.textSecondary,
//               ),
//               textAlign: TextAlign.center,
//               maxLines: 1,
//               overflow: TextOverflow.ellipsis,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// /// Data model for custom bottom bar items
// class CustomBottomBarItem {
//   CustomBottomBarItem({
//     this.icon,
//     this.activeIcon,
//     this.title,
//     this.routeName,
//   });

//   /// Path to the inactive state icon
//   final String? icon;

//   /// Path to the active state icon
//   final String? activeIcon;

//   /// Title text displayed below the icon
//   final String? title;

//   /// Route name for navigation purposes
//   final String? routeName;

//   /// Factory method to create default bottom navigation items
//   static List<CustomBottomBarItem> getDefaultItems(BuildContext context) {
//     final items = [
//       CustomBottomBarItem(
//         icon: BottomBarIcons.home,
//         activeIcon: BottomBarIcons.home,
//         title: AppLocalizations.of(context).home,
//         routeName: '/home',
//       ),
//       CustomBottomBarItem(
//         icon: BottomBarIcons.shop,
//         activeIcon: BottomBarIcons.shop,
//         title: AppLocalizations.of(context).shop,
//         routeName: '/shop',
//       ),
//       CustomBottomBarItem(
//         icon: BottomBarIcons.bundels,
//         activeIcon: BottomBarIcons.bundels,
//         title: AppLocalizations.of(context).bundels,
//         routeName: '/bundels',
//       ),
//       CustomBottomBarItem(
//         icon: BottomBarIcons.profile,
//         activeIcon: BottomBarIcons.profile,
//         title: AppLocalizations.of(context).profile,
//         routeName: '/profile',
//       ),
//     ];
    
//     // في العربية، نعكس الترتيب ليكون من اليمين لليسار
//     final isArabic = Localizations.localeOf(context).languageCode == 'ar';
//     return isArabic ? items.reversed.toList() : items;
//   }
// }
