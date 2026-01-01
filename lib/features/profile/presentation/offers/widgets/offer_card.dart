import 'package:amtalek_new/core/utils/constant/font_manger.dart';
import 'package:amtalek_new/core/utils/constant/styles_manger.dart';
import 'package:amtalek_new/core/utils/formatters/price_formatter.dart';
import 'package:amtalek_new/core/utils/navigation/custom_page_route.dart';
import 'package:amtalek_new/core/utils/theme/app_colors.dart';
import 'package:amtalek_new/features/profile/data/models/offer_model.dart';
import 'package:amtalek_new/features/property_details/presentation/pages/property_details_wrapper.dart';
import 'package:amtalek_new/generated/app_localizations.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:shimmer/shimmer.dart';

class OfferCard extends StatelessWidget {
  final OfferModel offer;
  final Color
  accentColor; // Kept for API compatibility, but will use Primary mostly
  final Function(int)? onConvertLead;

  const OfferCard({
    super.key,
    required this.offer,
    this.accentColor = AppColors.primary,
    this.onConvertLead,
  });

  bool get _isBlurry => offer.convertToLead == 'no' && onConvertLead != null;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          PageRoutes.slideAuto(
            page: PropertyDetailsWrapper(propertyId: offer.propertyDetails.id),
            context: context,
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: AppColors.primary.withValues(alpha:0.2),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha:0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image Section
            Stack(
              children: [
                // Property Image
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                  child: CachedNetworkImage(
                    imageUrl: offer.propertyDetails.primaryImage,
                    height: 150,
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
                          Colors.black.withValues(alpha:0.6),
                        ],
                        stops: const [0.6, 1.0],
                      ),
                    ),
                  ),
                ),

                // Offer Tag
                PositionedDirectional(
                  top: 14,
                  start: 14,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: accentColor,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: accentColor.withValues(alpha:0.4),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.local_offer_rounded,
                          color: Colors.white,
                          size: 14,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          loc.offer,
                          style: getBoldStyle(
                            fontSize: FontSize.size12,
                            fontFamily: FontConstant.cairo,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Listing Type Badge
                PositionedDirectional(
                  bottom: 14,
                  end: 14,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: offer.offerType != 'for_rent'
                            ? [const Color(0xFF10B981), const Color(0xFF059669)]
                            : [const Color(0xFFFF6B35), const Color(0xFFE55100)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color:
                              (offer.offerType != 'for_rent'
                                      ? const Color(0xFF10B981)
                                      : const Color(0xFFFF6B35))
                                  .withValues(alpha:0.4),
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
                            color: Colors.white.withValues(alpha:0.2),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: FaIcon(
                            offer.offerType != 'for_rent'
                                ? FontAwesomeIcons.handHoldingDollar
                                : FontAwesomeIcons.key,
                            color: Colors.white,
                            size: 14,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          offer.offerType == 'for_rent' ? AppLocalizations.of(context)!.forRent : AppLocalizations.of(context)!.forSale,
                          style: getBoldStyle(
                            fontSize: FontSize.size13,
                            fontFamily: FontConstant.cairo,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            // Content Section
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Property Title
                  Text(
                    offer.propertyDetails.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: getSemiBoldStyle(
                      fontSize: FontSize.size14,
                      fontFamily: FontConstant.cairo,
                      color: AppColors.textPrimary,
                    ),
                  ),

                  const SizedBox(height: 6),

                  // Location
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        size: 14,
                        color: AppColors.textSecondary,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          '${offer.propertyDetails.region}, ${offer.propertyDetails.city}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: getRegularStyle(
                            fontSize: FontSize.size12,
                            fontFamily: FontConstant.cairo,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),
                  Divider(
                    height: 1,
                    color: AppColors.borderColor.withValues(alpha:0.5),
                  ),
                  const SizedBox(height: 12),

                  // Offer Amount Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            loc.offer_value,
                            style: getRegularStyle(
                              fontSize: FontSize.size10,
                              fontFamily: FontConstant.cairo,
                              color: AppColors.textSecondary,
                            ),
                          ),
                          Text(
                            PriceFormatter.formatPriceWithCurrency(
                              double.tryParse(offer.offer) ?? 0,
                              offer.currency.name,
                            ),
                            style: getBoldStyle(
                              fontSize: FontSize.size16,
                              fontFamily: FontConstant.cairo,
                              color: accentColor,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Contact Details Section
                  if (_isBlurry)
                    _buildBlurryContact(context, loc)
                  else
                    _buildVisibleContact(context),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBlurryContact(BuildContext context, AppLocalizations loc) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Column(
        children: [
          // Row(
          //   mainAxisAlignment: MainAxisAlignment.center,
          //   children: [
          //     Icon(
          //       Icons.lock_outline_rounded,
          //       size: 16,
          //       color: AppColors.textSecondary,
          //     ),
          //     const SizedBox(width: 6),
          //     Text(
          //       'بيانات التواصل مخفية',
          //       style: getRegularStyle(
          //         fontSize: FontSize.size12,
          //         fontFamily: FontConstant.cairo,
          //         color: AppColors.textSecondary,
          //       ),
          //     ),
          //   ],
          // ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => onConvertLead!(offer.id),
              style: ElevatedButton.styleFrom(
                backgroundColor: accentColor,
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(
                loc.unlock_contact_details,
                style: getSemiBoldStyle(
                  fontSize: FontSize.size12,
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

  Widget _buildVisibleContact(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: accentColor.withValues(alpha:0.04),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: accentColor.withValues(alpha:0.1)),
      ),
      child: Column(
        children: [
          _buildContactRow(icon: FontAwesomeIcons.user, value: offer.name),
          const SizedBox(height: 8),
          _buildContactRow(
            icon: FontAwesomeIcons.phone,
            value: offer.phone,
            isLink: true,
          ),
          const SizedBox(height: 8),
          _buildContactRow(icon: FontAwesomeIcons.envelope, value: offer.email),
        ],
      ),
    );
  }

  Widget _buildContactRow({
    required IconData icon,
    required String value,
    bool isLink = false,
  }) {
    return Row(
      children: [
        Container(
          width: 24,
          alignment: Alignment.center,
          child: FaIcon(icon, size: 14, color: accentColor),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            value,
            style: isLink
                ? getSemiBoldStyle(
                    fontSize: FontSize.size13,
                    fontFamily: FontConstant.cairo,
                    color: Colors.blue[700]!,
                  ) // Link style
                : getMediumStyle(
                    fontSize: FontSize.size13,
                    fontFamily: FontConstant.cairo,
                    color: AppColors.textPrimary,
                  ),
          ),
        ),
      ],
    );
  }
}
