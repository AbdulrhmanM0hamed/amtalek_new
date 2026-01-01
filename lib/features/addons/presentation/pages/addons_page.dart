import 'package:amtalek_new/core/utils/common/custom_app_bar.dart';
import 'package:amtalek_new/core/utils/common/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../../../core/utils/animations/custom_progress_indcator.dart';
import '../../../../core/utils/widgets/custom_snackbar.dart';
import '../../../../core/utils/navigation/custom_page_route.dart';
import '../../../../core/error_widgets/api_error_widget.dart';
import '../../../../core/services/service_locator.dart';
import '../../../../generated/app_localizations.dart';
import '../../../packages/presentation/pages/packages_page.dart';
import '../../../profile/presentation/my_package/cubit/my_package_cubit.dart';
import '../../../profile/presentation/my_package/cubit/my_package_state.dart';
import '../../../profile/data/repo/profile_repository.dart';
import '../../data/repo/addons_repository.dart';
import '../cubit/addons_cubit.dart';
import '../cubit/addons_state.dart';
import '../widgets/addon_card.dart';
import '../widgets/addons_checkout_sheet.dart';
import '../widgets/addons_success_dialog.dart';

class AddonsPage extends StatelessWidget {
  const AddonsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => MyPackageCubit(getIt<ProfileRepository>())..loadPackage(),
        ),
        BlocProvider(
          create: (context) => AddonsCubit(getIt<AddonsRepository>())..loadAddons(),
        ),
      ],
      child: const _AddonsPageContent(),
    );
  }
}

class _AddonsPageContent extends StatelessWidget {
  const _AddonsPageContent();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: CustomAppBar(title: l10n.buy_addons),
      body: BlocBuilder<MyPackageCubit, MyPackageState>(
        builder: (context, packageState) {
          // Show loading while checking package
          if (packageState is MyPackageLoading || packageState is MyPackageInitial) {
            return const Center(child: CustomProgressIndicator());
          }

          // Show no package widget if user doesn't have a package
          if (packageState is MyPackageEmpty) {
            return _buildNoPackageWidget(context, l10n);
          }

          // Show error if package check failed
          if (packageState is MyPackageError) {
            return _buildNoPackageWidget(context, l10n);
          }

          // User has a package, show addons
          return _buildAddonsContent(context, l10n);
        },
      ),
    );
  }

  Widget _buildNoPackageWidget(BuildContext context, AppLocalizations l10n) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Illustration Container
            Container(
              width: 180,
              height: 180,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.primary.withOpacity(0.1),
                    AppColors.primarySecondary.withOpacity(0.1),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                shape: BoxShape.circle,
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Background circles
                  Positioned(
                    top: 20,
                    right: 20,
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 30,
                    left: 15,
                    child: Container(
                      width: 25,
                      height: 25,
                      decoration: BoxDecoration(
                        color: AppColors.primarySecondary.withOpacity(0.15),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  // Main icon
                  Container(
                    padding: const EdgeInsets.all(30),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primary.withOpacity(0.15),
                          blurRadius: 30,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Icon(
                      Icons.card_membership_rounded,
                      size: 60,
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            // Title
            Text(
              l10n.no_package_title,
              style: getBoldStyle(
                fontSize: FontSize.size22,
                fontFamily: FontConstant.cairo,
                color: AppColors.textPrimary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            // Description
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                l10n.no_package_addons_description,
                style: getRegularStyle(
                  fontSize: FontSize.size14,
                  fontFamily: FontConstant.cairo,
                  color: AppColors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 32),
            // Features list
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.05),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: AppColors.primary.withOpacity(0.1),
                ),
              ),
              child: Column(
                children: [
                  _buildFeatureItem(
                    icon: Icons.home_work_outlined,
                    text: l10n.package_feature_properties,
                  ),
                  const SizedBox(height: 12),
                  _buildFeatureItem(
                    icon: Icons.star_outline_rounded,
                    text: l10n.package_feature_featured,
                  ),
                  const SizedBox(height: 12),
                  _buildFeatureItem(
                    icon: Icons.add_circle_outline_rounded,
                    text: l10n.package_feature_addons,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            // Buy Package Button
            SizedBox(
              width: double.infinity,
              child: CustomButton(
                text: l10n.buy_package_now,
                onPressed: () => _navigateToPackages(context),
                prefix: const Icon(
                  Icons.shopping_bag_outlined,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 12),
            // Browse packages text
            // TextButton(
            //   onPressed: () => _navigateToPackages(context),
            //   child: Text(
            //     l10n.browse_packages,
            //     style: getMediumStyle(
            //       fontSize: FontSize.size14,
            //       fontFamily: FontConstant.cairo,
            //       color: AppColors.primary,
            //     ),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureItem({required IconData icon, required String text}) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            icon,
            size: 20,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: getMediumStyle(
              fontSize: FontSize.size13,
              fontFamily: FontConstant.cairo,
              color: AppColors.textPrimary,
            ),
          ),
        ),
        Icon(
          Icons.check_circle,
          size: 20,
          color: Colors.green[600],
        ),
      ],
    );
  }

  void _navigateToPackages(BuildContext context) {
    Navigator.push(
      context,
      PageRoutes.slideAuto(
        page: const PackagesPage(),
        context: context,
      ),
    );
  }

  Widget _buildAddonsContent(BuildContext context, AppLocalizations l10n) {
    return BlocConsumer<AddonsCubit, AddonsState>(
        listener: (context, state) {
          if (state is AddonsCheckoutSuccess) {
            // Close the checkout bottom sheet if open
            Navigator.of(
              context,
            ).popUntil((route) => route.isFirst || route.settings.name == null);
            // Show success dialog
            AddonsSuccessDialog.show(
              context,
              onDone: () {
                // Reload addons after closing dialog
                context.read<AddonsCubit>().loadAddons();
              },
            );
          } else if (state is AddonsCheckoutError) {
            CustomSnackbar.showError(
              context: context,
              message: state.exception.message,
            );
          }
        },
        builder: (context, state) {
          if (state is AddonsLoading) {
            return const Center(child: CustomProgressIndicator());
          }

          if (state is AddonsError) {
            return ApiErrorWidget(
              exception: state.exception,
              onRetry: () => context.read<AddonsCubit>().retry(),
            );
          }

          if (state is AddonsLoaded ||
              state is AddonsCheckoutLoading ||
              state is AddonsCheckoutError) {
            final addons = state is AddonsLoaded
                ? state.addons
                : state is AddonsCheckoutLoading
                ? state.addons
                : (state as AddonsCheckoutError).addons;
            final cart = state is AddonsLoaded
                ? state.cart
                : state is AddonsCheckoutLoading
                ? state.cart
                : (state as AddonsCheckoutError).cart;

            // Calculate totals
            double totalPrice = 0;
            int totalItems = 0;
            for (final entry in cart.entries) {
              final addon = addons.firstWhere(
                (a) => a.id == entry.key,
                orElse: () => addons.first,
              );
              totalPrice += addon.priceDouble * entry.value;
              totalItems += entry.value;
            }

            return Stack(
              children: [
                // Addons List
                ListView(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
                  children: [
                    // Header
                    _buildHeader(context, l10n),
                    const SizedBox(height: 20),
                    // Addons Grid
                    ...addons.map(
                      (addon) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: AddonCard(
                          addon: addon,
                          quantity: cart[addon.id] ?? 0,
                          onIncrement: () => context
                              .read<AddonsCubit>()
                              .incrementQuantity(addon.id),
                          onDecrement: () => context
                              .read<AddonsCubit>()
                              .decrementQuantity(addon.id),
                        ),
                      ),
                    ),
                  ],
                ),
                // Bottom Checkout Bar - Always visible
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: _buildCheckoutBar(
                    context,
                    totalPrice,
                    totalItems,
                    cart.isNotEmpty,
                    state is AddonsCheckoutLoading,
                    l10n,
                  ),
                ),
                // Loading overlay
                if (state is AddonsCheckoutLoading)
                  Container(
                    color: Colors.black.withValues(alpha:0.3),
                    child: const Center(child: CustomProgressIndicator()),
                  ),
              ],
            );
          }

          return const SizedBox.shrink();
        },
      );
   
  }

  // PreferredSizeWidget _buildAppBar(
  //   BuildContext context,
  //   AppLocalizations l10n,
  // ) {
  //   return AppBar(
  //     backgroundColor: Colors.white,
  //     elevation: 0,
  //     scrolledUnderElevation: 0,
  //     leading: IconButton(
  //       icon: Container(
  //         padding: const EdgeInsets.all(8),
  //         decoration: BoxDecoration(
  //           color: AppColors.primary.withValues(alpha:0.1),
  //           shape: BoxShape.circle,
  //         ),
  //         child: const Icon(Icons.arrow_back_ios_new, size: 18),
  //       ),
  //       color: AppColors.primary,
  //       onPressed: () => Navigator.pop(context),
  //     ),
  //     title: Text(
  //       l10n.buy_addons,
  //       style: getBoldStyle(
  //         fontSize: FontSize.size20,
  //         fontFamily: FontConstant.cairo,
  //         color: AppColors.textPrimary,
  //       ),
  //     ),
  //     centerTitle: true,
  //   );
  // }

  Widget _buildHeader(BuildContext context, AppLocalizations l10n) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.primary, AppColors.primarySecondary],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha:0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha:0.2),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              Icons.add_shopping_cart_rounded,
              color: Colors.white,
              size: 32,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.addons_header_title,
                  style: getBoldStyle(
                    fontSize: FontSize.size18,
                    fontFamily: FontConstant.cairo,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  l10n.addons_header_subtitle,
                  style: getRegularStyle(
                    fontSize: FontSize.size13,
                    fontFamily: FontConstant.cairo,
                    color: Colors.white.withValues(alpha:0.9),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCheckoutBar(
    BuildContext context,
    double totalPrice,
    int totalItems,
    bool hasItems,
    bool isLoading,
    AppLocalizations l10n,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha:0.1),
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            // Total Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '$totalItems ${l10n.items}',
                    style: getRegularStyle(
                      fontSize: FontSize.size12,
                      fontFamily: FontConstant.cairo,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  Text(
                    '${totalPrice.toStringAsFixed(0)} ${l10n.currency_egp}',
                    style: getBoldStyle(
                      fontSize: FontSize.size20,
                      fontFamily: FontConstant.cairo,
                      color: hasItems
                          ? AppColors.primary
                          : AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            // Checkout Button
            CustomButton(
              backgroundColor: hasItems ? AppColors.primary : Colors.grey[300],
              onPressed: hasItems && !isLoading
                  ? () => _showCheckoutSheet(context)
                  : null,
              prefix: Icon(
                Icons.shopping_cart_checkout_rounded,
                color: hasItems ? AppColors.white : Colors.grey[600],
              ),
              text: l10n.checkout,
              textColor: hasItems ? AppColors.white : Colors.grey[600],
            ),
          ],
        ),
      ),
    );
  }

  void _showCheckoutSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => BlocProvider.value(
        value: context.read<AddonsCubit>(),
        child: const AddonsCheckoutSheet(),
      ),
    );
  }
}
