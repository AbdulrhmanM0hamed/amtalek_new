import 'package:amtalek_new/core/network/app_state_service.dart';
import 'package:amtalek_new/core/utils/widgets/premium_contact_bar.dart';
import 'package:amtalek_new/core/utils/widgets/custom_snackbar.dart';
import 'package:amtalek_new/features/property_details/presentation/widgets/property_owner_card_new.dart';
import 'package:amtalek_new/features/property_details/presentation/widgets/property_action_buttons.dart';
import 'package:amtalek_new/features/property_details/presentation/widgets/property_autocad_section.dart';
import 'package:amtalek_new/features/property_details/presentation/widgets/property_map_section.dart';
import 'package:amtalek_new/features/property_details/presentation/widgets/similar_properties_section.dart';
import 'package:amtalek_new/features/property_details/presentation/cubit/wishlist_cubit.dart';
import 'package:amtalek_new/features/property_details/presentation/cubit/wishlist_state.dart';
import 'package:amtalek_new/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_html/flutter_html.dart' as html_pkg;
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:share_plus/share_plus.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/services/service_locator.dart';
import '../../../home/presentation/widgets/banner_carousel.dart';
import '../../data/models/property_details_model.dart';
import '../widgets/property_image_slider.dart';
import '../widgets/property_specs_card.dart';
import '../widgets/property_features_section.dart';
import '../widgets/property_contact_tabs.dart';

class PropertyDetailsPage extends StatefulWidget {
  final PropertyDetailsModel property;

  const PropertyDetailsPage({super.key, required this.property});

  @override
  State<PropertyDetailsPage> createState() => _PropertyDetailsPageState();
}

class _PropertyDetailsPageState extends State<PropertyDetailsPage> {
  late WishlistCubit _wishlistCubit;
  final ScrollController _scrollController = ScrollController();
  bool _showAppBar = false;
  
  // Threshold for showing app bar (after image slider height)
  static const double _scrollThreshold = 250.0;

  @override
  void initState() {
    super.initState();
    _wishlistCubit = getIt<WishlistCubit>();
    // Set initial status in cubit only if not already tracked
    if (!_wishlistCubit.isTracked(widget.property.id)) {
      _wishlistCubit.setInitialFavoriteStatus(
        widget.property.id,
        widget.property.isFav,
      );
    }
    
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
    super.dispose();
  }

  /// الحصول على عنوان شريط التواصل حسب نوع المالك
  String _getContactBarTitle() {
    final l10n = AppLocalizations.of(context)!;
    final owner = widget.property.owner;
    if (owner == null) return l10n.contactAgency;
    
    final vendorType = owner.vendorType.toLowerCase();
    if (vendorType == 'developer') {
      return l10n.contact_developer;
    } else if (vendorType == 'user') {
      return l10n.contactOwner;
    } else {
      // broker
      return l10n.contact_company;
    }
  }

  /// مشاركة العقار
  void _shareProperty() {
    final locale = Localizations.localeOf(context).languageCode;
    final slug = widget.property.slug;
    final propertyUrl = 'https://amtalek-website-version-2.vercel.app/$locale/properties/$slug';
    final shareText = '${widget.property.title}\n\n$propertyUrl';
    
    Share.share(
      shareText,
      subject: widget.property.title,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<WishlistCubit, WishlistState>(
      bloc: _wishlistCubit,
      listenWhen: (previous, current) {
        final propertyId = widget.property.id;
        if (current is WishlistAdded && current.propertyId == propertyId) {
          return true;
        }
        if (current is WishlistRemoved && current.propertyId == propertyId) {
          return true;
        }
        if (current is WishlistError && current.propertyId == propertyId) {
          return true;
        }
        return false;
      },
      listener: (context, state) {
        final propertyId = widget.property.id;
        final l10n = AppLocalizations.of(context)!;
        if (state is WishlistAdded && state.propertyId == propertyId) {
          CustomSnackbar.showSuccess(
            context: context,
            message: l10n.property_added_to_wishlist,
          );
        } else if (state is WishlistRemoved && state.propertyId == propertyId) {
          CustomSnackbar.showWarning(
            context: context,
            message: l10n.property_removed_from_wishlist,
          );
        } else if (state is WishlistError && state.propertyId == propertyId) {
          CustomSnackbar.showError(context: context, message: state.message);
        }
      },
      child: Scaffold(
        body: Stack(
          children: [
            // Main Content
            CustomScrollView(
              controller: _scrollController,
              slivers: [
                // Image Slider with extra space for floating card
                SliverToBoxAdapter(
                  child: Stack(
                    clipBehavior:
                        Clip.none, // السماح للعناصر بالظهور خارج حدود الـ Stack
                    children: [
                      PropertyImageSlider(
                        images: widget.property.sliders
                            .map((s) => s.image)
                            .toList(),
                      ),
                      // Floating Price Card positioned over the image
                      Positioned(
                        bottom: -40, // نصف الكارت خارج الصورة
                        left: 0,
                        right: 0,
                        child: Container(
                          width: double.infinity,
                          margin: const EdgeInsets.symmetric(horizontal: 16),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.10),
                                blurRadius: 10,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: _buildPriceContent(),
                        ),
                      ),
                    ],
                  ),
                ),

                // Extra space to compensate for the floating card
                SliverToBoxAdapter(
                  child: SizedBox(height: 40), // مساحة إضافية للكارت الطائر
                ),

                // Property Info Card
                SliverToBoxAdapter(child: _buildPropertyInfoCard()),

                // Price Section
                //      SliverToBoxAdapter(child: _buildPriceSection()),

                // Location Section
                //     SliverToBoxAdapter(child: _buildLocationSection()),

                // Specs Card - using API data (inputs, category, propertyType)
                if (widget.property.inputs != null ||
                    widget.property.category != null)
                  SliverToBoxAdapter(
                    child: PropertySpecsCard(
                      inputs: widget.property.inputs,
                      category: widget.property.category,
                      propertyType: widget.property.propertyType,
                    ),
                  ),

                // Amenities Section - using API data
                if (widget.property.amenities != null &&
                    widget.property.amenities!.isNotEmpty)
                  SliverToBoxAdapter(
                    child: PropertyFeaturesSection(
                      amenities: widget.property.amenities!,
                    ),
                  ),

                // Description Section
                if (widget.property.description != null)
                  SliverToBoxAdapter(child: _buildDescriptionSection()),
                SliverToBoxAdapter(
                  child: SizedBox(height: 8), // مساحة إضافية للكارت الطائر
                ),
                // Owner Card with Section Header
                if (widget.property.owner != null)
                  SliverToBoxAdapter(child: _buildOwnerSection()),
                SliverToBoxAdapter(
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 12),
                    child: BannerCarousel(
                      bannerImages: const [
                        'https://newdashboard.amtalek.com/public/images/properties/691466eb84028_1762944747.png',
                        'https://newdashboard.amtalek.com/public/images/properties/691466eb84fc9_1762944747.png',
                      ],
                    ),
                  ),
                ),
                // Inline Map Section
                SliverToBoxAdapter(
                  child: PropertyMapSection(
                    locationIframe: widget.property.location,
                    ownerMapIframe: widget.property.owner?.map,
                    propertyTitle: widget.property.title,
                  ),
                ),

                // AutoCAD Slider Section
                SliverToBoxAdapter(
                  child: PropertyAutocadSection(
                    autocads: widget.property.autocads,
                  ),
                ),

                // Action Button (Video only)
                SliverToBoxAdapter(
                  child: PropertyActionButtons(property: widget.property),
                ),

                // Banner Ad

                // Contact Tabs - Hidden for developer/broker
                if (!getIt<AppStateService>().isDeveloperOrBroker())
                  SliverToBoxAdapter(
                    child: PropertyContactTabs(
                      propertyId: widget.property.id,
                      ownerId: widget.property.owner?.id,
                      property: widget.property,
                    ),
                  ),

                // Similar Properties
                SliverToBoxAdapter(
                  child: SimilarPropertiesSection(
                    propertyId: widget.property.id,
                  ),
                ),

                // Bottom spacing for fixed contact bar
                const SliverToBoxAdapter(child: SizedBox(height: 230)),
              ],
            ),

            // Fixed Contact Bar at Bottom - Hidden for developer/broker
            if (!getIt<AppStateService>().isDeveloperOrBroker())
              Positioned(
                bottom: 45,
                left: 0,
                right: 0,
                child: PremiumContactBar(
                  phone: widget.property.owner?.phone ?? '+20 123 456 7890',
                  email: widget.property.owner?.email ?? 'info@amtalek.com',
                  whatsapp:
                      widget.property.owner?.whatsapp ?? '+20 123 456 7890',
                  propertyId: widget.property.id,
                  ownerId: widget.property.owner?.id,
                  companyName: widget.property.owner?.name ?? 'المالك',
                  title: _getContactBarTitle(),
                  leadType: LeadType.property,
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
                      child: BlocBuilder<WishlistCubit, WishlistState>(
                        bloc: _wishlistCubit,
                        buildWhen: (previous, current) {
                          final propertyId = widget.property.id;
                          if (current is WishlistToggling) return current.propertyId == propertyId;
                          if (current is WishlistAdded) return current.propertyId == propertyId;
                          if (current is WishlistRemoved) return current.propertyId == propertyId;
                          if (current is WishlistError) return current.propertyId == propertyId;
                          return false;
                        },
                        builder: (context, state) {
                          final propertyId = widget.property.id;
                          final isLoading = state is WishlistToggling && state.propertyId == propertyId;
                          final isFavorite = _wishlistCubit.isFavorite(propertyId);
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
                                    onPressed: () => _wishlistCubit.toggleWishlist(
                                      propertyId,
                                      propertyData: widget.property.toPropertyCardModel(),
                                    ),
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
                        onPressed: () => _shareProperty(),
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
                icon: Icon(Icons.arrow_back_ios_new, color: AppColors.primary),
                onPressed: () => Navigator.pop(context),
              ),
              
              // Property Title
              Expanded(
                child: Text(
                  widget.property.title,
                  style: getBoldStyle(
                    fontFamily: FontConstant.cairo,
                    fontSize: FontSize.size14,
                    color: AppColors.textPrimary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              
              // Share Button
              IconButton(
                icon: Icon(Icons.share, color: AppColors.primary),
                onPressed: () => _shareProperty(),
              ),
              
              // Favorite Button (hidden for developer/broker)
              if (!isDeveloperOrBroker)
                BlocBuilder<WishlistCubit, WishlistState>(
                  bloc: _wishlistCubit,
                  buildWhen: (previous, current) {
                    final propertyId = widget.property.id;
                    if (current is WishlistToggling) return current.propertyId == propertyId;
                    if (current is WishlistAdded) return current.propertyId == propertyId;
                    if (current is WishlistRemoved) return current.propertyId == propertyId;
                    if (current is WishlistError) return current.propertyId == propertyId;
                    return false;
                  },
                  builder: (context, state) {
                    final propertyId = widget.property.id;
                    final isLoading = state is WishlistToggling && state.propertyId == propertyId;
                    final isFavorite = _wishlistCubit.isFavorite(propertyId);
                    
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
                        color: isFavorite ? Colors.red : AppColors.primary,
                      ),
                      onPressed: () => _wishlistCubit.toggleWishlist(
                        propertyId,
                        propertyData: widget.property.toPropertyCardModel(),
                      ),
                    );
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPropertyInfoCard() {
    return Container(
      margin: const EdgeInsets.all(0),
      padding: const EdgeInsets.all(20),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Priority Badge
          if (widget.property.priority == 'featured')
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFFFD700), Color(0xFFFFA500)],
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.star, color: Colors.white, size: 16),
                  const SizedBox(width: 4),
                  Text(
                    AppLocalizations.of(context)?.featured ?? 'مميز',
                    style: getBoldStyle(
                      fontFamily: FontConstant.cairo,
                      fontSize: FontSize.size12,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 12),
          // Title
          Text(
            widget.property.title,
            style: getBoldStyle(
              fontFamily: FontConstant.cairo,
              fontSize: FontSize.size20,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          // Listing Number & Views
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Icon(Icons.tag, size: 14, color: AppColors.primary),
                    const SizedBox(width: 4),
                    Text(
                      widget.property.listingNumber,
                      style: getMediumStyle(
                        fontFamily: FontConstant.cairo,
                        fontSize: FontSize.size11,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),

              // Container(
              //   padding: const EdgeInsets.symmetric(
              //     horizontal: 10,
              //     vertical: 6,
              //   ),
              //   decoration: BoxDecoration(
              //     color: Colors.grey.withValues(alpha:0.1),
              //     borderRadius: BorderRadius.circular(8),
              //   ),
              //   child: Row(
              //     children: [
              //       const Icon(Icons.visibility, size: 14, color: Colors.grey),
              //       const SizedBox(width: 4),
              //       Text(
              //         '${widget.property.views} مشاهدة',
              //         style: getMediumStyle(
              //           fontFamily: FontConstant.cairo,
              //           fontSize: FontSize.size11,
              //           color: Colors.grey,
              //         ),
              //       ),
              //     ],
              //   ),
              // ),
            ],
          ),

          const SizedBox(height: 16),
          _buildLocationSection(),
        ],
      ),
    );
  }

  Widget _buildLocationSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.red.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.location_on, color: Colors.red, size: 24),
            ),
            const SizedBox(width: 12),
            Text(
              AppLocalizations.of(context)?.location ?? 'الموقع',
              style: getBoldStyle(
                fontFamily: FontConstant.cairo,
                fontSize: FontSize.size18,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            const Icon(Icons.location_city, size: 18, color: Colors.grey),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                widget.property.address,
                style: getMediumStyle(
                  fontFamily: FontConstant.cairo,
                  fontSize: FontSize.size14,
                  color: AppColors.textSecondary,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            _buildLocationChip(Icons.public, widget.property.country),
            const SizedBox(width: 8),
            _buildLocationChip(Icons.location_city, widget.property.city),
            const SizedBox(width: 8),
            _buildLocationChip(Icons.place, widget.property.region),
          ],
        ),
      ],
    );
  }

  Widget _buildLocationChip(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: AppColors.primary),
          const SizedBox(width: 4),
          Text(
            text,
            style: getMediumStyle(
              fontFamily: FontConstant.cairo,
              fontSize: FontSize.size11,
              color: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDescriptionSection() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.1),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColors.primary,
                      AppColors.primary.withValues(alpha: 0.7),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.description,
                  color: Colors.white,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                AppLocalizations.of(context)?.propertyDescription ??
                    'وصف العقار',
                style: getBoldStyle(
                  fontFamily: FontConstant.cairo,
                  fontSize: FontSize.size18,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          html_pkg.Html(
            data: widget.property.description!,
            style: {
              "body": html_pkg.Style(
                margin: html_pkg.Margins.zero,
                padding: html_pkg.HtmlPaddings.zero,
                fontFamily: FontConstant.cairo,
                fontSize: html_pkg.FontSize(14),
                color: AppColors.textPrimary,
                textAlign: TextAlign.justify,
              ),
              "p": html_pkg.Style(margin: html_pkg.Margins.only(bottom: 8)),
              "strong": html_pkg.Style(fontWeight: FontWeight.bold),
            },
          ),
        ],
      ),
    );
  }

  Widget _buildOwnerSection() {
    final l10n = AppLocalizations.of(context)!;
    final owner = widget.property.owner!;
    
    // تحديد عنوان القسم حسب نوع المالك
    String sectionTitle;
    final vendorType = owner.vendorType.toLowerCase();
    if (vendorType == 'developer') {
      sectionTitle = l10n.contact_developer;
    } else if (vendorType == 'user') {
      sectionTitle = l10n.contactOwner;
    } else {
      // broker
      sectionTitle = l10n.contact_company;
    }
    
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.1),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Header
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColors.primary,
                      AppColors.primary.withValues(alpha: 0.7),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.person, color: Colors.white, size: 24),
              ),
              const SizedBox(width: 12),
              Text(
                sectionTitle,
                style: getBoldStyle(
                  fontFamily: FontConstant.cairo,
                  fontSize: FontSize.size18,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Owner Card Content
          PropertyOwnerCardNew(owner: owner, propertyId: widget.property.id),
        ],
      ),
    );
  }

  String _formatPrice(double price) {
    String priceStr = price.toInt().toString();
    String result = '';
    int count = 0;

    // Add commas every 3 digits from right to left
    for (int i = priceStr.length - 1; i >= 0; i--) {
      if (count == 3) {
        result = ',$result';
        count = 0;
      }
      result = priceStr[i] + result;
      count++;
    }

    return result;
  }

  Widget _buildPriceContent() {
    // تحديد نوع العقار (بيع، إيجار، أو كلاهما)
    bool hasSale =
        widget.property.salePrice != null && widget.property.salePrice! > 0;
    bool hasRent =
        widget.property.rentPrice != null && widget.property.rentPrice! > 0;

    if (hasSale && hasRent) {
      // عرض كلا السعرين
      return IntrinsicHeight(
        child: Row(
          children: [
            // قسم البيع
            Expanded(
              child: _buildPriceSection(
                icon: FontAwesomeIcons.handHoldingDollar,
                iconColor: AppColors.green,
                label: AppLocalizations.of(context)?.forSale ?? 'للبيع',
                price: _formatPrice(widget.property.salePrice!),
                currency: widget.property.currency,
              ),
            ),

            // فاصل عمودي
            Container(
              width: 1,
              margin: const EdgeInsets.symmetric(horizontal: 12),
              color: AppColors.shimmerBase,
            ),

            // قسم الإيجار
            Expanded(
              child: _buildPriceSection(
                icon: FontAwesomeIcons.key,
                iconColor: AppColors.brightOrange,
                label: AppLocalizations.of(context)?.forRent ?? 'للإيجار',
                price: _formatPrice(widget.property.rentPrice!),
                currency: widget.property.currency,
                duration: widget.property.rentDuration ?? 'شهرياً',
              ),
            ),
          ],
        ),
      );
    } else if (hasSale) {
      // عرض سعر البيع فقط
      return _buildPriceSection(
        icon: FontAwesomeIcons.handHoldingDollar,
        iconColor: AppColors.green,
        label: AppLocalizations.of(context)?.forSale ?? 'للبيع',
        price: _formatPrice(widget.property.salePrice!),
        currency: widget.property.currency,
        isFullWidth: true,
      );
    } else if (hasRent) {
      // عرض سعر الإيجار فقط
      return _buildPriceSection(
        icon: FontAwesomeIcons.key,
        iconColor: AppColors.brightOrange,
        label: AppLocalizations.of(context)?.forRent ?? 'للإيجار',
        price: _formatPrice(widget.property.rentPrice!),
        currency: widget.property.currency,
        duration: widget.property.rentDuration ?? 'شهرياً',
        isFullWidth: true,
      );
    } else {
      return const SizedBox.shrink();
    }
  }

  /// تحويل اسم العملة العربى فقط إلى الاختصار
  String _formatCurrency(String currency) {
    if (currency == 'جنيه مصرى' || currency == 'جنيه مصري') {
      return 'ج.م';
    } else if (currency == 'ريال سعودي' || currency == 'ريال سعودى') {
      return 'ر.س';
    } else if (currency == 'درهم إماراتي' || currency == 'درهم اماراتي') {
      return 'د.إ';
    } else if (currency == 'دولار أمريكي' || currency == 'دولار امريكي') {
      return '\$';
    }
    return currency;
  }

  /// تحويل مدة الإيجار إلى النص المناسب
  String _getRentDurationText(String duration) {
    final lowerDuration = duration.toLowerCase();
    final l10n = AppLocalizations.of(context);
    if (lowerDuration.contains('monthly')) {
      return l10n?.monthly ?? 'شهرياً';
    } else if (lowerDuration.contains('yearly')) {
      return l10n?.yearly ?? 'سنوياً';
    } else if (lowerDuration.contains('daily')) {
      return l10n?.daily ?? 'يومياً';
    } else if (lowerDuration.contains('weekly')) {
      return l10n?.weekly ?? 'أسبوعياً';
    } else if (lowerDuration.contains('3_months')) {
      return l10n?.monthly3Months ?? '3 أشهر';
    } else if (lowerDuration.contains('6_months')) {
      return l10n?.monthly6Months ?? '6 أشهر';
    } else if (lowerDuration.contains('9_months')) {
      return l10n?.monthly9Months ?? '9 أشهر';
    } else if (lowerDuration.contains('12_months')) {
      return l10n?.monthly12Months ?? '12 أشهر';
    }
    return duration;
  }

  Widget _buildPriceSection({
    required IconData icon,
    required Color iconColor,
    required String label,
    required String price,
    required String currency,
    String? duration,
    bool isFullWidth = false,
  }) {
    return Row(
      mainAxisAlignment: isFullWidth
          ? MainAxisAlignment.center
          : MainAxisAlignment.start,
      children: [
        // أيقونة السعر
        Container(
          padding: const EdgeInsets.all(9),
          decoration: BoxDecoration(
            color: iconColor.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: FaIcon(icon, color: iconColor, size: 18),
        ),

        const SizedBox(width: 8),

        // معلومات السعر
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // تسمية نوع السعر
              Text(
                label,
                style: getBoldStyle(
                  fontFamily: FontConstant.cairo,
                  fontSize: FontSize.size18,
                  color: iconColor,
                ),
              ),

              const SizedBox(height: 2),

              // السعر والعملة - عرض كامل مع تصغير تلقائي للأسعار الكبيرة
              Builder(
                builder: (context) {
                  // حساب حجم الخط المناسب بناءً على طول السعر
                  final priceText = '$price ${_formatCurrency(currency)}';
                  double fontSize = FontSize.size20;
                  if (priceText.length > 15) {
                    fontSize = FontSize.size14;
                  } else if (priceText.length > 12) {
                    fontSize = FontSize.size19;
                  } else if (priceText.length > 10) {
                    fontSize = FontSize.size18;
                  }
                  return Text(
                    priceText,
                    style: getBoldStyle(
                      fontFamily: FontConstant.cairo,
                      fontSize: fontSize,
                      color: AppColors.textPrimary,
                    ),
                    maxLines: 1,
                  );
                },
              ),

              // مدة الإيجار (إن وجدت)
              if (duration != null) ...[
                const SizedBox(height: 2),
                Text(
                  _getRentDurationText(duration),
                  style: getRegularStyle(
                    fontFamily: FontConstant.cairo,
                    fontSize: FontSize.size12,
                    color: AppColors.textLight70,
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
