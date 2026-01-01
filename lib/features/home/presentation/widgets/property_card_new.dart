import 'package:amtalek_new/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../core/network/app_state_service.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../../../core/utils/navigation/custom_page_route.dart';
import '../../../../core/utils/widgets/custom_snackbar.dart';
import '../../../../core/models/property_card_model.dart';
import '../../../../core/services/service_locator.dart';
import '../../../property_details/presentation/cubit/wishlist_cubit.dart';
import '../../../property_details/presentation/cubit/wishlist_state.dart';
import '../../../property_details/presentation/pages/property_details_wrapper.dart';

class PropertyCardNew extends StatefulWidget {
  final PropertyCardModel property;

  const PropertyCardNew({super.key, required this.property});

  @override
  State<PropertyCardNew> createState() => _PropertyCardNewState();
}

class _PropertyCardNewState extends State<PropertyCardNew> {
  late WishlistCubit _wishlistCubit;

  /// Abbreviations map for input keys (Arabic -> Short Arabic, English -> Short English)
  static const Map<String, Map<String, String>> _inputAbbreviations = {
    // id: 1 - إجمالي مساحة العقار
    'إجمالي مساحة العقار': {'ar': 'م²', 'en': 'm²'},
    'Total Property Size': {'ar': 'م²', 'en': 'm²'},
    // id: 2 - مساحة الأرض بالمتر
    'مساحة الأرض بالمتر': {'ar': 'م² أرض  ', 'en': ' m² Land'},
    'Land Area Per meter': {'ar': 'م² أرض ', 'en': 'm² Land'},
    // id: 3 - عدد الطوابق
    'عدد الطوابق': {'ar': 'طابق', 'en': 'Floors'},
    'No Floors': {'ar': 'طابق', 'en': 'Floors'},
    // id: 4 - عدد صالات الاستقبال
    'عدد صالات الاستقبال': {'ar': 'صالة', 'en': 'Rec.'},
    'Reception Pieces': {'ar': 'صالة', 'en': 'Rec.'},
    // id: 5 - عدد غرف النوم
    'عدد غرف النوم': {'ar': 'غرفة', 'en': 'Beds'},
    'BedRooms No': {'ar': 'غرفة', 'en': 'Beds'},
    // id: 6 - عدد المطابخ
    'عدد المطابخ': {'ar': 'مطبخ', 'en': 'Kit.'},
    'Kitchens No': {'ar': 'مطبخ', 'en': 'Kit.'},
    // id: 7 - عدد غرف المعيشة
    'عدد غرف المعيشة': {'ar': 'معيشة', 'en': 'Living'},
    'Living Room': {'ar': 'معيشة', 'en': 'Living'},
    // id: 8 - عدد الحمامات
    'عدد الحمامات': {'ar': 'حمام', 'en': 'Baths'},
    'BathRoom No': {'ar': 'حمام', 'en': 'Baths'},
    // id: 9 - رقم المبنى
    'رقم المبنى': {'ar': 'مبنى', 'en': 'Bldg'},
    'Building Number': {'ar': 'مبنى', 'en': 'Bldg'},
    // id: 10 - رقم الطابق
    'رقم الطابق': {'ar': 'طابق', 'en': 'Floor'},
    'Floor Number': {'ar': 'طابق', 'en': 'Floor'},
    // id: 11 - رقم الشقة
    'رقم الشقة': {'ar': 'شقة', 'en': 'Apt'},
    'Apartment Number': {'ar': 'شقة', 'en': 'Apt'},
    // id: 12 - يوجد جراج
    'يوجد جراج': {'ar': 'جراج', 'en': 'Garage'},
    'Have Garage': {'ar': 'جراج', 'en': 'Garage'},
  };

  /// Get abbreviated key based on locale
  String _getAbbreviatedKey(String key, BuildContext context) {
    final locale = Localizations.localeOf(context).languageCode;
    final abbreviation = _inputAbbreviations[key];
    if (abbreviation != null) {
      return abbreviation[locale] ?? abbreviation['ar'] ?? key;
    }
    // If no abbreviation found, return first 6 characters
    return key.length > 6 ? '${key.substring(0, 6)}..' : key;
  }

  @override
  void initState() {
    super.initState();
    _wishlistCubit = getIt<WishlistCubit>();
    // Set initial status in cubit only if not already tracked
    final propertyId = int.tryParse(widget.property.id) ?? 0;
    if (propertyId > 0 && !_wishlistCubit.isTracked(propertyId)) {
      _wishlistCubit.setInitialFavoriteStatus(
        propertyId,
        widget.property.isFav,
      );
    }
  }

  PropertyCardModel get property => widget.property;

  /// Format currency with abbreviation and rent duration
  String _formatCurrency(String currency, String listingType) {
    String formattedCurrency = currency;

    // Apply abbreviations for common currencies
    if (currency == 'جنيه مصرى' || currency == 'جنيه مصري') {
      formattedCurrency = 'ج.م';
    } else if (currency == 'ريال سعودي' || currency == 'ريال سعودى') {
      formattedCurrency = 'ر.س';
    } else if (currency == 'درهم إماراتي' || currency == 'درهم اماراتي') {
      formattedCurrency = 'د.إ';
    } else if (currency == 'دولار أمريكي' || currency == 'دولار امريكي') {
      formattedCurrency = '\$';
    }

    // Add monthly suffix for rent properties
    if (listingType == 'for_rent') {
      return '$formattedCurrency/شهرياً';
    }

    return formattedCurrency;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          PageRoutes.slideAuto(
            page: PropertyDetailsWrapper(
              propertyId: int.tryParse(property.id) ?? 0,
            ),
            context: context,
          ),
        );
      },
      child: Container(
        width: 320,
        decoration: BoxDecoration(
          color: Colors.grey[20],
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: property.isFeatured
                ? const Color.fromARGB(208, 252, 224, 64)
                : AppColors.primary.withValues(alpha: .2),
            width: 3,
          ),
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image Section with Badges
            Stack(
              children: [
                // Property Image
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                  child: CachedNetworkImage(
                    imageUrl: property.imageUrl,
                    height: 160,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Shimmer.fromColors(
                      baseColor: AppColors.shimmerBase,
                      highlightColor: AppColors.shimmerHighlight,
                      child: Container(color: AppColors.white),
                    ),
                    errorWidget: (context, url, error) => Container(
                      color: AppColors.lightGray,
                      child: const Icon(Icons.error, color: AppColors.grey),
                    ),
                  ),
                ),

                // Gradient Overlay
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(20),
                        topRight: Radius.circular(20),
                      ),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withValues(alpha: 0.7),
                        ],
                        stops: const [0.5, 1.0],
                      ),
                    ),
                  ),
                ),

                // Featured Badge
                if (property.isFeatured)
                  PositionedDirectional(
                    top: 14,
                    start: 14,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 7,
                      ),

                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 255, 217, 0),
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: const Color.fromARGB(208, 252, 224, 64),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.workspace_premium,
                            color: AppColors.black,
                            size: 16,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            AppLocalizations.of(context)!.property_featured,
                            style: getBoldStyle(
                              fontSize: FontSize.size12,
                              fontFamily: FontConstant.cairo,
                              color: AppColors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                // Top Badges Row
                PositionedDirectional(
                  bottom: 14,
                  end: 14,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Listing Type Badge (Left)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: property.listingType == 'for_sale'
                                ? [
                                    const Color(0xFF10B981),
                                    const Color(0xFF059669),
                                  ]
                                : [
                                    const Color(0xFFFF6B35),
                                    const Color(0xFFE55100),
                                  ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color:
                                  (property.listingType == 'for_sale'
                                          ? const Color(0xFF10B981)
                                          : const Color(0xFFFF6B35))
                                      .withValues(alpha: 0.4),
                              blurRadius: 8,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: FaIcon(
                                property.listingType == 'for_sale'
                                    ? FontAwesomeIcons.handHoldingDollar
                                    : FontAwesomeIcons.key,
                                color: Colors.white,
                                size: 14,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              _getLocalizedListingType(
                                context,
                                property.listingType,
                              ),
                              style: getBoldStyle(
                                fontSize: FontSize.size13,
                                fontFamily: FontConstant.cairo,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Featured Badge (Right)
                    ],
                  ),
                ),

                // Favorite Button - Hidden for developer/broker accounts
                _buildFavoriteButton(context),
              ],
            ),

            // Content Section
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Property Title
                  Text(
                    property.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: getSemiBoldStyle(
                      fontSize: FontSize.size14,
                      fontFamily: FontConstant.cairo,
                      color: AppColors.textPrimary,
                    ),
                  ),

                  const SizedBox(height: 5),

                  // Location
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on,
                        size: 15,
                        color: AppColors.brightOrange,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          property.address,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: getRegularStyle(
                            fontSize: FontSize.size12,
                            fontFamily: FontConstant.cairo,
                            color: AppColors.textLight70,
                          ),
                        ),
                      ),
                      const SizedBox(width: 4),
                    ],
                  ),

                  const SizedBox(height: 8),

                  // Property Details - Use inputs if available, otherwise fallback to default
                  _buildPropertyDetails(context),

                  const SizedBox(height: 8),

                  // Divider
                  Divider(
                    height: 1,
                    thickness: 1,
                    color: AppColors.borderColor.withValues(alpha: 0.2),
                  ),

                  const SizedBox(height: 8),

                  // Agency Info & Price
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Price on Left (رقمي)
                      // Agency on Right
                      Row(
                        children: [
                          ClipOval(
                            child: CachedNetworkImage(
                              imageUrl: property.agencyLogo,
                              width: 25,
                              height: 25,
                              fit: BoxFit.cover,
                              errorWidget: (context, url, error) => Container(
                                width: 25,
                                height: 25,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: AppColors.primary.withValues(alpha: 0.1),
                                ),
                                child: const Icon(
                                  Icons.business,
                                  size: 16,
                                  color: AppColors.primary,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 3),
                          Text(
                            property.agencyName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: getMediumStyle(
                              fontSize: FontSize.size10,
                              fontFamily: FontConstant.cairo,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(width: 5),
                        ],
                      ),

                      // Price Section
                      if (property.salePrice != null &&
                          property.rentPrice != null &&
                          property.salePrice! > 0 &&
                          property.rentPrice! > 0)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.baseline,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                Text(
                                  _formatPriceNumeric(property.salePrice!),
                                  style: getBoldStyle(
                                    fontSize: FontSize.size18,
                                    fontFamily: FontConstant.cairo,
                                    color: AppColors.primary,
                                  ),
                                ),

                                const SizedBox(width: 3),
                                Text(
                                  AppLocalizations.of(
                                    context,
                                  )!.property_egp_sale,
                                  style: getRegularStyle(
                                    fontSize: FontSize.size10,
                                    fontFamily: FontConstant.cairo,
                                    color: AppColors.textLight70,
                                  ),
                                ),
                              ],
                            ),
                            Container(
                              height: 1,
                              width: 90,
                              color: AppColors.textLight70.withValues(
                                alpha: 0.3,
                              ),
                              margin: const EdgeInsets.symmetric(vertical: 4),
                            ),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.baseline,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                Text(
                                  _formatPriceNumeric(property.rentPrice!),
                                  style: getBoldStyle(
                                    fontSize: FontSize.size18,
                                    fontFamily: FontConstant.cairo,
                                    color: AppColors.primary,
                                  ),
                                ),
                                const SizedBox(width: 3),
                                Text(
                                  AppLocalizations.of(
                                    context,
                                  )!.property_egp_rent,
                                  style: getRegularStyle(
                                    fontSize: FontSize.size10,
                                    fontFamily: FontConstant.cairo,
                                    color: AppColors.textLight70,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        )
                      else
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.baseline,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Text(
                              _formatPriceNumeric(property.price),
                              style: getBoldStyle(
                                fontSize: FontSize.size18,
                                fontFamily: FontConstant.cairo,
                                color: AppColors.primary,
                              ),
                            ),
                            const SizedBox(width: 3),
                            Text(
                              _formatCurrency(
                                property.currency,
                                property.listingType,
                              ),
                              style: getRegularStyle(
                                fontSize: FontSize.size13,
                                fontFamily: FontConstant.cairo,
                                color: AppColors.textLight70,
                              ),
                            ),
                            const SizedBox(width: 3),
                          ],
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Build property details section - uses inputs if available
  Widget _buildPropertyDetails(BuildContext context) {
    // If inputs are available, use them
    if (property.inputs != null && property.inputs!.isNotEmpty) {
      // Take first 3 inputs max
      final displayInputs = property.inputs!.take(3).toList();

      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          for (int i = 0; i < displayInputs.length; i++) ...[
            if (i > 0)
              Container(
                width: 1,
                height: 14,
                color: AppColors.borderColor.withValues(alpha: 0.5),
              ),
            _buildInputItem(context, displayInputs[i]),
          ],
        ],
      );
    }

    // No inputs available - return empty widget
    return const SizedBox.shrink();
  }

  /// Build input item with network image icon
  Widget _buildInputItem(BuildContext context, PropertyInputModel input) {
    return Expanded(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CachedNetworkImage(
            imageUrl: input.image,
            width: 20,
            height: 20,
            placeholder: (context, url) =>
                const SizedBox(width: 20, height: 20),
            errorWidget: (context, url, error) => const Icon(
              Icons.info_outline,
              size: 18,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              input.value,
              style: getBoldStyle(
                fontSize: FontSize.size12,
                fontFamily: FontConstant.cairo,
                color: AppColors.textPrimary,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 3),
          Flexible(
            child: Text(
              _getAbbreviatedKey(input.key, context),
              style: getSemiBoldStyle(
                fontSize: FontSize.size11,
                fontFamily: FontConstant.cairo,
                color: AppColors.grey,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  String _getLocalizedListingType(BuildContext context, String listingType) {
    final loc = AppLocalizations.of(context)!;
    switch (listingType) {
      case 'for_sale':
        return loc.forSale;
      case 'for_rent':
        return loc.forRent;
      case 'for_both':
        return loc.property_for_both;
      default:
        return loc.forSale;
    }
  }

  String _formatPriceNumeric(double price) {
    // Format with commas
    String priceStr = price.toInt().toString();
    String result = '';
    int count = 0;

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

  Widget _buildFavoriteButton(BuildContext context) {
    final appStateService = getIt<AppStateService>();

    // Hide favorite button for developer/broker accounts
    if (appStateService.isDeveloperOrBroker()) {
      return const SizedBox.shrink();
    }

    return PositionedDirectional(
      bottom: 12,
      start: 12,
      child: BlocConsumer<WishlistCubit, WishlistState>(
        bloc: _wishlistCubit,
        listenWhen: (previous, current) {
          final propertyId = int.tryParse(property.id) ?? 0;
          if (current is WishlistAdded && current.propertyId == propertyId)
            return true;
          if (current is WishlistRemoved && current.propertyId == propertyId)
            return true;
          if (current is WishlistError && current.propertyId == propertyId)
            return true;
          return false;
        },
        listener: (context, state) {
          final propertyId = int.tryParse(property.id) ?? 0;
          final l10n = AppLocalizations.of(context)!;
          if (state is WishlistAdded && state.propertyId == propertyId) {
            CustomSnackbar.showSuccess(
              context: context,
              message: l10n.property_added_to_wishlist,
            );
          } else if (state is WishlistRemoved &&
              state.propertyId == propertyId) {
            CustomSnackbar.showWarning(
              context: context,
              message: l10n.property_removed_from_wishlist,
            );
          } else if (state is WishlistError && state.propertyId == propertyId) {
            CustomSnackbar.showError(context: context, message: state.message);
          }
        },
        buildWhen: (previous, current) {
          final propertyId = int.tryParse(property.id) ?? 0;
          if (current is WishlistToggling && current.propertyId == propertyId)
            return true;
          if (current is WishlistAdded && current.propertyId == propertyId)
            return true;
          if (current is WishlistRemoved && current.propertyId == propertyId)
            return true;
          if (current is WishlistError && current.propertyId == propertyId)
            return true;
          return false;
        },
        builder: (context, state) {
          final propertyId = int.tryParse(property.id) ?? 0;
          final isLoading =
              state is WishlistToggling && state.propertyId == propertyId;
          final isFavorite = _wishlistCubit.isFavorite(propertyId);

          return GestureDetector(
            onTap: isLoading
                ? null
                : () {
                    _wishlistCubit.toggleWishlist(
                      propertyId,
                      propertyData: widget.property,
                    );
                  },
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.15),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: isLoading
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppColors.errorRed,
                      ),
                    )
                  : Icon(
                      isFavorite ? Icons.favorite : Icons.favorite_border,
                      color: AppColors.errorRed,
                      size: 20,
                    ),
            ),
          );
        },
      ),
    );
  }
}
