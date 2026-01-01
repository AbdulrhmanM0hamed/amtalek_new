// import 'package:amtalek_new/feature/bundles/presentation/view/bundle_categories_view.dart';
// import 'package:amtalek_new/feature/bundles/presentation/cubit/bundle_cubit.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'custom_bottom_bar.dart';
// import '../../../feature/home/presentation/home_products_feed_screen.dart';
// import '../../../feature/shopping/presentation/view/shopping_screen.dart';
// import '../../../feature/shopping/presentation/cubit/departments_cubit.dart';
// import '../../../feature/shopping/presentation/cubit/filters_cubit.dart';
// import '../../../feature/shopping/presentation/cubit/search_cubit.dart';
// import '../../../feature/profile/presentation/view/profile_wrapper.dart';
// import '../../../core/utils/widgets/login_prompt_widget.dart';
// import '../../../core/network/app_state_service.dart';
// import '../../cubit/language_cubit.dart';
// import '../../services/di/di.dart' as di;

// /// Example usage of CustomBottomBar with your custom icons
// class BottomNavExample extends StatefulWidget {
//   const BottomNavExample({super.key});

//   @override
//   State<BottomNavExample> createState() => _BottomNavExampleState();
// }

// // Static reference to the current state
// _BottomNavExampleState? _currentBottomNavState;

// // Static method to navigate to shopping
// class BottomNavHelper {
//   static void navigateToShopping({String? searchQuery}) {
//     _currentBottomNavState?.navigateToShopping(searchQuery: searchQuery);
//   }
// }

// class _BottomNavExampleState extends State<BottomNavExample> {
//   int selectedIndex = 0; // Start with Home tab (index 0 in new order)

//   // Keep screen instances to preserve state
//   late final Widget _homeScreen;
//   late final Widget _shoppingScreen;
//   late final Widget _dealsScreen;

//   // Add a key to force rebuild of profile screen when auth state changes
//   int _profileRebuildKey = 0;
  
//   // Track language changes
//   String? _previousLanguageCode;

//   // Method to refresh profile screen (can be called after logout)
//   void refreshProfileScreen() {
//     setState(() {
//       _profileRebuildKey++;
//     });
//     ////print('🔄 Profile screen refreshed with key: $_profileRebuildKey');
//   }

//   // Method to refresh bundle data when language changes
//   void _refreshBundleData() {
//     try {
//       // Try to access BundleCubit from context
//       final bundleCubit = context.read<BundleCubit>();
//       ////print('🔄 Found BundleCubit, calling loadBundleCategories with refresh: true');
//       bundleCubit.loadBundleCategories(refresh: true);
//       ////print('🔄 Bundle data refresh requested for language change');
//     } catch (e) {
//       ////print('❌ Error refreshing bundle data: $e');
//       // Try alternative approach using DI
//       try {
//         final bundleCubit = di.getIt<BundleCubit>();
//         ////print('🔄 Found BundleCubit via DI, calling loadBundleCategories with refresh: true');
//         bundleCubit.loadBundleCategories(refresh: true);
//         ////print('🔄 Bundle data refresh requested via DI for language change');
//       } catch (e2) {
//         ////print('❌ Error refreshing bundle data via DI: $e2');
//       }
//     }
//   }

//   // Method to navigate to shopping tab
//   void navigateToShopping({String? searchQuery}) {
//     setState(() {
//       selectedIndex = 1; // Shopping tab index
//     });

//     // If search query is provided, trigger search in shopping screen
//     if (searchQuery?.isNotEmpty == true) {
//       // TODO: Pass search query to shopping screen
//       ////print('🔍 Navigating to shopping with search: $searchQuery');
//     }
//   }

//   @override
//   void initState() {
//     super.initState();
//     // Set the current state reference
//     _currentBottomNavState = this;
    
//     // Initialize language tracking
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       _previousLanguageCode = context.read<LanguageCubit>().state.locale.languageCode;
//     });

//     // Initialize screens once to preserve state
//     _homeScreen = HomeProductsFeedScreen.builder(context);

//     _shoppingScreen = MultiBlocProvider(
//       providers: [
//         BlocProvider(
//           create: (context) => di.getIt<DepartmentsCubit>(),
//         ),
//         BlocProvider(
//           create: (context) => di.getIt<FiltersCubit>(),
//         ),
//         BlocProvider(
//           create: (context) => di.getIt<SearchCubit>(),
//         ),
//         BlocProvider.value(value: context.read<LanguageCubit>()),
//       ],
//       child: const ShoppingScreen(),
//     );

//     _dealsScreen = MultiBlocProvider(
//       providers: [
//         BlocProvider.value(value: context.read<LanguageCubit>()),
//         BlocProvider(
//           create: (context) => di.getIt<BundleCubit>()..loadBundleCategories(),
//         ),
//       ],
//       child: const BundleCategoriesView(),
//     );

//     // _profileScreen will be built dynamically in build method
//   }

//   // بناء شاشة البروفايل حسب حالة تسجيل الدخول
//   Widget _buildProfileScreen() {
//     final appStateService = di.getIt<AppStateService>();
//     final isLoggedIn = appStateService.isLoggedIn();
//     final hasLoggedOut = appStateService.hasLoggedOut();
//     final shouldShowProfile = isLoggedIn && !hasLoggedOut;

//     return Container(
//       key: ValueKey('profile_$_profileRebuildKey'),
//       child: shouldShowProfile
//           ? const ProfileWrapper()
//           : const LoginPromptWidget(),
//     );
//   }

//   // تحويل الفهرس حسب اللغة
//   int _getLogicalIndex(int displayIndex, BuildContext context) {
//     final isArabic = Localizations.localeOf(context).languageCode == 'ar';
//     if (isArabic) {
//       // في العربية، الفهارس معكوسة
//       return 3 - displayIndex;
//     }
//     return displayIndex;
//   }

//   // تحويل الفهرس المنطقي إلى فهرس العرض
//   int _getDisplayIndex(int logicalIndex, BuildContext context) {
//     final isArabic = Localizations.localeOf(context).languageCode == 'ar';
//     if (isArabic) {
//       return 3 - logicalIndex;
//     }
//     return logicalIndex;
//   }

//   @override
//   Widget build(BuildContext context) {
//     // Check if we need to refresh profile screen after navigation
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       final appStateService = di.getIt<AppStateService>();
//       final hasLoggedOut = appStateService.hasLoggedOut();

//       // If user has logged out, refresh profile screen to show LoginPromptWidget
//       if (hasLoggedOut) {
//         refreshProfileScreen();
//         // Reset the logout flag after handling it
//         appStateService.setHasLoggedOut(false);
//       }
      
//       // Check for language changes
//       final currentLanguageCode = context.read<LanguageCubit>().state.locale.languageCode;
//       if (_previousLanguageCode != null && _previousLanguageCode != currentLanguageCode) {
//         ////print('🌐 Language changed from $_previousLanguageCode to $currentLanguageCode');
//         _refreshBundleData();
//       }
//       _previousLanguageCode = currentLanguageCode;
//     });

//     return BlocListener<LanguageCubit, LanguageState>(
//       listener: (context, state) {
//         // عند تغيير اللغة، أعد تحميل بيانات الباقات
//         if (_previousLanguageCode != null && _previousLanguageCode != state.locale.languageCode) {
//           ////print('🌐 Language changed via BlocListener from $_previousLanguageCode to ${state.locale.languageCode}');
//           _refreshBundleData();
//         }
//         _previousLanguageCode = state.locale.languageCode;
//       },
//       child: PopScope(
//         canPop: selectedIndex == 0, // Allow pop only if on Home tab
//         onPopInvoked: (didPop) {
//           if (!didPop && selectedIndex != 0) {
//             // If not on Home tab, navigate to Home instead of exiting
//             setState(() {
//               selectedIndex = 0;
//             });
//           }
//         },
//         child: Scaffold(
//           body: IndexedStack(
//             index: selectedIndex,
//             children: [
//               _homeScreen, // Index 0: Home
//               _shoppingScreen, // Index 1: Shop
//               _dealsScreen, // Index 2: Deals
//               _buildProfileScreen(), // Index 3: Profile - built dynamically
//             ],
//           ),
//           bottomNavigationBar: Container(
//             padding: EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom),
//             child: CustomBottomBar(
//               bottomBarItemList: CustomBottomBarItem.getDefaultItems(context),
//               selectedIndex: _getDisplayIndex(selectedIndex, context),
//               onChanged: (displayIndex) {
//                 final logicalIndex = _getLogicalIndex(displayIndex, context);
//                 setState(() {
//                   selectedIndex = logicalIndex;
//                 });
//                 _handleNavigation(logicalIndex);
//               },
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   void _handleNavigation(int index) {
//     // Handle navigation logic here
//     switch (index) {
//       case 0:
//         // Navigate to home
//         break;
//       case 1:
//         // Navigate to shop
//         break;
//       case 2:
//         // Navigate to deals
//         break;
//       case 3:
//         // Navigate to profile
//         break;
//     }
//   }
// }
