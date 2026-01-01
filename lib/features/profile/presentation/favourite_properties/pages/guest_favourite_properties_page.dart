import 'package:amtalek_new/core/services/service_locator.dart';
import 'package:amtalek_new/core/utils/theme/app_colors.dart';
import 'package:amtalek_new/core/utils/constant/font_manger.dart';
import 'package:amtalek_new/core/utils/constant/styles_manger.dart';
import 'package:amtalek_new/core/utils/widgets/custom_snackbar.dart';
import 'package:amtalek_new/core/network/app_state_service.dart';
import 'package:amtalek_new/core/models/property_card_model.dart';
import 'package:amtalek_new/features/property_details/presentation/cubit/wishlist_cubit.dart';
import 'package:amtalek_new/features/property_details/presentation/cubit/wishlist_state.dart';
import 'package:amtalek_new/features/home/presentation/widgets/property_card_new.dart';
import 'package:amtalek_new/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Page to display guest favourite properties (stored locally)
class GuestFavouritePropertiesPage extends StatefulWidget {
  const GuestFavouritePropertiesPage({super.key});

  @override
  State<GuestFavouritePropertiesPage> createState() => _GuestFavouritePropertiesPageState();
}

class _GuestFavouritePropertiesPageState extends State<GuestFavouritePropertiesPage> {
  late WishlistCubit _wishlistCubit;
  late AppStateService _appStateService;
  List<PropertyCardModel> _properties = [];

  @override
  void initState() {
    super.initState();
    _wishlistCubit = getIt<WishlistCubit>();
    _appStateService = getIt<AppStateService>();
    _loadProperties();
  }

  void _loadProperties() {
    setState(() {
      _properties = _wishlistCubit.getGuestFavoriteProperties();
    });
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final isLoggedIn = _appStateService.isLoggedIn();

    return BlocListener<WishlistCubit, WishlistState>(
      bloc: _wishlistCubit,
      listener: (context, state) {
        if (state is WishlistRemoved) {
          CustomSnackbar.showWarning(
            context: context,
            message: loc.property_removed_from_wishlist,
          );
          _loadProperties();
        }
      },
      child: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [AppColors.primary.withValues(alpha: 0.05), Colors.white],
              stops: const [0.0, 0.3],
            ),
          ),
          child: Column(
            children: [
              // Premium App Bar
              _buildAppBar(loc, isLoggedIn),
              // Content
              Expanded(
                child: _properties.isEmpty
                    ? _buildEmptyState(loc)
                    : _buildPropertiesList(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAppBar(AppLocalizations loc, bool isLoggedIn) {
    final forSale = _properties.where((p) => p.listingType == 'for_sale').length;
    final forRent = _properties.where((p) => p.listingType == 'for_rent').length;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.primary, AppColors.primarySecondary],
        ),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    loc.favourite_properties,
                    style: getBoldStyle(
                      fontSize: FontSize.size20,
                      fontFamily: FontConstant.cairo,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
            // Stats Summary
            if (_properties.isNotEmpty)
              Container(
                margin: const EdgeInsets.only(top: 16),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white.withValues(alpha: 0.3)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _StatItem(label: loc.profile_total, value: '${_properties.length}'),
                    Container(
                      width: 1,
                      height: 30,
                      color: Colors.white.withValues(alpha: 0.3),
                    ),
                    _StatItem(label: loc.forSale, value: '$forSale'),
                    Container(
                      width: 1,
                      height: 30,
                      color: Colors.white.withValues(alpha: 0.3),
                    ),
                    _StatItem(label: loc.forRent, value: '$forRent'),
                  ],
                ),
              ),
            // Guest notice
            if (!isLoggedIn && _properties.isNotEmpty)
              Container(
                margin: const EdgeInsets.only(top: 12),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.amber.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.amber.withValues(alpha: 0.5)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.info_outline, color: Colors.white, size: 18),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'سيتم مزامنة المفضلة مع حسابك عند تسجيل الدخول',
                        style: getRegularStyle(
                          fontSize: FontSize.size12,
                          fontFamily: FontConstant.cairo,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(AppLocalizations loc) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.home_outlined, size: 80, color: Colors.grey[300]),
          const SizedBox(height: 16),
          Text(
            loc.no_properties,
            style: getBoldStyle(
              fontSize: FontSize.size18,
              fontFamily: FontConstant.cairo,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            loc.profile_no_favourite_properties,
            style: getRegularStyle(
              fontSize: FontSize.size14,
              fontFamily: FontConstant.cairo,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPropertiesList() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _properties.length,
      itemBuilder: (context, index) {
        final property = _properties[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: PropertyCardNew(property: property),
        );
      },
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;

  const _StatItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: getBoldStyle(
            fontSize: FontSize.size20,
            fontFamily: FontConstant.cairo,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: getRegularStyle(
            fontSize: FontSize.size12,
            fontFamily: FontConstant.cairo,
            color: Colors.white.withValues(alpha: 0.9),
          ),
        ),
      ],
    );
  }
}
