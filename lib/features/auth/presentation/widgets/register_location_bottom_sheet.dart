import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../../../core/utils/animations/custom_progress_indcator.dart';
import '../../../../core/services/service_locator.dart';
import '../../../../generated/app_localizations.dart';
import '../../../locations_for_register/presentation/cubit/locations_cubit.dart';
import '../../../locations_for_register/data/models/country_model.dart';
import '../../../locations_for_register/data/models/city_model.dart';

/// A simplified location bottom sheet for registration page
/// Shows countries and cities with images in a clean, compact design
class RegisterLocationBottomSheet extends StatefulWidget {
  final List<CountryModel> countries;
  final int? selectedCountryId;
  final int? selectedCityId;
  final bool isSelectingCountry; // true = country, false = city
  final Function(CountryModel country)? onCountrySelected;
  final Function(CityModel city)? onCitySelected;

  const RegisterLocationBottomSheet({
    super.key,
    required this.countries,
    this.selectedCountryId,
    this.selectedCityId,
    required this.isSelectingCountry,
    this.onCountrySelected,
    this.onCitySelected,
  });

  /// Show country selection bottom sheet
  static Future<CountryModel?> showCountryPicker(
    BuildContext context, {
    required List<CountryModel> countries,
    int? selectedCountryId,
  }) async {
    return showModalBottomSheet<CountryModel>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => RegisterLocationBottomSheet(
        countries: countries,
        selectedCountryId: selectedCountryId,
        isSelectingCountry: true,
        onCountrySelected: (country) => Navigator.pop(context, country),
      ),
    );
  }

  /// Show city selection bottom sheet
  static Future<CityModel?> showCityPicker(
    BuildContext context, {
    required int countryId,
    int? selectedCityId,
  }) async {
    return showModalBottomSheet<CityModel>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => BlocProvider(
        create: (_) => getIt<LocationsCubit>()..getCities(countryId: countryId),
        child: _CityPickerSheet(
          countryId: countryId,
          selectedCityId: selectedCityId,
        ),
      ),
    );
  }

  @override
  State<RegisterLocationBottomSheet> createState() =>
      _RegisterLocationBottomSheetState();
}

class _RegisterLocationBottomSheetState
    extends State<RegisterLocationBottomSheet> {
  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final screenHeight = MediaQuery.of(context).size.height;

    return Container(
      height: screenHeight * 0.6,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          // Handle Bar
          _buildHandleBar(),
          // Header
          _buildHeader(context, loc.location_select_country, Icons.flag_outlined),
          // Countries List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              itemCount: widget.countries.length,
              itemBuilder: (context, index) {
                final country = widget.countries[index];
                final isSelected = widget.selectedCountryId == country.id;
                return _CountryListItem(
                  country: country,
                  isSelected: isSelected,
                  onTap: () => widget.onCountrySelected?.call(country),
                );
              },
            ),
          ),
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

  Widget _buildHeader(BuildContext context, String title, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.primary, AppColors.primary.withValues(alpha: 0.7)],
              ),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: getBoldStyle(
                fontSize: FontSize.size18,
                fontFamily: FontConstant.cairo,
                color: AppColors.textPrimary,
              ),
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
              child: Icon(Icons.close, color: Colors.grey[600], size: 18),
            ),
          ),
        ],
      ),
    );
  }
}

/// Country list item with flag image
class _CountryListItem extends StatelessWidget {
  final CountryModel country;
  final bool isSelected;
  final VoidCallback onTap;

  const _CountryListItem({
    required this.country,
    required this.isSelected,
    required this.onTap,
  });

  String _getLocalizedTitle(BuildContext context) {
    final locale = Localizations.localeOf(context);
    return locale.languageCode == 'ar' ? country.titleAr : country.titleEn;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary.withValues(alpha: 0.08) : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected ? AppColors.primary : Colors.grey.withValues(alpha: 0.2),
            width: isSelected ? 2 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: isSelected
                  ? AppColors.primary.withValues(alpha: 0.15)
                  : Colors.black.withValues(alpha: 0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            // Flag Image
            Container(
              width: 50,
              height: 35,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: isSelected ? AppColors.primary : Colors.grey.withValues(alpha: 0.3),
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: CachedNetworkImage(
                  imageUrl: country.image,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Container(
                    color: Colors.grey[200],
                    child: const Icon(Icons.flag, color: Colors.grey, size: 18),
                  ),
                  errorWidget: (context, url, error) => Container(
                    color: Colors.grey[200],
                    child: const Icon(Icons.flag, color: Colors.grey, size: 18),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 14),
            // Country Name
            Expanded(
              child: Text(
                _getLocalizedTitle(context),
                style: getSemiBoldStyle(
                  fontSize: FontSize.size15,
                  fontFamily: FontConstant.cairo,
                  color: isSelected ? AppColors.primary : AppColors.textPrimary,
                ),
              ),
            ),
            // Selection Indicator
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary : Colors.transparent,
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? AppColors.primary : Colors.grey.withValues(alpha: 0.4),
                  width: 2,
                ),
              ),
              child: isSelected
                  ? const Icon(Icons.check, color: Colors.white, size: 14)
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}

/// City picker bottom sheet with BlocBuilder
class _CityPickerSheet extends StatefulWidget {
  final int countryId;
  final int? selectedCityId;

  const _CityPickerSheet({
    required this.countryId,
    this.selectedCityId,
  });

  @override
  State<_CityPickerSheet> createState() => _CityPickerSheetState();
}

class _CityPickerSheetState extends State<_CityPickerSheet> {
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
      context.read<LocationsCubit>().loadMoreCities();
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final screenHeight = MediaQuery.of(context).size.height;

    return Container(
      height: screenHeight * 0.65,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          // Handle Bar
          Container(
            margin: const EdgeInsets.only(top: 12),
            width: 50,
            height: 5,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          // Header
          Container(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [AppColors.primary, AppColors.primary.withValues(alpha: 0.7)],
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.location_city_outlined, color: Colors.white, size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    loc.location_select_city,
                    style: getBoldStyle(
                      fontSize: FontSize.size18,
                      fontFamily: FontConstant.cairo,
                      color: AppColors.textPrimary,
                    ),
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
                    child: Icon(Icons.close, color: Colors.grey[600], size: 18),
                  ),
                ),
              ],
            ),
          ),
          // Cities List
          Expanded(
            child: BlocBuilder<LocationsCubit, LocationsState>(
              builder: (context, state) {
                if (state is CitiesLoading) {
                  return const Center(child: CustomProgressIndicator(size: 50));
                }

                if (state is CitiesError) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.error_outline, size: 48, color: Colors.red[400]),
                        const SizedBox(height: 12),
                        Text(
                          state.message,
                          style: getRegularStyle(
                            fontSize: FontSize.size14,
                            fontFamily: FontConstant.cairo,
                            color: Colors.red[400],
                          ),
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () => context.read<LocationsCubit>().getCities(countryId: widget.countryId),
                          child: Text(loc.retry),
                        ),
                      ],
                    ),
                  );
                }

                if (state is CitiesLoaded) {
                  if (state.cities.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.location_off_outlined, size: 48, color: Colors.grey[400]),
                          const SizedBox(height: 12),
                          Text(
                            loc.location_no_cities_available,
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

                  return ListView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    itemCount: state.cities.length + (state.isLoadingMore ? 3 : 0),
                    itemBuilder: (context, index) {
                      if (index >= state.cities.length) {
                        return _buildCityShimmer();
                      }

                      final city = state.cities[index];
                      final isSelected = widget.selectedCityId == city.id;
                      return _CityListItem(
                        city: city,
                        isSelected: isSelected,
                        onTap: () => Navigator.pop(context, city),
                      );
                    },
                  );
                }

                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCityShimmer() {
    return Shimmer.fromColors(
      baseColor: AppColors.shimmerBase,
      highlightColor: AppColors.shimmerHighlight,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        height: 70,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
        ),
      ),
    );
  }
}

/// City list item with image
class _CityListItem extends StatelessWidget {
  final CityModel city;
  final bool isSelected;
  final VoidCallback onTap;

  const _CityListItem({
    required this.city,
    required this.isSelected,
    required this.onTap,
  });

  String _getLocalizedTitle(BuildContext context) {
    final locale = Localizations.localeOf(context);
    return locale.languageCode == 'ar' ? city.titleAr : city.titleEn;
  }

  String get _displayImage => city.mobileImage.isNotEmpty ? city.mobileImage : city.webImage;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(bottom: 10),
        height: 70,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected ? AppColors.primary : Colors.transparent,
            width: isSelected ? 2.5 : 0,
          ),
          boxShadow: [
            BoxShadow(
              color: isSelected
                  ? AppColors.primary.withValues(alpha: 0.2)
                  : Colors.black.withValues(alpha: 0.08),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(isSelected ? 11 : 14),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Background Image
              CachedNetworkImage(
                imageUrl: _displayImage,
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(
                  color: Colors.grey[300],
                  child: const Center(
                    child: Icon(Icons.location_city, color: Colors.grey, size: 30),
                  ),
                ),
                errorWidget: (context, url, error) => Container(
                  color: Colors.grey[300],
                  child: const Center(
                    child: Icon(Icons.location_city, color: Colors.grey, size: 30),
                  ),
                ),
              ),
              // Dark Overlay
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: [
                      Colors.black.withValues(alpha: 0.7),
                      Colors.black.withValues(alpha: 0.3),
                    ],
                  ),
                ),
              ),
              // Content
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: Row(
                  children: [
                    // City Name
                    Expanded(
                      child: Text(
                        _getLocalizedTitle(context),
                        style: getBoldStyle(
                          fontSize: FontSize.size16,
                          fontFamily: FontConstant.cairo,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    // Properties Count Badge
                    // Container(
                    //   padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    //   decoration: BoxDecoration(
                    //     color: AppColors.primary,
                    //     borderRadius: BorderRadius.circular(12),
                    //   ),
                    //   child: Row(
                    //     mainAxisSize: MainAxisSize.min,
                    //     children: [
                    //       const Icon(Icons.home_outlined, size: 14, color: Colors.white),
                    //       const SizedBox(width: 4),
                    //       Text(
                    //         '${city.countProperties}',
                    //         style: getBoldStyle(
                    //           fontSize: FontSize.size12,
                    //           fontFamily: FontConstant.cairo,
                    //           color: Colors.white,
                    //         ),
                    //       ),
                    //     ],
                    //   ),
                    // ),
                    // const SizedBox(width: 10),
                    // Selection Indicator
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 26,
                      height: 26,
                      decoration: BoxDecoration(
                        color: isSelected ? AppColors.primary : Colors.white.withValues(alpha: 0.3),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      child: isSelected
                          ? const Icon(Icons.check, color: Colors.white, size: 14)
                          : null,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
