import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/mixins/language_refresh_mixin.dart';
import '../../../../core/mixins/location_refresh_mixin.dart';
import '../../../../core/services/location_refresh_service.dart';
import '../../data/repo/agents_repository.dart';
import '../../data/models/agents.dart';
import '../../data/models/agents_response.dart';
import 'agents_state.dart';

class AgentsCubit extends Cubit<AgentsState> with LanguageRefreshMixin, LocationRefreshMixin {
  final AgentsRepository _repository;
  int _currentPage = 1;
  bool _isFetchingMore = false;
  String? _currentKeyword;
  int? _currentCountryId;
  String? _currentVendorType;
  
  // Cache for each vendor type: null (all), 'broker', 'developer'
  final Map<String, _CachedAgentsData> _cache = {};

  AgentsCubit(this._repository) : super(AgentsInitial()) {
    // Register for automatic refresh when language changes
    initLanguageRefresh('agents_cubit');
    // Register for automatic refresh when location changes
    initLocationRefresh('agents_cubit_location');
  }
  
  String? get currentKeyword => _currentKeyword;
  int? get currentCountryId => _currentCountryId;
  String? get currentVendorType => _currentVendorType;
  
  String _getCacheKey(String? vendorType) => vendorType ?? 'all';

  @override
  void onLanguageRefresh() {
    // Clear cache and reload agents when language changes
    _cache.clear();
    fetchAgents(refresh: true, keyword: _currentKeyword, countryId: _currentCountryId, vendorType: _currentVendorType);
  }

  @override
  void onLocationRefresh(LocationChangeEvent event) {
    // Clear cache and reload agents when location changes
    _cache.clear();
    _currentCountryId = event.countryId;
    fetchAgents(refresh: true, keyword: _currentKeyword, countryId: event.countryId, vendorType: _currentVendorType);
  }

  @override
  Future<void> close() {
    disposeLanguageRefresh();
    disposeLocationRefresh();
    return super.close();
  }

  /// Set country ID for filtering
  void setCountryId(int? countryId) {
    if (_currentCountryId != countryId) {
      _currentCountryId = countryId;
      _cache.clear(); // Clear cache when country changes
      fetchAgents(refresh: true);
    }
  }

  /// Set vendor type for filtering (broker, developer, or null for all)
  void setVendorType(String? vendorType) {
    if (_currentVendorType != vendorType) {
      _currentVendorType = vendorType;
      
      // Check if we have cached data for this vendor type
      final cacheKey = _getCacheKey(vendorType);
      final cachedData = _cache[cacheKey];
      
      if (cachedData != null) {
        // Use cached data - no API call needed
        _currentPage = cachedData.currentPage;
        emit(AgentsLoaded(
          agents: cachedData.agents,
          meta: cachedData.meta,
          hasMore: cachedData.hasMore,
        ));
      } else {
        // No cache, fetch from API
        fetchAgents(refresh: true);
      }
    }
  }

  Future<void> fetchAgents({bool refresh = false, String? keyword, int? countryId, String? vendorType}) async {
    // Update country ID if provided
    if (countryId != null) {
      _currentCountryId = countryId;
    }
    
    // Update vendor type if provided
    if (vendorType != null) {
      _currentVendorType = vendorType;
    }
    
    // إذا تغير البحث، نمسح الكاش ونبدأ من الصفحة الأولى
    if (keyword != _currentKeyword) {
      _currentKeyword = keyword;
      _currentPage = 1;
      _cache.clear(); // Clear cache when search changes
      emit(AgentsLoading());
    } else if (refresh) {
      _currentPage = 1;
      emit(AgentsLoading());
    }

    final result = await _repository.getAllCompanies(
      page: _currentPage,
      keyword: _currentKeyword,
      countryId: _currentCountryId,
      vendorType: _currentVendorType,
    );

    result.when(
      success: (response) {
        final loadedState = AgentsLoaded(
          agents: response.data.companies,
          meta: response.data.meta,
          hasMore: response.data.meta.hasMore,
        );
        
        // Cache the result
        final cacheKey = _getCacheKey(_currentVendorType);
        _cache[cacheKey] = _CachedAgentsData(
          agents: response.data.companies,
          meta: response.data.meta,
          hasMore: response.data.meta.hasMore,
          currentPage: _currentPage,
        );
        
        emit(loadedState);
      },
      failure: (exception) {
        emit(AgentsError(exception));
      },
    );
  }

  Future<void> fetchMoreAgents() async {
    if (_isFetchingMore) return;

    final currentState = state;
    if (currentState is! AgentsLoaded || !currentState.hasMore) return;

    _isFetchingMore = true;
    _currentPage++;

    emit(AgentsLoadingMore(currentState.agents));

    final result = await _repository.getAllCompanies(
      page: _currentPage,
      keyword: _currentKeyword,
      countryId: _currentCountryId,
      vendorType: _currentVendorType,
    );

    result.when(
      success: (response) {
        final updatedAgents = List<Agent>.from(currentState.agents)
          ..addAll(response.data.companies);

        final loadedState = AgentsLoaded(
          agents: updatedAgents,
          meta: response.data.meta,
          hasMore: response.data.meta.hasMore,
        );
        
        // Update cache
        final cacheKey = _getCacheKey(_currentVendorType);
        _cache[cacheKey] = _CachedAgentsData(
          agents: updatedAgents,
          meta: response.data.meta,
          hasMore: response.data.meta.hasMore,
          currentPage: _currentPage,
        );
        
        emit(loadedState);
        _isFetchingMore = false;
      },
      failure: (exception) {
        _currentPage--; // Revert page increment on error
        emit(currentState); // Keep previous state
        _isFetchingMore = false;
      },
    );
  }

  void retry() {
    fetchAgents(refresh: true);
  }
  
  void clearSearch() {
    _currentKeyword = null;
    _cache.clear(); // Clear cache when search is cleared
    fetchAgents(refresh: true);
  }
}

/// Helper class to store cached agents data
class _CachedAgentsData {
  final List<Agent> agents;
  final PaginationMeta meta;
  final bool hasMore;
  final int currentPage;

  _CachedAgentsData({
    required this.agents,
    required this.meta,
    required this.hasMore,
    required this.currentPage,
  });
}
