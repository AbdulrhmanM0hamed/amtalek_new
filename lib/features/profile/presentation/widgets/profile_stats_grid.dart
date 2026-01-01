import 'package:amtalek_new/core/services/service_locator.dart';
import 'package:amtalek_new/features/profile/data/repo/profile_repository.dart';
import 'package:amtalek_new/features/profile/presentation/my_properties/cubit/my_properties_cubit.dart';
import 'package:amtalek_new/features/profile/presentation/my_properties/cubit/my_properties_state.dart';
import 'package:amtalek_new/features/profile/presentation/offers/cubit/my_offers_cubit.dart';
import 'package:amtalek_new/features/profile/presentation/offers/cubit/my_offers_state.dart';
import 'package:amtalek_new/features/profile/presentation/offers/cubit/received_offers_cubit.dart';
import 'package:amtalek_new/features/profile/presentation/offers/cubit/received_offers_state.dart';
import 'package:amtalek_new/features/profile/presentation/favourite_properties/pages/my_favourite_properties_page.dart';
import 'package:amtalek_new/features/profile/presentation/favourite_vendors/pages/favourite_vendors_page.dart';
import 'package:amtalek_new/features/profile/presentation/favourite_projects/pages/favourite_projects_page.dart';
import 'package:amtalek_new/features/packages/presentation/pages/packages_page.dart';
import 'package:amtalek_new/features/packages/presentation/cubit/packages_cubit.dart';
import 'package:amtalek_new/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../../../core/utils/navigation/custom_page_route.dart';
import '../offers/pages/my_offers_page.dart';
import '../offers/pages/received_offers_page.dart';
import '../my_properties/pages/my_properties_page.dart';
import '../my_package/cubit/my_package_cubit.dart';
import '../my_package/cubit/my_package_state.dart';
import '../my_package/pages/my_package_page.dart';
import '../../data/models/current_package_model.dart';
import '../../../../core/cubit/language_cubit.dart';

class ProfileStatsGrid extends StatelessWidget {
  final int myFavouriteProperties;
  final int myFavouriteProjects;
  final int myFavouriteVendors;
  final String currentPackage;

  const ProfileStatsGrid({
    super.key,
    required this.myFavouriteProperties,
    required this.myFavouriteProjects,
    required this.myFavouriteVendors,
    required this.currentPackage,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              MyOffersCubit(getIt<ProfileRepository>())..loadOffers(),
        ),
        BlocProvider(
          create: (context) =>
              ReceivedOffersCubit(getIt<ProfileRepository>())..loadOffers(),
        ),
        BlocProvider(
          create: (context) =>
              MyPropertiesCubit(getIt<ProfileRepository>())..loadProperties(),
        ),
        BlocProvider(
          create: (context) => getIt<MyPackageCubit>()..loadPackage(),
        ),
      ],
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Column(
          children: [
            // Package Card
            BlocBuilder<MyPackageCubit, MyPackageState>(
              builder: (context, state) {
                if (state is MyPackageSuccess) {
                  return _ProfilePackageCard(
                    package: state.package,
                    onTap: () {
                      Navigator.push(
                        context,
                        PageRoutes.slideAuto(
                          page: BlocProvider.value(
                            value: context.read<MyPackageCubit>(),
                            child: const MyPackagePage(),
                          ),
                          context: context,
                        ),
                      );
                    },
                  );
                }

                if (state is MyPackageEmpty) {
                  return _NoPackageCard(
                    onTap: () {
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
                  );
                }

                if (state is MyPackageError) {
                  return _PackageErrorCard(
                    message: state.message,
                    onRetry: () => context.read<MyPackageCubit>().refresh(),
                  );
                }

                // Shimmer loading skeleton (Initial / Loading)
                return const _PackageCardSkeleton();
              },
            ),

            // Stats Grid
            GridView.count(
              crossAxisCount: 3,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.9,
              children: [
                // My Offers
                BlocBuilder<MyOffersCubit, MyOffersState>(
                  builder: (context, state) {
                    final count = state is MyOffersSuccess
                        ? state.meta.total
                        : 0;
                    return _StatCard(
                      icon: Icons.local_offer_rounded,
                      title: AppLocalizations.of(context)!.profile_my_offers,
                      count: count,
                      color: AppColors.primary,
                      onTap: () {
                        Navigator.push(
                          context,
                          PageRoutes.slideAuto(
                            page: const MyOffersPage(),
                            context: context,
                          ),
                        );
                      },
                    );
                  },
                ),

                // Received Offers
                BlocBuilder<ReceivedOffersCubit, ReceivedOffersState>(
                  builder: (context, state) {
                    final count = state is ReceivedOffersSuccess
                        ? state.meta.total
                        : 0;
                    return _StatCard(
                      icon: Icons.mail_rounded,
                      title: AppLocalizations.of(
                        context,
                      )!.profile_received_offers,
                      count: count,
                      color: AppColors.brightOrange,
                      onTap: () {
                        Navigator.push(
                          context,
                          PageRoutes.slideAuto(
                            page: const ReceivedOffersPage(),
                            context: context,
                          ),
                        );
                      },
                    );
                  },
                ),

                // My Properties
                BlocBuilder<MyPropertiesCubit, MyPropertiesState>(
                  builder: (context, state) {
                    final count = state is MyPropertiesSuccess
                        ? state.meta.total
                        : 0;
                    return _StatCard(
                      icon: Icons.home_rounded,
                      title: AppLocalizations.of(
                        context,
                      )!.profile_my_properties,
                      count: count,
                      color: AppColors.primarySecondary,
                      onTap: () {
                        Navigator.push(
                          context,
                          PageRoutes.slideAuto(
                            page: const MyPropertiesPage(),
                            context: context,
                          ),
                        );
                      },
                    );
                  },
                ),

                // Favourite Properties
                _StatCard(
                  icon: Icons.favorite_rounded,
                  title: AppLocalizations.of(
                    context,
                  )!.profile_favourite_properties,
                  count: myFavouriteProperties,
                  color: AppColors.errorRed,
                  onTap: () {
                    Navigator.push(
                      context,
                      PageRoutes.slideAuto(
                        page: const MyFavouritePropertiesPage(),
                        context: context,
                      ),
                    );
                  },
                ),

                // Favourite Projects
                _StatCard(
                  icon: Icons.apartment_rounded,
                  title: AppLocalizations.of(
                    context,
                  )!.profile_favourite_projects,
                  count: myFavouriteProjects,
                  color: AppColors.primarySecondary,
                  onTap: () {
                    Navigator.push(
                      context,
                      PageRoutes.slideAuto(
                        page: const FavouriteProjectsPage(),
                        context: context,
                      ),
                    );
                  },
                ),

                // Favourite Vendors
                _StatCard(
                  icon: Icons.business_rounded,
                  title: AppLocalizations.of(context)!.favourite_companies,
                  count: myFavouriteVendors,
                  color: AppColors.deepOrange,
                  onTap: () {
                    Navigator.push(
                      context,
                      PageRoutes.slideAuto(
                        page: const FavouriteVendorsPage(),
                        context: context,
                      ),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final int count;
  final Color color;
  final VoidCallback? onTap;

  const _StatCard({
    required this.icon,
    required this.title,
    required this.count,
    required this.color,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.1), width: 1),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.05),
            blurRadius: 8,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap ?? () {},
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.15),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: color, size: 20),
                ),
                const SizedBox(height: 8),
                Text(
                  '$count',
                  style: getBoldStyle(
                    fontSize: FontSize.size18,
                    fontFamily: FontConstant.cairo,
                    color: color,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: getSemiBoldStyle(
                    fontSize: FontSize.size11,
                    fontFamily: FontConstant.cairo,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Beautiful package card for profile stats grid
class _ProfilePackageCard extends StatelessWidget {
  final CurrentPackageModel package;
  final VoidCallback? onTap;

  const _ProfilePackageCard({required this.package, this.onTap});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final isArabic =
        context.watch<LanguageCubit>().state.locale.languageCode == 'ar';
    final packageName = isArabic
        ? package.packageInfo.nameAr
        : package.packageInfo.nameEn;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: package.packageInfo.isFeatured
                ? [
                    AppColors.primarySecondary,
                    AppColors.primarySecondary.withValues(alpha: 0.85),
                  ]
                : [
                    AppColors.primary,
                    AppColors.primary.withValues(alpha: 0.85),
                  ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color:
                  (package.packageInfo.isFeatured
                          ? AppColors.primarySecondary
                          : AppColors.primary)
                      .withValues(alpha: 0.3),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top row: Package name + Status
            Row(
              children: [
                // Featured badge
                if (package.packageInfo.isFeatured)
                  Container(
                    margin: const EdgeInsets.only(left: 8, right: 8),
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: Colors.amber,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.star_rounded,
                      size: 14,
                      color: Colors.black87,
                    ),
                  ),
                // Package name
                Expanded(
                  child: Text(
                    packageName.isNotEmpty
                        ? packageName
                        : package.packageInfo.name,
                    style: getBoldStyle(
                      fontSize: FontSize.size16,
                      fontFamily: FontConstant.cairo,
                      color: Colors.white,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                // Status badge
                _buildStatusBadge(context),
              ],
            ),
            const SizedBox(height: 12),
            // Middle row: Price + Valid until
            Row(
              children: [
                // Price
                Expanded(
                  child: Row(
                    children: [
                      Icon(
                        Icons.payments_outlined,
                        color: Colors.white.withValues(alpha: 0.8),
                        size: 16,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        '${package.actualPayment} ${loc.currency_egp}',
                        style: getBoldStyle(
                          fontSize: FontSize.size14,
                          fontFamily: FontConstant.cairo,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 1,
                  height: 18,
                  color: Colors.white.withValues(alpha: 0.3),
                ),
                // Valid until
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.calendar_today_outlined,
                        color: Colors.white.withValues(alpha: 0.8),
                        size: 16,
                      ),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          package.validUntil,
                          style: getBoldStyle(
                            fontSize: FontSize.size14,
                            fontFamily: FontConstant.cairo,
                            color: Colors.white,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // Bottom row: Remaining days progress
            _buildRemainingDaysRow(context),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusBadge(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    Color bgColor;
    String text;
    IconData icon;

    if (package.isExpired) {
      bgColor = Colors.red;
      text = loc.package_status_expired;
      icon = Icons.error_outline;
    } else if (package.isAboutToExpire) {
      bgColor = Colors.orange;
      text = loc.package_status_expiring;
      icon = Icons.warning_amber_outlined;
    } else {
      bgColor = const Color(0xFF4DBE50);
      text = loc.package_status_active;
      icon = Icons.check_circle_outline;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor.withValues(alpha: 0.25),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: bgColor.withValues(alpha: 0.5), width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 12),
          const SizedBox(width: 4),
          Text(
            text,
            style: getSemiBoldStyle(
              fontSize: FontSize.size10,
              fontFamily: FontConstant.cairo,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRemainingDaysRow(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final days = package.remainingDays;
    final totalDays = _calculateTotalDays();
    final progress = totalDays > 0 ? (days / totalDays).clamp(0.0, 1.0) : 0.0;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Text(
            loc.package_remaining_days,
            style: getRegularStyle(
              fontSize: FontSize.size11,
              fontFamily: FontConstant.cairo,
              color: Colors.white.withValues(alpha: 0.8),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(5),
              child: LinearProgressIndicator(
                value: progress,
                backgroundColor: Colors.white.withValues(alpha: 0.2),
                valueColor: AlwaysStoppedAnimation<Color>(
                  package.isAboutToExpire ? Colors.orange : Colors.white,
                ),
                minHeight: 6,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Text(
            '$days ${loc.package_days}',
            style: getBoldStyle(
              fontSize: FontSize.size11,
              fontFamily: FontConstant.cairo,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  int _calculateTotalDays() {
    try {
      final start = DateTime.parse(package.startAt);
      final end = DateTime.parse(package.validUntil);
      return end.difference(start).inDays;
    } catch (_) {
      return 30;
    }
  }
}

class _NoPackageCard extends StatelessWidget {
  final VoidCallback? onTap;

  const _NoPackageCard({this.onTap});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.primary.withValues(alpha: 0.08),
            AppColors.primarySecondary.withValues(alpha: 0.05),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.2),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // Top row with icon and title
          Row(
            children: [
              // Premium icon
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColors.primary.withValues(alpha: 0.15),
                      AppColors.primarySecondary.withValues(alpha: 0.1),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.primary.withValues(alpha: 0.2),
                    width: 1.5,
                  ),
                ),
                child: const Icon(
                  Icons.workspace_premium_rounded,
                  color: AppColors.primary,
                  size: 26,
                ),
              ),
              const SizedBox(width: 14),
              // Title and subtitle
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      loc.package_no_package_title,
                      style: getBoldStyle(
                        fontSize: FontSize.size16,
                        fontFamily: FontConstant.cairo,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      loc.package_no_package_subtitle,
                      style: getRegularStyle(
                        fontSize: FontSize.size12,
                        fontFamily: FontConstant.cairo,
                        color: AppColors.textSecondary,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Features preview
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppColors.primary.withValues(alpha: 0.1),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildFeatureItem(
                  icon: Icons.home_rounded,
                  label: loc.profile_my_properties,
                ),
                Container(
                  width: 1,
                  height: 30,
                  color: AppColors.borderColor.withValues(alpha: 0.3),
                ),
                _buildFeatureItem(
                  icon: Icons.visibility_rounded,
                  label: loc.package_views,
                ),
                Container(
                  width: 1,
                  height: 30,
                  color: AppColors.borderColor.withValues(alpha: 0.3),
                ),
                _buildFeatureItem(
                  icon: Icons.star_rounded,
                  label: loc.featured,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // Browse packages button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: onTap,
              icon: const Icon(Icons.shopping_cart_outlined, size: 20),
              label: Text(
                loc.package_browse_packages,
                style: getBoldStyle(
                  fontSize: FontSize.size14,
                  fontFamily: FontConstant.cairo,
                  color: Colors.white,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 2,
                shadowColor: AppColors.primary.withValues(alpha: 0.3),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureItem({required IconData icon, required String label}) {
    return Column(
      children: [
        Icon(
          icon,
          color: AppColors.primary.withValues(alpha: 0.7),
          size: 22,
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: getRegularStyle(
            fontSize: FontSize.size10,
            fontFamily: FontConstant.cairo,
            color: AppColors.textSecondary,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}

class _PackageErrorCard extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _PackageErrorCard({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.primary.withValues(alpha: 0.08),
            AppColors.primarySecondary.withValues(alpha: 0.05),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.2),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // Top row with icon and title
          Row(
            children: [
              // Premium icon
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColors.primary.withValues(alpha: 0.15),
                      AppColors.primarySecondary.withValues(alpha: 0.1),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.primary.withValues(alpha: 0.2),
                    width: 1.5,
                  ),
                ),
                child: const Icon(
                  Icons.workspace_premium_rounded,
                  color: AppColors.primary,
                  size: 26,
                ),
              ),
              const SizedBox(width: 14),
              // Title and subtitle
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      loc.package_no_package_title,
                      style: getBoldStyle(
                        fontSize: FontSize.size16,
                        fontFamily: FontConstant.cairo,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      loc.package_no_package_subtitle,
                      style: getRegularStyle(
                        fontSize: FontSize.size12,
                        fontFamily: FontConstant.cairo,
                        color: AppColors.textSecondary,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Features preview
          // Container(
          //   padding: const EdgeInsets.all(12),
          //   decoration: BoxDecoration(
          //     color: Colors.white,
          //     borderRadius: BorderRadius.circular(12),
          //     border: Border.all(
          //       color: AppColors.primary.withValues(alpha: 0.1),
          //     ),
          //   ),
          //   child: Row(
          //     mainAxisAlignment: MainAxisAlignment.spaceAround,
          //     children: [
          //       _buildFeatureItem(
          //         icon: Icons.home_rounded,
          //         label: loc.profile_my_properties,
          //       ),
          //       Container(
          //         width: 1,
          //         height: 30,
          //         color: AppColors.borderColor.withValues(alpha: 0.3),
          //       ),
          //       _buildFeatureItem(
          //         icon: Icons.visibility_rounded,
          //         label: loc.package_views,
          //       ),
          //       Container(
          //         width: 1,
          //         height: 30,
          //         color: AppColors.borderColor.withValues(alpha: 0.3),
          //       ),
          //       _buildFeatureItem(
          //         icon: Icons.star_rounded,
          //         label: loc.featured,
          //       ),
          //     ],
          //   ),
          // ),
          // const SizedBox(height: 16),
          // Browse packages button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {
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
              icon: const Icon(Icons.shopping_cart_outlined, size: 20),
              label: Text(
                loc.package_browse_packages,
                style: getBoldStyle(
                  fontSize: FontSize.size14,
                  fontFamily: FontConstant.cairo,
                  color: Colors.white,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 2,
                shadowColor: AppColors.primary.withValues(alpha: 0.3),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget _buildFeatureItem({required IconData icon, required String label}) {
  //   return Column(
  //     children: [
  //       Icon(
  //         icon,
  //         color: AppColors.primary.withValues(alpha: 0.7),
  //         size: 22,
  //       ),
  //       const SizedBox(height: 4),
  //       Text(
  //         label,
  //         style: getRegularStyle(
  //           fontSize: FontSize.size10,
  //           fontFamily: FontConstant.cairo,
  //           color: AppColors.textSecondary,
  //         ),
  //         maxLines: 1,
  //         overflow: TextOverflow.ellipsis,
  //       ),
  //     ],
  //   );
  // }

}

/// Shimmer skeleton for package card loading state
class _PackageCardSkeleton extends StatefulWidget {
  const _PackageCardSkeleton();

  @override
  State<_PackageCardSkeleton> createState() => _PackageCardSkeletonState();
}

class _PackageCardSkeletonState extends State<_PackageCardSkeleton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat();
    _animation = Tween<double>(
      begin: -2,
      end: 2,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColors.primary.withValues(alpha: 0.6),
                AppColors.primary.withValues(alpha: 0.8),
                AppColors.primary.withValues(alpha: 0.6),
              ],
              stops: [0.0, 0.5, 1.0],
              begin: Alignment(_animation.value, 0),
              end: Alignment(_animation.value + 1, 0),
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top row skeleton
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 20,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.3),
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    width: 70,
                    height: 24,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              // Middle row skeleton
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 16,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Container(
                      height: 16,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              // Bottom row skeleton
              Container(
                height: 32,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
