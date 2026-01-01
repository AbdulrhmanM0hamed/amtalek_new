import 'package:amtalek_new/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:share_plus/share_plus.dart';
import '../../../../core/network/app_state_service.dart';
import '../../../../core/services/service_locator.dart';
import '../../../../core/utils/animations/scroll_animation_widget.dart';
import '../../../../core/utils/widgets/premium_contact_bar.dart';
import '../../../../core/utils/widgets/custom_snackbar.dart';
import '../../../home/presentation/widgets/banner_carousel.dart';
import '../../../projects/presentation/cubit/project_wishlist_cubit.dart';
import '../../../projects/presentation/cubit/project_wishlist_state.dart';
import '../../data/models/project_details_response.dart';
import '../../data/models/project_specs_response.dart';
import '../widgets/project_image_slider_new.dart';
import '../widgets/project_header_card_new.dart';
import '../widgets/project_price_section.dart';
import '../widgets/installment_plans_section.dart';
import '../widgets/project_developer_card.dart';
import '../widgets/project_map_section.dart';
import '../widgets/project_master_plan_section.dart';
import '../widgets/project_details_info_section.dart';
import '../widgets/project_amenities_section.dart';
import '../widgets/project_description_section.dart';
import '../widgets/project_properties_section.dart';
import '../../data/models/project_model.dart';

class ProjectDetailsContent extends StatefulWidget {
  final ProjectDetailsData details;
  final List<String> sliderImages;
  final String description;
  final ProjectSpecsData? specs;

  const ProjectDetailsContent({
    super.key,
    required this.details,
    required this.sliderImages,
    required this.description,
    this.specs,
  });

  @override
  State<ProjectDetailsContent> createState() => _ProjectDetailsContentState();
}

class _ProjectDetailsContentState extends State<ProjectDetailsContent>
    with SingleTickerProviderStateMixin {
  final ScrollController _scrollController = ScrollController();
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  bool _showAppBar = false;
  
  // Threshold for showing app bar (after image slider height)
  static const double _scrollThreshold = 250.0;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    _animationController.forward();
    
    // Listen to scroll changes
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    final shouldShowAppBar = _scrollController.offset > _scrollThreshold;
    if (shouldShowAppBar != _showAppBar) {
      setState(() {
        _showAppBar = shouldShowAppBar;
      });
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  /// مشاركة المشروع
  void _shareProject() {
    final locale = Localizations.localeOf(context).languageCode;
    final slug = widget.details.slug;
    final projectUrl = 'https://amtalek-website-version-2.vercel.app/$locale/projects/$slug';
    final shareText = '${widget.details.name}\n\n$projectUrl';
    
    Share.share(
      shareText,
      subject: widget.details.name,
    );
  }

  @override
  Widget build(BuildContext context) {
    final specs = widget.specs;
    final companyData = specs?.companyData;

    return BlocProvider.value(
      value: getIt<ProjectWishlistCubit>(),
      child: Stack(
        children: [
          FadeTransition(
            opacity: _fadeAnimation,
            child: CustomScrollView(
              controller: _scrollController,
              slivers: [
                // Image Slider
                SliverToBoxAdapter(
                  child: ProjectImageSliderNew(
                    images: widget.sliderImages,
                    projectName: widget.details.name,
                  ),
                ),

                // Header Card
                SliverToBoxAdapter(
                  child: ScrollAnimationWidget(
                    delay: 100,
                    animationType: AnimationType.fadeSlideUp,
                    child: ProjectHeaderCardNew(
                      projectName: widget.details.name,
                      address: widget.details.address,
                      location: widget.details.fullLocation,
                      listingNumber: widget.details.listingNumber,
                      views: widget.details.views,
                    ),
                  ),
                ),

                // Price Section
                SliverToBoxAdapter(
                  child: ScrollAnimationWidget(
                    delay: 200,
                    animationType: AnimationType.fadeSlideUp,
                    child: ProjectPriceSection(
                      startingPrice: widget.details.developerPrice,
                      resalePrice: widget.details.resalePrice,
                      currency: 'ج.م',
                    ),
                  ),
                ),

                // Installment Plans
                if (specs != null && specs.paymentPlans.isNotEmpty)
                  SliverToBoxAdapter(
                    child: ScrollAnimationWidget(
                      delay: 300,
                      animationType: AnimationType.fadeSlideLeft,
                      child: InstallmentPlansSection(
                        paymentPlans: specs.paymentPlans,
                      ),
                    ),
                  ),
                // Project Details Info
                SliverToBoxAdapter(
                  child: ScrollAnimationWidget(
                    delay: 600,
                    animationType: AnimationType.fadeSlideRight,
                    child: ProjectDetailsInfoSection(
                      status: widget.details.status,
                      deliveryDate: widget.details.deliveryDate,
                      totalUnits: widget.details.totalUnits,
                      greenArea: widget.details.greenArea,
                      propertiesCount: widget.details.propertiesCount,
                    ),
                  ),
                ),
                // Developer Card
                if (companyData != null)
                  SliverToBoxAdapter(
                    child: ScrollAnimationWidget(
                      delay: 400,
                      animationType: AnimationType.fadeSlideUp,
                      child: ProjectDeveloperCard(
                        developer: ProjectDeveloper(
                          id: companyData.id.toString(),
                          name: companyData.companyName,
                          logo: companyData.logo,
                          description: companyData.bio,
                          phone: companyData.companyPhone,
                          email: companyData.companyEmail,
                          whatsapp: companyData.companyPhone,
                        ),
                      ),
                    ),
                  ),

                // Action Buttons (Map & Master Plan)
                if (specs != null && specs.masterPlan.isNotEmpty)
                  SliverToBoxAdapter(
                    child: ScrollAnimationWidget(
                      delay: 500,
                      animationType: AnimationType.fadeSlideUp,
                      child: ProjectMasterPlanSection(
                        masterPlanImages: specs.masterPlan
                            .map((e) => e.image)
                            .toList(),
                      ),
                    ),
                  ),

                // Map Section
                if (companyData != null &&
                    companyData.map != null &&
                    companyData.map!.isNotEmpty)
                  SliverToBoxAdapter(
                    child: ScrollAnimationWidget(
                      delay: 550,
                      animationType: AnimationType.fadeSlideUp,
                      child: ProjectMapSection(
                        mapIframe: companyData.map,
                        projectTitle: widget.details.name,
                      ),
                    ),
                  ),

                // Amenities
                if (specs != null && specs.amenities.isNotEmpty)
                  SliverToBoxAdapter(
                    child: ScrollAnimationWidget(
                      delay: 700,
                      animationType: AnimationType.fadeSlideUp,
                      child: ProjectAmenitiesSection(
                        amenities: specs.amenities,
                      ),
                    ),
                  ),

                // Banner Ad
                const SliverToBoxAdapter(
                  child: ScrollAnimationWidget(
                    delay: 800,
                    animationType: AnimationType.fadeScale,
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 12),
                      child: BannerCarousel(
                        bannerImages: [
                          'https://newdashboard.amtalek.com/public/images/properties/691466eb84028_1762944747.png',
                          'https://newdashboard.amtalek.com/public/images/properties/691466eb84fc9_1762944747.png',
                        ],
                      ),
                    ),
                  ),
                ),

                // Description Section
                if (widget.description.isNotEmpty)
                  SliverToBoxAdapter(
                    child: ScrollAnimationWidget(
                      delay: 900,
                      animationType: AnimationType.fadeSlideUp,
                      child: ProjectDescriptionSection(
                        description: widget.description,
                      ),
                    ),
                  ),

                // Project Properties Section
                SliverToBoxAdapter(
                  child: ScrollAnimationWidget(
                    delay: 1000,
                    animationType: AnimationType.fadeSlideUp,
                    child: ProjectPropertiesSection(
                      projectId: widget.details.id,
                      projectName: widget.details.name,
                    ),
                  ),
                ),

                // Bottom Spacing
                const SliverToBoxAdapter(child: SizedBox(height: 230)),
              ],
            ),
          ),

          // Fixed Contact Bar at Bottom
          if (companyData != null)
            Positioned(
              bottom: 45,
              left: 0,
              right: 0,
              child: PremiumContactBar(
                title: AppLocalizations.of(context)!.contact_developer,
                phone: companyData.companyPhone,
                email: companyData.companyEmail,
                whatsapp: companyData.companyPhone,
                vendorId: companyData.id,
                companyName: companyData.companyName,
              ),
            ),

          // Fixed Back Button (visible when NOT scrolled)
          PositionedDirectional(
            top: 20,
            start: 16,
            child: SafeArea(
              child: AnimatedOpacity(
                opacity: _showAppBar ? 0.0 : 1.0,
                duration: const Duration(milliseconds: 200),
                child: IgnorePointer(
                  ignoring: _showAppBar,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha:0.4),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha:0.2),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Fixed Favorite Button (visible when NOT scrolled) - Hidden for developer/broker
          if (!getIt<AppStateService>().isDeveloperOrBroker())
            PositionedDirectional(
              top: 20,
              end: 16,
              child: SafeArea(
                child: AnimatedOpacity(
                  opacity: _showAppBar ? 0.0 : 1.0,
                  duration: const Duration(milliseconds: 200),
                  child: IgnorePointer(
                    ignoring: _showAppBar,
                    child: BlocConsumer<ProjectWishlistCubit, ProjectWishlistState>(
                      listenWhen: (previous, current) {
                        final projectId = widget.details.id;
                        if (current is ProjectWishlistAdded) return current.projectId == projectId;
                        if (current is ProjectWishlistRemoved) return current.projectId == projectId;
                        if (current is ProjectWishlistError) return current.projectId == projectId;
                        return false;
                      },
                      listener: (context, state) {
                        final projectId = widget.details.id;
                        final loc = AppLocalizations.of(context)!;
                        if (state is ProjectWishlistAdded && state.projectId == projectId) {
                          CustomSnackbar.showSuccess(
                            context: context,
                            message: loc.project_added_to_wishlist,
                          );
                        } else if (state is ProjectWishlistRemoved && state.projectId == projectId) {
                          CustomSnackbar.showWarning(
                            context: context,
                            message: loc.project_removed_from_wishlist,
                          );
                        } else if (state is ProjectWishlistError && state.projectId == projectId) {
                          CustomSnackbar.showError(
                            context: context,
                            message: state.message,
                          );
                        }
                      },
                      buildWhen: (previous, current) {
                        final projectId = widget.details.id;
                        if (current is ProjectWishlistToggling) return current.projectId == projectId;
                        if (current is ProjectWishlistAdded) return current.projectId == projectId;
                        if (current is ProjectWishlistRemoved) return current.projectId == projectId;
                        if (current is ProjectWishlistError) return current.projectId == projectId;
                        return false;
                      },
                      builder: (context, state) {
                        final projectId = widget.details.id;
                        final wishlistCubit = context.read<ProjectWishlistCubit>();
                        final isLoading = state is ProjectWishlistToggling && state.projectId == projectId;
                        final isFavorite = wishlistCubit.isFavorite(projectId) || widget.details.isFav;
                        
                        return Container(
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha:0.4),
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha:0.2),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: isLoading
                              ? const Padding(
                                  padding: EdgeInsets.all(12),
                                  child: SizedBox(
                                    width: 24,
                                    height: 24,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: Colors.white,
                                    ),
                                  ),
                                )
                              : IconButton(
                                  icon: Icon(
                                    isFavorite ? Icons.favorite : Icons.favorite_border,
                                    color: isFavorite ? Colors.red : Colors.white,
                                  ),
                                  onPressed: () => wishlistCubit.toggleWishlist(projectId),
                                ),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),

          // Fixed Share Button (visible when NOT scrolled)
          PositionedDirectional(
            top: 20,
            end: getIt<AppStateService>().isDeveloperOrBroker() ? 16 : 70,
            child: SafeArea(
              child: AnimatedOpacity(
                opacity: _showAppBar ? 0.0 : 1.0,
                duration: const Duration(milliseconds: 200),
                child: IgnorePointer(
                  ignoring: _showAppBar,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha:0.4),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha:0.2),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.share, color: Colors.white),
                      onPressed: _shareProject,
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Animated App Bar (visible when scrolled)
          AnimatedPositioned(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            top: _showAppBar ? 0 : -100,
            left: 0,
            right: 0,
            child: _buildScrolledAppBar(),
          ),
        ],
      ),
    );
  }

  Widget _buildScrolledAppBar() {
    final isDeveloperOrBroker = getIt<AppStateService>().isDeveloperOrBroker();
    
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: SafeArea(
        bottom: false,
        child: Container(
          height: 56,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            children: [
              // Back Button
              IconButton(
                icon: Icon(Icons.arrow_back_ios_new, color: Theme.of(context).primaryColor),
                onPressed: () => Navigator.pop(context),
              ),
              
              // Project Title
              Expanded(
                child: Text(
                  widget.details.name,
                  style: const TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              
              // Share Button
              IconButton(
                icon: Icon(Icons.share, color: Theme.of(context).primaryColor),
                onPressed: _shareProject,
              ),
              
              // Favorite Button (hidden for developer/broker)
              if (!isDeveloperOrBroker)
                BlocBuilder<ProjectWishlistCubit, ProjectWishlistState>(
                  buildWhen: (previous, current) {
                    final projectId = widget.details.id;
                    if (current is ProjectWishlistToggling) return current.projectId == projectId;
                    if (current is ProjectWishlistAdded) return current.projectId == projectId;
                    if (current is ProjectWishlistRemoved) return current.projectId == projectId;
                    if (current is ProjectWishlistError) return current.projectId == projectId;
                    return false;
                  },
                  builder: (context, state) {
                    final projectId = widget.details.id;
                    final wishlistCubit = context.read<ProjectWishlistCubit>();
                    final isLoading = state is ProjectWishlistToggling && state.projectId == projectId;
                    final isFavorite = wishlistCubit.isFavorite(projectId) || widget.details.isFav;
                    
                    if (isLoading) {
                      return const Padding(
                        padding: EdgeInsets.all(12),
                        child: SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                          ),
                        ),
                      );
                    }
                    
                    return IconButton(
                      icon: Icon(
                        isFavorite ? Icons.favorite : Icons.favorite_border,
                        color: isFavorite ? Colors.red : Theme.of(context).primaryColor,
                      ),
                      onPressed: () => wishlistCubit.toggleWishlist(projectId),
                    );
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }
}
