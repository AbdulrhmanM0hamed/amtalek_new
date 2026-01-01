import 'package:amtalek_new/core/services/service_locator.dart';
import 'package:amtalek_new/core/utils/theme/app_colors.dart';
import 'package:amtalek_new/core/utils/constant/font_manger.dart';
import 'package:amtalek_new/core/utils/constant/styles_manger.dart';
import 'package:amtalek_new/core/utils/widgets/custom_snackbar.dart';
import 'package:amtalek_new/core/network/app_state_service.dart';
import 'package:amtalek_new/features/profile/presentation/favourite_vendors/cubit/vendor_wishlist_cubit.dart';
import 'package:amtalek_new/features/profile/presentation/favourite_vendors/cubit/vendor_wishlist_state.dart';
import 'package:amtalek_new/features/agents/data/models/agents.dart';
import 'package:amtalek_new/features/agents/presentation/widgets/agent_card.dart';
import 'package:amtalek_new/features/agents/presentation/widgets/developer_card.dart';
import 'package:amtalek_new/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Page to display guest favourite vendors (stored locally)
class GuestFavouriteVendorsPage extends StatefulWidget {
  const GuestFavouriteVendorsPage({super.key});

  @override
  State<GuestFavouriteVendorsPage> createState() => _GuestFavouriteVendorsPageState();
}

class _GuestFavouriteVendorsPageState extends State<GuestFavouriteVendorsPage> {
  late VendorWishlistCubit _wishlistCubit;
  late AppStateService _appStateService;
  List<Agent> _vendors = [];

  @override
  void initState() {
    super.initState();
    _wishlistCubit = getIt<VendorWishlistCubit>();
    _appStateService = getIt<AppStateService>();
    _loadVendors();
  }

  void _loadVendors() {
    setState(() {
      _vendors = _wishlistCubit.getGuestFavoriteVendors();
    });
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final isLoggedIn = _appStateService.isLoggedIn();

    return BlocListener<VendorWishlistCubit, VendorWishlistState>(
      bloc: _wishlistCubit,
      listener: (context, state) {
        if (state is VendorWishlistRemoved) {
          CustomSnackbar.showWarning(
            context: context,
            message: loc.company_removed_from_favorites,
          );
          _loadVendors();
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
                child: _vendors.isEmpty
                    ? _buildEmptyState(loc)
                    : _buildVendorsGrid(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAppBar(AppLocalizations loc, bool isLoggedIn) {
    final brokers = _vendors.where((v) => v.isBroker).length;
    final developers = _vendors.where((v) => v.isDeveloper).length;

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
                    loc.favourite_companies,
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
            if (_vendors.isNotEmpty)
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
                    _StatItem(label: loc.profile_total, value: '${_vendors.length}'),
                    Container(
                      width: 1,
                      height: 30,
                      color: Colors.white.withValues(alpha: 0.3),
                    ),
                    _StatItem(label: loc.profile_brokers, value: '$brokers'),
                    Container(
                      width: 1,
                      height: 30,
                      color: Colors.white.withValues(alpha: 0.3),
                    ),
                    _StatItem(label: loc.profile_developers, value: '$developers'),
                  ],
                ),
              ),
            // Guest notice
            if (!isLoggedIn && _vendors.isNotEmpty)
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
          Icon(Icons.business_outlined, size: 80, color: Colors.grey[300]),
          const SizedBox(height: 16),
          Text(
            loc.no_companies,
            style: getBoldStyle(
              fontSize: FontSize.size18,
              fontFamily: FontConstant.cairo,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            loc.profile_no_favourite_vendors,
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

  Widget _buildVendorsGrid() {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.75,
      ),
      itemCount: _vendors.length,
      itemBuilder: (context, index) {
        final vendor = _vendors[index];
        if (vendor.isDeveloper) {
          return DeveloperCard(developer: vendor);
        }
        return AgentCard(agent: vendor);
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
