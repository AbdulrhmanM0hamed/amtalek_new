import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/models/property_card_model.dart';
import '../../../../core/mixins/language_refresh_mixin.dart';
import '../../../../core/mixins/location_refresh_mixin.dart';
import '../../../../core/services/location_refresh_service.dart';
import '../../data/repo/property_offers_repository.dart';
import 'property_offers_state.dart';

class PropertyOffersCubit extends Cubit<PropertyOffersState> with LanguageRefreshMixin, LocationRefreshMixin {
  final PropertyOffersRepository _repository;
  String _currentFilter = 'for_sale';
  int? _currentCountry;

  // Cache for each filter tab to preserve state
  final Map<String, _FilterCache> _cache = {};

  PropertyOffersCubit(this._repository) : super(PropertyOffersInitial()) {
    // Register for automatic refresh when language changes
    initLanguageRefresh('property_offers_cubit');
    // Register for automatic refresh when location changes
    initLocationRefresh('property_offers_cubit_location');
  }

  String get currentFilter => _currentFilter;
  int? get currentCountry => _currentCountry;

  @override
  void onLanguageRefresh() {
    // Clear all cache and reload current filter
    _cache.clear();
    loadOffers(filter: _currentFilter);
  }

  @override
  void onLocationRefresh(LocationChangeEvent event) {
    // Clear all cache and reload with new country
    _cache.clear();
    _currentCountry = event.countryId;
    loadOffers(filter: _currentFilter, country: event.countryId);
  }

  @override
  Future<void> close() {
    disposeLanguageRefresh();
    disposeLocationRefresh();
    return super.close();
  }

  Future<void> loadOffers({String filter = 'for_sale', int? country}) async {
    _currentFilter = filter;
    if (country != null) {
      _currentCountry = country;
    }
    emit(PropertyOffersLoading());

    final result = await _repository.getPropertyOffers(
      forWhat: filter,
      page: 1,
      country: _currentCountry,
    );

    result.when(
      success: (response) {
        // Filter properties to match exact filter (exclude for_both from sale/rent tabs)
        final filteredProperties = _filterProperties(response.data.properties, filter);
        
        // Cache the result
        _cache[filter] = _FilterCache(
          properties: filteredProperties,
          currentPage: 1,
          hasMore: response.data.meta?.hasMorePages ?? false,
        );

        emit(PropertyOffersLoaded(
          properties: filteredProperties,
          hasMore: response.data.meta?.hasMorePages ?? false,
          currentPage: 1,
          currentFilter: filter,
        ));
      },
      failure: (error) {
        emit(PropertyOffersError(error));
      },
    );
  }

  Future<void> loadMore() async {
    final currentState = state;
    if (currentState is! PropertyOffersLoaded || !currentState.hasMore) return;

    emit(PropertyOffersLoadingMore(
      properties: currentState.properties,
      currentFilter: currentState.currentFilter,
    ));

    final result = await _repository.getPropertyOffers(
      forWhat: currentState.currentFilter,
      page: currentState.currentPage + 1,
      country: _currentCountry,
    );

    result.when(
      success: (response) {
        // Filter new properties
        final filteredNewProperties = _filterProperties(
          response.data.properties, 
          currentState.currentFilter,
        );
        final allProperties = [...currentState.properties, ...filteredNewProperties];
        
        // Update cache
        _cache[currentState.currentFilter] = _FilterCache(
          properties: allProperties,
          currentPage: currentState.currentPage + 1,
          hasMore: response.data.meta?.hasMorePages ?? false,
        );

        emit(PropertyOffersLoaded(
          properties: allProperties,
          hasMore: response.data.meta?.hasMorePages ?? false,
          currentPage: currentState.currentPage + 1,
          currentFilter: currentState.currentFilter,
        ));
      },
      failure: (error) {
        emit(currentState);
      },
    );
  }

  Future<void> changeFilter(String filter) async {
    if (filter == _currentFilter && state is PropertyOffersLoaded) return;
    _currentFilter = filter;

    // Check if we have cached data for this filter
    if (_cache.containsKey(filter)) {
      final cached = _cache[filter]!;
      emit(PropertyOffersLoaded(
        properties: cached.properties,
        hasMore: cached.hasMore,
        currentPage: cached.currentPage,
        currentFilter: filter,
      ));
      return;
    }

    // No cache, load fresh data
    await loadOffers(filter: filter);
  }

  Future<void> retry() async {
    _cache.remove(_currentFilter); // Clear cache for current filter
    await loadOffers(filter: _currentFilter);
  }

  Future<void> refresh() async {
    _cache.remove(_currentFilter); // Clear cache for current filter only
    await loadOffers(filter: _currentFilter);
  }

  /// Filter properties to match exact listing type
  /// for_sale tab: only for_sale properties
  /// for_rent tab: only for_rent properties  
  /// for_both tab: only for_both properties
  List<PropertyCardModel> _filterProperties(List<PropertyCardModel> properties, String filter) {
    return properties.where((p) => p.listingType == filter).toList();
  }
}

class _FilterCache {
  final List<PropertyCardModel> properties;
  final int currentPage;
  final bool hasMore;

  _FilterCache({
    required this.properties,
    required this.currentPage,
    required this.hasMore,
  });
}
