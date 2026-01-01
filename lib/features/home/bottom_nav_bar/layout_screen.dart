import 'package:amtalek_new/features/agents/presentation/pages/agents_page.dart' as agents_new;
import 'package:amtalek_new/features/home/presentation/pages/home_page.dart';
import 'package:amtalek_new/features/projects/presentation/pages/projects_page.dart';
import 'package:amtalek_new/features/property_offers/presentation/pages/property_offers_page.dart';
import 'package:amtalek_new/features/property_offers/presentation/cubit/property_offers_cubit.dart';
import 'package:amtalek_new/features/property_details/presentation/cubit/wishlist_cubit.dart';
import 'package:amtalek_new/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/utils/theme/app_colors.dart';
import '../../../core/services/service_locator.dart';
import '../../../core/network/app_state_service.dart';
import '../../../features/profile/presentation/cubit/profile_cubit.dart';
import '../../../features/profile/presentation/my_package/cubit/my_package_cubit.dart';
import 'widgets/bottom_navigation_icon_widget.dart';
import '../../jobs/presentation/pages/jobs_search_page.dart';

class LayoutScreen extends StatefulWidget {
  const LayoutScreen({super.key});

  @override
  State<LayoutScreen> createState() => _LayoutScreenState();
}

class _LayoutScreenState extends State<LayoutScreen> with SingleTickerProviderStateMixin {
  int currentIndex = 2; // الصفحة الرئيسية في المنتصف
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 250),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0.05, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _animationController, curve: Curves.easeOut));
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _navigateToPage(int index) {
    if (currentIndex != index) {
      // تحديد اتجاه الانزلاق
      final slideBegin = index > currentIndex 
          ? const Offset(0.05, 0) 
          : const Offset(-0.05, 0);
      _slideAnimation = Tween<Offset>(
        begin: slideBegin,
        end: Offset.zero,
      ).animate(CurvedAnimation(parent: _animationController, curve: Curves.easeOut));
      
      setState(() {
        currentIndex = index;
      });
      _animationController.forward(from: 0);
    }
  }

  // قائمة الصفحات
  List<Widget> get _pages => [
    const agents_new.AgentsPage(), // الوكلاء والمطورين
    BlocProvider<PropertyOffersCubit>(
      create: (context) => getIt<PropertyOffersCubit>(),
      child: const PropertyOffersPage(),
    ), // العروض المميزة
    const HomePage(), // الصفحة الرئيسية
    const JobsSearchPage(), // الوظائف
    const ProjectsPage(), // المشاريع
  ];

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ProfileCubit>(
          create: (context) {
            final cubit = getIt<ProfileCubit>();
            if (getIt<AppStateService>().isLoggedIn()) {
              cubit.loadProfile();
            }
            return cubit;
          },
        ),
        BlocProvider<MyPackageCubit>(
          create: (context) {
            final cubit = getIt<MyPackageCubit>();
            if (getIt<AppStateService>().isLoggedIn()) {
              cubit.loadPackage();
            }
            return cubit;
          },
        ),
        BlocProvider<WishlistCubit>.value(
          value: getIt<WishlistCubit>(),
        ),
      ],
      child: Scaffold(
        body: AnimatedBuilder(
          animation: _animationController,
          builder: (context, child) {
            return FadeTransition(
              opacity: _fadeAnimation,
              child: SlideTransition(
                position: _slideAnimation,
                child: IndexedStack(
                  index: currentIndex,
                  children: _pages,
                ),
              ),
            );
          },
        ),
        floatingActionButton: Container(
          height: 65,
          width: 65,
          decoration:  BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.2),
                blurRadius: 20,
                offset: const Offset(0, -5),
                spreadRadius: 0,
              ),
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 10,
                offset: const Offset(0, -2),
                spreadRadius: 0,
              ),
            ],
          ),
          child: FloatingActionButton(
            shape: const CircleBorder(),
            backgroundColor: Colors.white,
            
            elevation: 3,
            child: Padding(
              padding: const EdgeInsets.only(top: 4),
              child: SvgPicture.asset(
                "assets/icons/amtalek_home_icon.svg",
                width: 37,
                height: 37,
                colorFilter: ColorFilter.mode(
                  currentIndex == 2 ? AppColors.red : Colors.grey[600]!, // أحمر عند التحديد، رمادي عند عدم التحديد
                  BlendMode.srcIn,
                ),
              ),
            ),
            onPressed: () => _navigateToPage(2),
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 20,
                offset: const Offset(0, -5),
                spreadRadius: 0,
              ),
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 10,
                offset: const Offset(0, -2),
                spreadRadius: 0,
              ),
            ],
           
          ),
          child: SafeArea(
            child: Container(
              height: 65,
              padding: const EdgeInsets.only(left: 16, right: 16, top: 8, bottom: 4),
              child: Row(
              children: [
                Expanded(
                  child: BottomNavigationItemWidget(
                    title: AppLocalizations.of(context)!.agencies,
                    onClick: () => _navigateToPage(0),
                    icon: SvgPicture.asset(
                      "assets/icons/agencies_icon.svg",
                      width: 22,
                      height: 22,
                      colorFilter: ColorFilter.mode(
                        currentIndex == 0 ? AppColors.primary : Colors.grey[600]!,
                        BlendMode.srcIn,
                      ),
                    ),
                    color: AppColors.primary,
                    isSelected: currentIndex == 0,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: BottomNavigationItemWidget(
                    title: AppLocalizations.of(context)!.offers,
                    onClick: () => _navigateToPage(1),
                    icon: Image.asset(
                      "assets/icons/hot.gif",
                      width: 22,
                      height: 22,
                    ),
                    color: AppColors.primary,
                    isSelected: currentIndex == 1,
                  ),
                ),
                const SizedBox(width: 80), // مساحة للـ FloatingActionButton
                Expanded(
                  child: BottomNavigationItemWidget(
                    title: AppLocalizations.of(context)!.jobs,
                    onClick: () => _navigateToPage(3),
                    icon: SvgPicture.asset(
                      "assets/icons/job_icon.svg",
                      width: 22,
                      height: 22,
                      colorFilter: ColorFilter.mode(
                        currentIndex == 3 ? AppColors.primary : Colors.grey[600]!,
                        BlendMode.srcIn,
                      ),
                    ),
                    color: AppColors.primary,
                    isSelected: currentIndex == 3,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: BottomNavigationItemWidget(
                    title: AppLocalizations.of(context)!.projects,
                    onClick: () => _navigateToPage(4),
                    icon: SvgPicture.asset(
                      "assets/icons/project_icon.svg",
                      width: 22,
                      height: 22,
                      colorFilter: ColorFilter.mode(
                        currentIndex == 4 ? AppColors.primary : Colors.grey[600]!,
                        BlendMode.srcIn,
                      ),
                    ),
                    color: AppColors.primary,
                    isSelected: currentIndex == 4,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
    );
  }
}
