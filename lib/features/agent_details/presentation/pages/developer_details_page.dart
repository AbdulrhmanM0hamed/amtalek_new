import 'package:amtalek_new/core/error_widgets/api_error_widget.dart';
import 'package:amtalek_new/core/network/app_state_service.dart';
import 'package:amtalek_new/core/services/service_locator.dart';
import 'package:amtalek_new/core/utils/animations/custom_progress_indcator.dart';
import 'package:amtalek_new/features/agent_details/presentation/cubit/company_details_cubit.dart';
import 'package:amtalek_new/features/agent_details/presentation/cubit/company_reviews_cubit.dart';
import 'package:amtalek_new/features/profile/presentation/favourite_vendors/cubit/vendor_wishlist_cubit.dart';
import 'package:amtalek_new/features/profile/presentation/favourite_vendors/cubit/vendor_wishlist_state.dart';
import 'package:amtalek_new/core/utils/widgets/premium_contact_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:share_plus/share_plus.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../../agents/data/models/agents.dart';
import '../cubit/company_details_state.dart';
import '../cubit/company_projects_cubit.dart';
import '../cubit/project_regions_cubit.dart';
import '../widgets/agent_hero_header.dart';
import '../widgets/agent_about_section.dart';
import '../widgets/agent_properties_section.dart';
import '../widgets/agent_projects_section.dart';
import '../widgets/agent_reviews_section.dart';
import '../widgets/developer_stats_section.dart';
import '../../../../generated/app_localizations.dart';
import '../../../../core/utils/widgets/custom_snackbar.dart';

class DeveloperDetailsPage extends StatelessWidget {
  final int developerId;
  final Agent? initialAgent; // للاستخدام المؤقت أثناء التحميل

  const DeveloperDetailsPage({
    super.key,
    required this.developerId,
    this.initialAgent,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          getIt<CompanyDetailsCubit>()..fetchCompanyDetails(developerId),
      child: _DeveloperDetailsContent(initialAgent: initialAgent),
    );
  }
}

class _DeveloperDetailsContent extends StatefulWidget {
  final Agent? initialAgent;

  const _DeveloperDetailsContent({this.initialAgent});

  @override
  State<_DeveloperDetailsContent> createState() => _DeveloperDetailsPageState();
}

class _DeveloperDetailsPageState extends State<_DeveloperDetailsContent>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  final ScrollController _scrollController = ScrollController();
  bool _isAppBarExpanded = true;
  bool _showBackToTop = false;
  late VendorWishlistCubit _wishlistCubit;

  @override
  void initState() {
    super.initState();
    _wishlistCubit = getIt<VendorWishlistCubit>();

    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _slideController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _fadeController, curve: Curves.easeIn));

    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.1), end: Offset.zero).animate(
          CurvedAnimation(parent: _slideController, curve: Curves.easeOutCubic),
        );

    _fadeController.forward();
    _slideController.forward();

    _scrollController.addListener(() {
      if (_scrollController.offset > 200 && !_showBackToTop) {
        setState(() => _showBackToTop = true);
      } else if (_scrollController.offset <= 200 && _showBackToTop) {
        setState(() => _showBackToTop = false);
      }

      if (_scrollController.offset > 100 && _isAppBarExpanded) {
        setState(() => _isAppBarExpanded = false);
      } else if (_scrollController.offset <= 100 && !_isAppBarExpanded) {
        setState(() => _isAppBarExpanded = true);
      }
    });
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _initFavoriteStatus(Agent agent) {
    if (!_wishlistCubit.isTracked(agent.id)) {
      _wishlistCubit.setInitialFavoriteStatus(agent.id, agent.isFavorite);
    }
    _wishlistCubit.cacheVendorData(agent);
  }

  /// مشاركة المطور
  void _shareDeveloper(Agent agent) {
    final locale = Localizations.localeOf(context).languageCode;
    final slug = agent.slug;
    final developerUrl = 'https://amtalek-website-version-2.vercel.app/$locale/agencies/$slug';
    final shareText = '${agent.companyName}\n\n$developerUrl';
    
    Share.share(
      
      shareText,
      subject: agent.companyName,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CompanyDetailsCubit, CompanyDetailsState>(
      builder: (context, state) {
        // عرض shimmer أثناء التحميل
        if (state is CompanyDetailsLoading) {
          return Scaffold(body: const CustomProgressIndicator(size: 100));
        }

        // عرض خطأ
        if (state is CompanyDetailsError) {
          return Scaffold(
            body: ApiErrorWidget(
              exception: state.exception,
              onRetry: () => context.read<CompanyDetailsCubit>().retry(
                widget.initialAgent?.id ?? 0,
              ),
            ),
          );
        }

        // استخدام البيانات المحملة أو البيانات الأولية
        final agent = state is CompanyDetailsLoaded
            ? state.company
            : widget.initialAgent;

        // Initialize favorite state from agent data
        if (agent != null) {
          _initFavoriteStatus(agent);
        }

        if (agent == null) {
          return Scaffold(
            body: Center(
              child: Text(AppLocalizations.of(context)!.no_data_available),
            ),
          );
        }

        return Scaffold(
          backgroundColor: Colors.grey[50],
          body: Stack(
            children: [
              CustomScrollView(
                controller: _scrollController,
                slivers: [
                  _buildSliverAppBar(agent),

                  SliverToBoxAdapter(
                    child: FadeTransition(
                      opacity: _fadeAnimation,
                      child: SlideTransition(
                        position: _slideAnimation,
                        child: Column(
                          children: [
                            DeveloperStatsSection(agent: agent),
                            AgentAboutSection(agent: agent, isDeveloper: true),
                            AgentPropertiesSection(agent: agent, isDeveloper: true),

                            // Projects Section - only for developers
                            if (agent.isDeveloper)
                              MultiBlocProvider(
                                providers: [
                                  BlocProvider(
                                    create: (context) =>
                                        getIt<CompanyProjectsCubit>()
                                          ..fetchProjects(
                                            vendorId: agent.id,
                                            limit: 10,
                                          ),
                                  ),
                                  BlocProvider(
                                    create: (context) =>
                                        getIt<ProjectRegionsCubit>()
                                          ..fetchRegions(vendorId: agent.id),
                                  ),
                                ],
                                child: AgentProjectsSection(agent: agent),
                              ),


                            // Reviews Section
                            BlocProvider(
                              create: (context) => getIt<CompanyReviewsCubit>(),
                              child: AgentReviewsSection(agent: agent),
                            ),
                            if (!getIt<AppStateService>()
                                .isDeveloperOrBroker()) ...[
                              const SizedBox(height: 250),
                            ] else ...[
                              const SizedBox(height: 32),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              // if (_showBackToTop)
              //   Positioned(
              //     bottom: 100,
              //     right: 20,
              //     child: FloatingActionButton(
              //       mini: true,
              //       onPressed: _scrollToTop,
              //       backgroundColor: AppColors.primary,
              //       child: const Icon(Icons.arrow_upward, color: Colors.white),
              //     ),
              //   ),

              // PremiumContactBar - Hidden for developer/broker
              if (!getIt<AppStateService>().isDeveloperOrBroker())
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 45,
                  child: PremiumContactBar(
                    phone: agent.companyPhone ?? '+20 123 456 7890',
                    email: agent.companyEmail ?? 'info@company.com',
                    whatsapp: agent.companyPhone ?? '+20 123 456 7890',
                    vendorId: agent.id,
                    companyName: agent.companyName,
                    title: AppLocalizations.of(context)!.contact_developer,
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSliverAppBar(Agent agent) {
    return SliverAppBar(
      // Basic properties
      backgroundColor: AppColors.white,
      elevation: 0,
      foregroundColor: AppColors.primary,
      // No default navigation and actions
      automaticallyImplyLeading: false,
      leading: _isAppBarExpanded
          ? null
          : IconButton(
              icon: const Icon(Icons.arrow_back_ios_new),
              onPressed: () => Navigator.pop(context),
            ),

      actions: const [],
      title: _isAppBarExpanded
          ? null
          : Text(
              agent.companyName,
              style: getBoldStyle(
                fontFamily: FontConstant.cairo,
                fontSize: FontSize.size20,
                color: AppColors.black,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
      // Layout properties
      expandedHeight: 300,
      floating: false,
      pinned: true,
      snap: false,

      // Flexible space with custom overlay buttons
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          children: [
            // Background
            AgentHeroHeader(agent: agent),

            // Back button (left side)
            PositionedDirectional(
              top: 20,
              start: 16,
              child: SafeArea(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: .4),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.2),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: IconButton(
                    icon: const Icon(
                      Icons.arrow_back_ios_new,
                      color: Colors.white,
                    ),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
              ),
            ),

            // Favorite button (right side) - Hidden for developer/broker
            if (!getIt<AppStateService>().isDeveloperOrBroker())
              PositionedDirectional(
                top: 20,
                end: 16,
                child: SafeArea(
                  child: BlocConsumer<VendorWishlistCubit, VendorWishlistState>(
                    bloc: _wishlistCubit,
                    listenWhen: (previous, current) {
                      if (current is VendorWishlistAdded) {
                        return current.vendorId == agent.id;
                      }
                      if (current is VendorWishlistRemoved) {
                        return current.vendorId == agent.id;
                      }
                      if (current is VendorWishlistError) {
                        return current.vendorId == agent.id;
                      }
                      return false;
                    },
                    listener: (context, state) {
                      if (state is VendorWishlistAdded &&
                          state.vendorId == agent.id) {
                        CustomSnackbar.showSuccess(
                          context: context,
                          message: AppLocalizations.of(
                            context,
                          )!.developer_added_to_favorites,
                        );
                      } else if (state is VendorWishlistRemoved &&
                          state.vendorId == agent.id) {
                        CustomSnackbar.showWarning(
                          context: context,
                          message: AppLocalizations.of(
                            context,
                          )!.developer_removed_from_favorites,
                        );
                      } else if (state is VendorWishlistError &&
                          state.vendorId == agent.id) {
                        CustomSnackbar.showError(
                          context: context,
                          message: AppLocalizations.of(
                            context,
                          )!.favorites_update_error,
                        );
                      }
                    },
                    buildWhen: (previous, current) {
                      if (current is VendorWishlistToggling) {
                        return current.vendorId == agent.id;
                      }
                      if (current is VendorWishlistAdded) {
                        return current.vendorId == agent.id;
                      }
                      if (current is VendorWishlistRemoved) {
                        return current.vendorId == agent.id;
                      }
                      if (current is VendorWishlistError) {
                        return current.vendorId == agent.id;
                      }
                      return false;
                    },
                    builder: (context, state) {
                      final isLoading =
                          state is VendorWishlistToggling &&
                          state.vendorId == agent.id;
                      final isFavorite = _wishlistCubit.isFavorite(agent.id);
                      return Container(
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: .4),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.2),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: IconButton(
                          icon: isLoading
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      Colors.white,
                                    ),
                                  ),
                                )
                              : Icon(
                                  isFavorite
                                      ? Icons.favorite
                                      : Icons.favorite_border,
                                  color: isFavorite
                                      ? AppColors.errorRed
                                      : Colors.white,
                                ),
                          onPressed: isLoading
                              ? null
                              : () => _wishlistCubit.toggleWishlist(
                                  agent.id,
                                  vendorData: agent,
                                ),
                        ),
                      );
                    },
                  ),
                ),
              ),

            // Share button - position changes based on favorite button visibility
            PositionedDirectional(
              top: 20,
              end: getIt<AppStateService>().isDeveloperOrBroker() ? 16 : 70,
              child: SafeArea(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: .4),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.2),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.share, color: Colors.white),
                    onPressed: () => _shareDeveloper(agent),
                  ),
                ),
              ),
            ),
          ],
        ),
        // title: _isAppBarExpanded
        //     ? null
        //     : Text(
        //         agent.companyName,
        //         style: getBoldStyle(
        //           fontFamily: FontConstant.cairo,
        //           fontSize: FontSize.size16,
        //           color: Colors.white,
        //         ),
        //         maxLines: 1,
        //         overflow: TextOverflow.ellipsis,
        //       ),
        centerTitle: true,
        titlePadding: const EdgeInsets.only(left: 16, right: 72, bottom: 16),
        collapseMode: CollapseMode.parallax,
      ),
    );
  }
}
