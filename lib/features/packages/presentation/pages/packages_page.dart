import 'package:amtalek_new/core/utils/animations/custom_progress_indcator.dart';
import 'package:amtalek_new/core/error_widgets/api_error_widget.dart';
import 'package:amtalek_new/core/services/service_locator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../generated/app_localizations.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../data/repo/packages_repository.dart';
import '../cubit/packages_cubit.dart';
import '../cubit/packages_state.dart';
import '../widgets/package_card.dart';
import '../../data/models/package_model.dart';

class PackagesPage extends StatelessWidget {
  const PackagesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PackagesCubit(getIt<PackagesRepository>())..loadAllPackages(),
      child: const _PackagesPageContent(),
    );
  }
}

class _PackagesPageContent extends StatefulWidget {
  const _PackagesPageContent();

  @override
  State<_PackagesPageContent> createState() => _PackagesPageContentState();
}

class _PackagesPageContentState extends State<_PackagesPageContent>
    with SingleTickerProviderStateMixin {
  late PageController _pageController;
  bool _isYearly = false;
  int _currentPackageIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.88);
    _pageController.addListener(() {
      if (_pageController.hasClients && _pageController.positions.length == 1) {
        setState(() {
          _currentPackageIndex = _pageController.page?.round() ?? 0;
        });
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: _buildAppBar(context, loc),
      body: BlocBuilder<PackagesCubit, PackagesState>(
        builder: (context, state) {
          if (state is PackagesLoading) {
            return const Center(
              child: CustomProgressIndicator(),
            );
          }

          if (state is PackagesError) {
            return ApiErrorWidget(
              exception: state.exception,
              onRetry: () => context.read<PackagesCubit>().retry(),
            );
          }

          if (state is PackagesLoaded) {
            final companies = state.companyPackages;
            final individuals = state.individualPackages;
            final hasCompanies = companies.isNotEmpty;
            final hasIndividuals = individuals.isNotEmpty;

            if (!hasCompanies && !hasIndividuals) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.inventory_2_outlined,
                      size: 80,
                      color: AppColors.textSecondary.withValues(alpha: 0.3),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      loc.packages_no_packages,
                      style: getRegularStyle(
                        fontSize: FontSize.size16,
                        fontFamily: FontConstant.cairo,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              );
            }

            if (hasCompanies && hasIndividuals) {
              return DefaultTabController(
                length: 2,
                child: Column(
                  children: [
                    _buildModernFilters(context, loc),
                    const SizedBox(height: 16),
                    // TabBar
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Container(
                        height: 44,
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(22),
                          border: Border.all(color: Colors.grey.shade200),
                        ),
                        child: TabBar(
                          indicator: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(18),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.primary.withValues(alpha: 0.3),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          labelColor: Colors.white,
                          unselectedLabelColor: AppColors.textSecondary,
                          labelStyle: getBoldStyle(
                              fontSize: FontSize.size14,
                              fontFamily: FontConstant.cairo),
                          unselectedLabelStyle: getMediumStyle(
                              fontSize: FontSize.size14,
                              fontFamily: FontConstant.cairo),
                          tabs: [
                            Tab(text: loc.packages_brokers),
                            Tab(text: loc.packages_individuals),
                          ],
                          dividerColor: Colors.transparent,
                          indicatorSize: TabBarIndicatorSize.tab,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Expanded(
                      child: TabBarView(
                        physics: const NeverScrollableScrollPhysics(),
                        children: [
                          _buildPackagesCarousel(
                              context, _filterPackages(companies), loc),
                          _buildPackagesCarousel(
                              context, _filterPackages(individuals), loc),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }

            // Show only available packages without tabs
            final availablePackages = hasCompanies ? companies : individuals;
            return Column(
              children: [
                _buildModernFilters(context, loc),
                const SizedBox(height: 20),
                Expanded(
                  child: _buildPackagesCarousel(
                    context,
                    _filterPackages(availablePackages),
                    loc,
                  ),
                ),
              ],
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }

  List<PackageModel> _filterPackages(List<PackageModel> packages) {
    if (_isYearly) {
      // Don't show free packages in yearly view
      return packages.where((p) => !p.isFree).toList();
    }
    return packages;
  }

  PreferredSizeWidget _buildAppBar(BuildContext context, AppLocalizations loc) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      scrolledUnderElevation: 0,
      leading: IconButton(
        icon: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.1),
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.arrow_back_ios_new, size: 18),
        ),
        color: AppColors.primary,
        onPressed: () => Navigator.pop(context),
      ),
      title: Text(
        loc.packages_title,
        style: getBoldStyle(
          fontSize: FontSize.size20,
          fontFamily: FontConstant.cairo,
          color: AppColors.textPrimary,
        ),
      ),
      centerTitle: true,
    );
  }

  Widget _buildModernFilters(BuildContext context, AppLocalizations loc) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
      margin: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.primary.withValues(alpha: 0.05),
            AppColors.primarySecondary.withValues(alpha: 0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.1),
          width: 1.5,
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: _buildModernToggleButton(
              context,
              label: loc.packages_monthly,
              icon: Icons.calendar_today_rounded,
              isSelected: !_isYearly,
              onTap: () => setState(() => _isYearly = false),
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: _buildModernToggleButton(
              context,
              label: loc.packages_yearly,
              icon: Icons.calendar_month_rounded,
              isSelected: _isYearly,
              badge: loc.packages_save_up_to,
              onTap: () => setState(() => _isYearly = true),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildModernToggleButton(
    BuildContext context, {
    required String label,
    required IconData icon,
    required bool isSelected,
    required VoidCallback onTap,
    String? badge,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.primary : Colors.transparent,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  icon,
                  size: 18,
                  color: isSelected ? Colors.white : AppColors.textSecondary,
                ),
                const SizedBox(width: 8),
                Text(
                  label,
                  style: getBoldStyle(
                    fontSize: FontSize.size14,
                    fontFamily: FontConstant.cairo,
                    color: isSelected ? Colors.white : AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          if (badge != null && isSelected)
            Positioned(
              top: -8,
              right: -4,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF4CAF50), Color(0xFF66BB6A)],
                  ),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.green.withValues(alpha: 0.4),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Text(
                  badge,
                  style: getBoldStyle(
                    fontSize: FontSize.size10,
                    fontFamily: FontConstant.cairo,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildPackagesCarousel(
      BuildContext context, List<PackageModel> packages, AppLocalizations loc) {
    if (packages.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.inventory_2_outlined,
              size: 80,
              color: AppColors.textSecondary.withValues(alpha: 0.3),
            ),
            const SizedBox(height: 20),
            Text(
              loc.packages_no_packages,
              style: getRegularStyle(
                fontSize: FontSize.size16,
                fontFamily: FontConstant.cairo,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      );
    }

    // Sort packages by arrange property
    final sortedPackages = List<PackageModel>.from(packages)
      ..sort((a, b) => a.arrange.compareTo(b.arrange));

    return Column(
      children: [
        // Carousel with stacked cards
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 0),
            child: PageView.builder(
            controller: _pageController,
            itemCount: sortedPackages.length,
            itemBuilder: (context, index) {
              return AnimatedBuilder(
                animation: _pageController,
                builder: (context, child) {
                  double value = 1.0;
                  if (_pageController.hasClients && 
                      _pageController.positions.length == 1 &&
                      _pageController.position.haveDimensions) {
                    value = _pageController.page! - index;
                    value = (1 - (value.abs() * 0.1)).clamp(0.9, 1.0);
                  }
                  return Center(
                    child: SizedBox(
                      height: Curves.easeInOut.transform(value) *
                          MediaQuery.of(context).size.height * 0.75,
                      child: child,
                    ),
                  );
                },
                child: Transform(
                  transform: Matrix4.identity()
                    ..setEntry(3, 2, 0.001)
                    ..rotateX(0.0),
                  alignment: Alignment.center,
                  child: PackageCard(
                    package: sortedPackages[index],
                    isYearly: _isYearly,
                  ),
                ),
              );
            },
          ),
          ),
        ),
        // Page Indicators
        Padding(
          padding: const EdgeInsets.only(bottom:38, top: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              sortedPackages.length,
              (index) => AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 4),
                height: 8,
                width: _currentPackageIndex == index ? 24 : 8,
                decoration: BoxDecoration(
                  gradient: _currentPackageIndex == index
                      ? LinearGradient(
                          colors: [AppColors.primary, AppColors.primarySecondary],
                        )
                      : null,
                  color: _currentPackageIndex == index
                      ? null
                      : AppColors.textSecondary.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

}
