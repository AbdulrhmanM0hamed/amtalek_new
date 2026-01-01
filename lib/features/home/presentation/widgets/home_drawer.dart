import 'package:amtalek_new/core/utils/widgets/custom_snackbar.dart';
import 'package:amtalek_new/core/utils/widgets/logout_confirmation_dialog.dart';
import 'package:amtalek_new/features/auth/presentation/cubit/auth_state.dart';
import 'package:amtalek_new/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../../../core/cubit/language_cubit.dart';
import '../../../auth/presentation/pages/login_page.dart';
import 'package:amtalek_new/core/services/service_locator.dart';
import 'package:amtalek_new/core/network/app_state_service.dart';
import 'package:amtalek_new/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:amtalek_new/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:amtalek_new/features/profile/presentation/cubit/profile_state.dart';
import '../../../../core/utils/navigation/custom_page_route.dart';
import '../../../profile/presentation/pages/profile_page.dart';
import '../../../profile/presentation/favourite_vendors/pages/guest_favourite_vendors_page.dart';
import '../../../profile/presentation/favourite_properties/pages/guest_favourite_properties_page.dart';
import '../../../profile/presentation/favourite_projects/pages/guest_favourite_projects_page.dart';
import 'language_toggle_widget.dart';
import '../../../profile/presentation/my_package/cubit/my_package_cubit.dart';
import '../../../profile/presentation/my_package/cubit/my_package_state.dart';
import '../../../profile/presentation/my_package/widgets/drawer_package_card.dart';
import '../../../profile/presentation/my_package/pages/my_package_page.dart';
import '../../../packages/presentation/pages/packages_page.dart';
import '../../../packages/presentation/cubit/packages_cubit.dart';
import '../../../submit_property/presentation/pages/submit_property_page.dart';
import '../../../addons/presentation/pages/addons_page.dart';

class HomeDrawer extends StatelessWidget {
  const HomeDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Drawer(
      width: screenWidth * 0.73,
      child: Container(
        color: Colors.white,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Top Section with Language Toggle
            SafeArea(
              bottom: false,
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  // Language Toggle
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(children: [const LanguageToggleWidget()]),
                  ),
                  const SizedBox(height: 12),
                  // Divider
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Divider(
                      color: Colors.grey.withValues(alpha:0.3),
                      thickness: 1,
                    ),
                  ),
                ],
              ),
            ),

            // User Profile Section
            _buildUserProfileSection(context),

            // Package Card (below profile)
            BlocBuilder<MyPackageCubit, MyPackageState>(
              builder: (context, state) {
                if (state is MyPackageSuccess) {
                  return DrawerPackageCard(
                    package: state.package,
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        PageRoutes.slideAuto(
                          page: BlocProvider.value(
                            value: getIt<MyPackageCubit>(),
                            child: const MyPackagePage(),
                          ),
                          context: context,
                        ),
                      );
                    },
                  );
                }
                return const SizedBox.shrink();
              },
            ),

            // Menu Items
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  // Special Add Property Item
                  _buildAddPropertyItem(context),
                  _buildDrawerItem(
                    context,
                    Icons.card_giftcard_outlined,
                    AppLocalizations.of(context)!.drawer_packages,
                    () {
                      Navigator.pop(context); // Close drawer
                      Navigator.push(
                        context,
                        PageRoutes.slideAuto(
                          page: BlocProvider(
                            create: (context) =>
                                getIt<PackagesCubit>()..loadAllPackages(),
                            child: const PackagesPage(),
                          ),
                          context: context,
                        ),
                      );
                    },
                  ),
                  // Buy Addons - only show for logged in users
                  if (getIt<AppStateService>().isLoggedIn())
                    _buildDrawerItem(
                      context,
                      Icons.add_shopping_cart_outlined,
                      AppLocalizations.of(context)!.drawer_addons,
                      () {
                        Navigator.pop(context); // Close drawer
                        Navigator.push(
                          context,
                          PageRoutes.slideAuto(
                            page: const AddonsPage(),
                            context: context,
                          ),
                        );
                      },
                    ),
                  _buildDrawerItem(
                    context,
                    Icons.work_outline,
                    AppLocalizations.of(context)!.drawer_jobs,
                    () {},
                  ),
                  _buildDrawerItem(
                    context,
                    Icons.apartment_outlined,
                    AppLocalizations.of(context)!.drawer_projects,
                    () {},
                  ),
                  _buildDrawerItem(
                    context,
                    Icons.article_outlined,
                    AppLocalizations.of(context)!.drawer_news,
                    () {},
                  ),
                  _buildDrawerItem(
                    context,
                    Icons.person_outline,
                    AppLocalizations.of(context)!.drawer_profile,
                    () {
                      Navigator.pop(context); // Close drawer
                      Navigator.push(
                        context,
                        PageRoutes.slideAuto(
                          page: const ProfilePage(),
                          context: context,
                        ),
                      );
                    },
                  ),
                  _buildDrawerItem(
                    context,
                    Icons.favorite_border,
                    AppLocalizations.of(context)!.drawer_favorites,
                    () {},
                  ),
                  // Guest-only items - show only when not logged in
                  if (!getIt<AppStateService>().isLoggedIn()) ...[
                    _buildDrawerItem(
                      context,
                      Icons.home_outlined,
                      AppLocalizations.of(context)!.favourite_properties,
                      () {
                        Navigator.pop(context); // Close drawer
                        Navigator.push(
                          context,
                          PageRoutes.slideAuto(
                            page: const GuestFavouritePropertiesPage(),
                            context: context,
                          ),
                        );
                      },
                    ),
                    _buildDrawerItem(
                      context,
                      Icons.apartment_outlined,
                      AppLocalizations.of(context)!.profile_favourite_projects,
                      () {
                        Navigator.pop(context); // Close drawer
                        Navigator.push(
                          context,
                          PageRoutes.slideAuto(
                            page: const GuestFavouriteProjectsPage(),
                            context: context,
                          ),
                        );
                      },
                    ),
                    _buildDrawerItem(
                      context,
                      Icons.business_outlined,
                      AppLocalizations.of(context)!.favourite_companies,
                      () {
                        Navigator.pop(context); // Close drawer
                        Navigator.push(
                          context,
                          PageRoutes.slideAuto(
                            page: const GuestFavouriteVendorsPage(),
                            context: context,
                          ),
                        );
                      },
                    ),
                  ],
                  _buildDrawerItem(
                    context,
                    Icons.notifications_outlined,
                    AppLocalizations.of(context)!.drawer_notifications,
                    () {},
                  ),
                  _buildDrawerItem(
                    context,
                    Icons.help_outline,
                    AppLocalizations.of(context)!.drawer_faq,
                    () {},
                  ),
                  _buildDrawerItem(
                    context,
                    Icons.privacy_tip_outlined,
                    AppLocalizations.of(context)!.drawer_privacy_policy,
                    () {},
                  ),
                  _buildDrawerItem(
                    context,
                    Icons.description_outlined,
                    AppLocalizations.of(context)!.drawer_terms_conditions,
                    () {},
                  ),
                  const SizedBox(height: 8),
                  // Login/Logout Item
                  BlocProvider.value(
                    value: getIt<AuthCubit>(),
                    child: BlocConsumer<AuthCubit, AuthState>(
                      listener: (context, state) {
                        if (state is AuthLoggedOut) {
                          // Handled by LogoutConfirmationDialog
                        } else if (state is AuthError) {
                          CustomSnackbar.showError(
                            context: context,
                            message: state.message,
                          );
                        }
                      },
                      builder: (context, state) {
                        final isLoggedIn = getIt<AppStateService>()
                            .isLoggedIn();

                        return _buildDrawerItem(
                          context,
                          isLoggedIn ? Icons.logout : Icons.login,
                          isLoggedIn
                              ? AppLocalizations.of(context)!.logout
                              : AppLocalizations.of(context)!.drawer_login,
                          () {
                            if (isLoggedIn) {
                              LogoutConfirmationDialog.show(context);
                            } else {
                              Navigator.push(
                                context,
                                PageRoutes.slideAuto(
                                  page: const LoginPage(),
                                  context: context,
                                ),
                              );
                            }
                          },
                          isLogout: isLoggedIn,
                          isLogin: !isLoggedIn,
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),

            // Footer
            SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 4,
                ),
                child: BlocBuilder<LanguageCubit, LanguageState>(
                  builder: (context, state) {
                    final isArabic = state.locale.languageCode == 'ar';

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image.asset(
                          isArabic
                              ? 'assets/images/ar_logo.png'
                              : 'assets/images/en_logo.png',
                          height: 40,
                          errorBuilder: (context, error, stackTrace) {
                            return Text(
                              'أمتلك',
                              style: getBoldStyle(
                                fontSize: FontSize.size20,
                                fontFamily: FontConstant.cairo,
                              ),
                            );
                          },
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  textAlign: TextAlign.center,
                                  AppLocalizations.of(
                                    context,
                                  )!.footer_amtalek2025,
                                  style: getSemiBoldStyle(
                                    fontSize: FontSize.size11,
                                    fontFamily: FontConstant.cairo,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  AppLocalizations.of(
                                    context,
                                  )!.footer_developed_by_eramo,
                                  style: getRegularStyle(
                                    fontSize: FontSize.size10,
                                    fontFamily: FontConstant.cairo,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(width: 12),
                            Image.asset(
                              "assets/images/eramo_profile.png",
                              width: 60,
                              height: 60,
                            ),
                          ],
                        ),

                        const SizedBox(height: 24),
                      ],
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerItem(
    BuildContext context,
    IconData icon,
    String title,
    VoidCallback onTap, {
    bool isLogout = false,
    bool isLogin = false,
  }) {
    final color = isLogout
        ? AppColors.red
        : isLogin
        ? AppColors.red
        : AppColors.black;

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        child: Container(
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: AppColors.shimmerBase.withValues(alpha:.4),
            boxShadow: [BoxShadow(color: AppColors.black.withValues(alpha:.01))],
          ),
          child: Row(
            children: [
              // Icon
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: color.withValues(alpha:0.05),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  icon,
                  color: isLogout
                      ? AppColors.red
                      : isLogin
                      ? AppColors.red
                      : AppColors.primary,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              // Title
              Expanded(
                child: Text(
                  title,
                  style: getSemiBoldStyle(
                    fontFamily: FontConstant.cairo,
                    fontSize: FontSize.size14,
                    color: color,
                  ),
                ),
              ),
              // Arrow
              Icon(
                Icons.arrow_forward_ios,
                size: 14,
                color: color.withValues(alpha:0.5),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Special styled "Add Property" item
  Widget _buildAddPropertyItem(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.pop(context);
        Navigator.push(
          context,
          PageRoutes.slideAuto(
            page: const SubmitPropertyPage(),
            context: context,
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColors.primary,
                AppColors.primarySecondary,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.3),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              // Icon with animated container
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.add_home_rounded,
                  color: Colors.white,
                  size: 26,
                ),
              ),
              const SizedBox(width: 14),
              // Text content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppLocalizations.of(context)!.drawer_add_property,
                      style: getBoldStyle(
                        fontFamily: FontConstant.cairo,
                        fontSize: FontSize.size15,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      Localizations.localeOf(context).languageCode == 'ar'
                          ? 'أضف عقارك الآن'
                          : 'List your property now',
                      style: getRegularStyle(
                        fontFamily: FontConstant.cairo,
                        fontSize: FontSize.size11,
                        color: Colors.white.withValues(alpha: 0.85),
                      ),
                    ),
                  ],
                ),
              ),
              // Arrow with circle
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.arrow_forward_ios,
                  size: 14,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildUserProfileSection(BuildContext context) {
    final appStateService = getIt<AppStateService>();
    final isDeveloperOrBroker = appStateService.isDeveloperOrBroker();
    final userType = appStateService.getUserType();

    // For developer/broker - show special styled section
    if (isDeveloperOrBroker) {
      return GestureDetector(
        onTap: () {
          Navigator.pop(context);
          Navigator.push(
            context,
            PageRoutes.slideAuto(
              page: const ProfilePage(),
              context: context,
            ),
          );
        },
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [AppColors.primary, AppColors.primarySecondary],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.3),
                blurRadius: 12,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Row(
            children: [
              // Icon
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  userType == 'developer' ? Icons.business_rounded : Icons.handshake_rounded,
                  color: Colors.white,
                  size: 28,
                ),
              ),
              const SizedBox(width: 14),
              // Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      userType == 'developer'
                          ? AppLocalizations.of(context)!.dashboard_banner_title_developer
                          : AppLocalizations.of(context)!.dashboard_banner_title_broker,
                      style: getBoldStyle(
                        fontSize: FontSize.size15,
                        fontFamily: FontConstant.cairo,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        userType == 'developer' ? 'Developer' : 'Broker',
                        style: getMediumStyle(
                          fontSize: FontSize.size11,
                          fontFamily: FontConstant.cairo,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Arrow
              Icon(
                Icons.arrow_forward_ios,
                color: Colors.white.withValues(alpha: 0.7),
                size: 18,
              ),
            ],
          ),
        ),
      );
    }

    // For regular users - show normal profile section with API data
    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        return GestureDetector(
          onTap: () {
            Navigator.pop(context);
            Navigator.push(
              context,
              PageRoutes.slideAuto(
                page: const ProfilePage(),
                context: context,
              ),
            );
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 16,
            ),
            child: Row(
              children: [
                // Avatar
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.primary, width: 2),
                  ),
                  child: state is ProfileSuccess
                      ? ClipOval(
                          child: CachedNetworkImage(
                            imageUrl: state.profile.profileImage,
                            fit: BoxFit.cover,
                            placeholder: (context, url) => Container(
                              decoration: BoxDecoration(
                                color: Colors.grey[200],
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.person, size: 30, color: Colors.grey),
                            ),
                            errorWidget: (context, url, error) => Container(
                              decoration: BoxDecoration(
                                color: Colors.grey[200],
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.person, size: 30, color: Colors.grey),
                            ),
                          ),
                        )
                      : Container(
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.person, size: 30, color: Colors.grey),
                        ),
                ),
                const SizedBox(width: 12),
                // User Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        state is ProfileSuccess
                            ? state.profile.name
                            : 'User',
                        style: getBoldStyle(
                          fontSize: FontSize.size16,
                          fontFamily: FontConstant.cairo,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        state is ProfileSuccess
                            ? state.profile.email
                            : 'email@example.com',
                        style: getRegularStyle(
                          fontSize: FontSize.size12,
                          fontFamily: FontConstant.cairo,
                          color: AppColors.textSecondary,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
