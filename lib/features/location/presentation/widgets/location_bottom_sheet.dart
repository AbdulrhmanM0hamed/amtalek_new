import 'package:amtalek_new/core/utils/common/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:amtalek_new/generated/app_localizations.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../../../core/utils/animations/custom_progress_indcator.dart';
import '../../../../core/services/service_locator.dart';
import '../cubit/location_cubit.dart';
import '../cubit/location_state.dart';
import 'country_card.dart';
import 'city_card.dart';
import 'city_card_shimmer.dart';

class LocationBottomSheet extends StatefulWidget {
  final Function(String cityName)? onLocationSelected;

  const LocationBottomSheet({super.key, this.onLocationSelected});

  static Future<void> show(
    BuildContext context, {
    Function(String cityName)? onLocationSelected,
  }) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => BlocProvider.value(
        value: getIt<LocationCubit>()..loadCountries(),
        child: LocationBottomSheet(onLocationSelected: onLocationSelected),
      ),
    );
  }

  @override
  State<LocationBottomSheet> createState() => _LocationBottomSheetState();
}

class _LocationBottomSheetState extends State<LocationBottomSheet> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      context.read<LocationCubit>().loadMoreCities();
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Container(
      height: screenHeight * 0.85,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          // Handle Bar
          _buildHandleBar(),
          // Header
          _buildHeader(context),
          // Content
          Expanded(
            child: BlocConsumer<LocationCubit, LocationState>(
              listener: (context, state) {
                if (state is LocationSelectionConfirmed) {
                  widget.onLocationSelected?.call(state.city.title);
                  Navigator.pop(context);
                }
              },
              builder: (context, state) {
                if (state is LocationLoading) {
                  return Center(child: CustomProgressIndicator(size: 60));
                }

                if (state is LocationError) {
                  return _buildErrorWidget(context, state);
                }

                if (state is CountriesLoaded) {
                  return _buildContent(context, state);
                }

                return const SizedBox.shrink();
              },
            ),
          ),
          // Confirm Button
          _buildConfirmButton(context),
        ],
      ),
    );
  }

  Widget _buildHandleBar() {
    return Container(
      margin: const EdgeInsets.only(top: 12),
      width: 50,
      height: 5,
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Container(
            width: 45,
            height: 45,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.primary, AppColors.primary.withValues(alpha:0.7)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha:0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: const Icon(Icons.location_on, color: Colors.white, size: 24),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppLocalizations.of(context)!.location_select_your_location,
                  style: getBoldStyle(
                    fontSize: FontSize.size20,
                    fontFamily: FontConstant.cairo,
                    color: AppColors.textPrimary,
                  ),
                ),
                Text(
                  AppLocalizations.of(context)!.location_select_country_then_city,
                  style: getRegularStyle(
                    fontSize: FontSize.size13,
                    fontFamily: FontConstant.cairo,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.close, color: Colors.grey[600], size: 20),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorWidget(BuildContext context, LocationError state) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, size: 64, color: Colors.red[400]),
          const SizedBox(height: 16),
          Text(
            state.exception.message,
            textAlign: TextAlign.center,
            style: getRegularStyle(
              fontSize: FontSize.size14,
              fontFamily: FontConstant.cairo,
              color: Colors.red[400],
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: () => context.read<LocationCubit>().loadCountries(),
            icon: const Icon(Icons.refresh),
            label: Text(AppLocalizations.of(context)!.retry),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(BuildContext context, CountriesLoaded state) {
    return SingleChildScrollView(
      controller: _scrollController,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Countries Section
          _buildSectionTitle(AppLocalizations.of(context)!.location_select_country, Icons.flag_outlined),
          const SizedBox(height: 12),
          _buildCountriesGrid(context, state),
          const SizedBox(height: 24),
          // Cities Section
          if (state.selectedCountry != null) ...[
            _buildSectionTitle(AppLocalizations.of(context)!.location_select_city, Icons.location_city_outlined),
            const SizedBox(height: 12),
            _buildCitiesList(context, state),
          ],
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha:0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: AppColors.primary, size: 18),
          ),
          const SizedBox(width: 10),
          Text(
            title,
            style: getSemiBoldStyle(
              fontSize: FontSize.size16,
              fontFamily: FontConstant.cairo,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCountriesGrid(BuildContext context, CountriesLoaded state) {
    return SizedBox(
      height: 130,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.only(right: 20, left: 8),
        itemCount: state.countries.length,
        itemBuilder: (context, index) {
          final country = state.countries[index];
          final isSelected = state.selectedCountry?.id == country.id;

          return CountryCard(
            country: country,
            isSelected: isSelected,
            onTap: () => context.read<LocationCubit>().selectCountry(country),
          );
        },
      ),
    );
  }

  Widget _buildCitiesList(BuildContext context, CountriesLoaded state) {
    if (state.isLoadingCities) {
      return Container(
        height: 200,
        alignment: Alignment.center,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomProgressIndicator(size: 40),
            const SizedBox(height: 12),
            Text(
              AppLocalizations.of(context)!.location_loading_cities,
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

    if (state.cities.isEmpty && !state.isLoadingCities) {
      return Container(
        height: 150,
        alignment: Alignment.center,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.location_off_outlined,
              size: 48,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 12),
            Text(
              AppLocalizations.of(context)!.location_no_cities_available,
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

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: state.cities.length + (state.isLoadingMoreCities ? 3 : 0),
        itemBuilder: (context, index) {
          // Show shimmer loading at the end when loading more
          if (index >= state.cities.length) {
            return const CityCardShimmer();
          }

          final city = state.cities[index];
          final isSelected = state.selectedCity?.id == city.id;

          return CityCard(
            city: city,
            isSelected: isSelected,
            onTap: () => context.read<LocationCubit>().selectCity(city),
          );
        },
      ),
    );
  }

  Widget _buildConfirmButton(BuildContext context) {
    return BlocBuilder<LocationCubit, LocationState>(
      builder: (context, state) {
        final isEnabled =
            state is CountriesLoaded &&
            state.selectedCountry != null &&
            state.selectedCity != null;

        return Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha:0.05),
                blurRadius: 10,
                offset: const Offset(0, -5),
              ),
            ],
          ),
          child: SafeArea(
            child: SizedBox(
              width: double.infinity,
              height: 56,
              child: CustomButton(
                onPressed: isEnabled
                    ? () => context.read<LocationCubit>().confirmSelection()
                    : null,
                text: AppLocalizations.of(context)!.location_confirm,
              ),
            ),
          ),
        );
      },
    );
  }
}
