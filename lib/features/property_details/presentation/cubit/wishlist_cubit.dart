import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/api_service.dart';
import '../../../../core/network/app_state_service.dart';
import '../../../../core/models/property_card_model.dart';
import 'wishlist_state.dart';

class WishlistCubit extends Cubit<WishlistState> {
  final ApiService _apiService;
  final AppStateService _appStateService;
  
  // Track favorite status locally
  final Map<int, bool> _favoriteStatus = {};
  
  // Store property data for guest favorites
  final Map<int, PropertyCardModel> _propertyDataCache = {};

  WishlistCubit(this._apiService, this._appStateService) : super(WishlistInitial()) {
    _loadGuestFavorites();
  }

  /// Load guest favorites from local storage
  void _loadGuestFavorites() {
    if (!_appStateService.isLoggedIn()) {
      final guestIds = _appStateService.getGuestFavoritePropertyIds();
      for (final id in guestIds) {
        _favoriteStatus[id] = true;
      }
      
      // Load cached property data
      final propertyData = _appStateService.getGuestFavoritePropertyData();
      for (final entry in propertyData.entries) {
        try {
          _propertyDataCache[entry.key] = PropertyCardModel.fromJson(entry.value);
        } catch (e) {
          //debug//print('[WishlistCubit] Error loading property data: $e');
        }
      }
    }
  }

  /// Check if property is in favorites
  bool isFavorite(int propertyId) {
    // For guests, also check local storage
    if (!_appStateService.isLoggedIn()) {
      return _appStateService.isGuestFavoriteProperty(propertyId);
    }
    return _favoriteStatus[propertyId] ?? false;
  }

  /// Check if property is being tracked
  bool isTracked(int propertyId) {
    return _favoriteStatus.containsKey(propertyId);
  }

  /// Set initial favorite status (from API response)
  void setInitialFavoriteStatus(int propertyId, bool isFav) {
    // For guests, merge with local storage
    if (!_appStateService.isLoggedIn()) {
      final isGuestFav = _appStateService.isGuestFavoriteProperty(propertyId);
      _favoriteStatus[propertyId] = isFav || isGuestFav;
    } else {
      _favoriteStatus[propertyId] = isFav;
    }
  }

  /// Store property data for guest favorites display
  void cachePropertyData(PropertyCardModel property) {
    final propertyId = int.tryParse(property.id) ?? 0;
    if (propertyId > 0) {
      _propertyDataCache[propertyId] = property;
    }
  }

  /// Get cached property data
  PropertyCardModel? getCachedProperty(int propertyId) {
    return _propertyDataCache[propertyId];
  }

  /// Get all guest favorite properties
  List<PropertyCardModel> getGuestFavoriteProperties() {
    final guestIds = _appStateService.getGuestFavoritePropertyIds();
    final properties = <PropertyCardModel>[];
    
    for (final id in guestIds) {
      final property = _propertyDataCache[id];
      if (property != null) {
        properties.add(property);
      }
    }
    
    return properties;
  }

  /// Toggle wishlist status
  Future<void> toggleWishlist(int propertyId, {PropertyCardModel? propertyData}) async {
    final isLoggedIn = _appStateService.isLoggedIn();
    final currentStatus = isFavorite(propertyId);
    
    //debug//print('[WishlistCubit] 💖 Toggling wishlist for property: $propertyId');
    //debug//print('[WishlistCubit] - Current status: $currentStatus');
    //debug//print('[WishlistCubit] - Is logged in: $isLoggedIn');
    
    emit(WishlistToggling(propertyId));

    if (!isLoggedIn) {
      // Guest mode - save locally
      await _handleGuestToggle(propertyId, currentStatus, propertyData);
      return;
    }

    // Logged in - call API
    try {
      final response = await _apiService.post<Map<String, dynamic>>(
        ApiEndpoints.addPropertyToWishlist,
        data: {
          'properties_ids': [propertyId],
        },
      );

      //debug//print('[WishlistCubit] 📥 API Response: $response');

      final status = response['status'];
      final message = response['message'] as String? ?? '';

      //debug//print('[WishlistCubit] - Status: $status');
      //debug//print('[WishlistCubit] - Message: $message');

      if (status == 1) {
        // Toggle the status
        final newStatus = !currentStatus;
        _favoriteStatus[propertyId] = newStatus;
        
        //debug//print('[WishlistCubit] ✅ New status: $newStatus');
        
        if (newStatus) {
          emit(WishlistAdded(propertyId: propertyId, message: message));
        } else {
          emit(WishlistRemoved(propertyId: propertyId, message: message));
        }
      } else {
        //debug//print('[WishlistCubit] ❌ Failed: $message');
        emit(WishlistError(propertyId: propertyId, message: message));
      }
    } catch (e) {
      //debug//print('[WishlistCubit] 💥 Exception: $e');
      emit(WishlistError(
        propertyId: propertyId,
        message: e.toString(),
      ));
    }
  }

  /// Handle toggle for guest users (local storage)
  Future<void> _handleGuestToggle(int propertyId, bool currentStatus, PropertyCardModel? propertyData) async {
    final newStatus = !currentStatus;
    _favoriteStatus[propertyId] = newStatus;

    if (newStatus) {
      // Add to guest favorites
      await _appStateService.addGuestFavoriteProperty(propertyId);
      
      // Save property data if provided
      if (propertyData != null) {
        _propertyDataCache[propertyId] = propertyData;
        await _appStateService.saveGuestFavoritePropertyData(propertyId, propertyData.toJson());
      }
      
      //debug//print('[WishlistCubit] ✅ Added to guest favorites: $propertyId');
      emit(WishlistAdded(propertyId: propertyId, message: 'تمت الإضافة للمفضلة'));
    } else {
      // Remove from guest favorites
      await _appStateService.removeGuestFavoriteProperty(propertyId);
      await _appStateService.removeGuestFavoritePropertyData(propertyId);
      _propertyDataCache.remove(propertyId);
      
      //debug//print('[WishlistCubit] ✅ Removed from guest favorites: $propertyId');
      emit(WishlistRemoved(propertyId: propertyId, message: 'تمت الإزالة من المفضلة'));
    }
  }

  /// Sync guest favorites to server after login
  Future<void> syncGuestFavoritesToServer() async {
    if (!_appStateService.isLoggedIn()) {
      //debug//print('[WishlistCubit] ⚠️ Cannot sync - not logged in');
      return;
    }

    final guestIds = _appStateService.getGuestFavoritePropertyIds();
    if (guestIds.isEmpty) {
      //debug//print('[WishlistCubit] ℹ️ No guest favorites to sync');
      return;
    }

    //debug//print('[WishlistCubit] 🔄 Syncing ${guestIds.length} guest favorites to server...');
    emit(WishlistSyncing(totalCount: guestIds.length));

    int successCount = 0;
    int failCount = 0;

    // Sync each property individually
    for (final propertyId in guestIds) {
      try {
        final response = await _apiService.post<Map<String, dynamic>>(
          ApiEndpoints.addPropertyToWishlist,
          data: {
            'properties_ids': [propertyId],
          },
        );

        final status = response['status'];
        if (status == 1) {
          successCount++;
          _favoriteStatus[propertyId] = true;
          //debug//print('[WishlistCubit] ✅ Synced property: $propertyId');
        } else {
          failCount++;
          //debug//print('[WishlistCubit] ❌ Failed to sync property: $propertyId - ${response['message']}');
        }
      } catch (e) {
        failCount++;
        //debug//print('[WishlistCubit] 💥 Error syncing property $propertyId: $e');
      }
    }

    // Clear guest favorites after sync
    await _appStateService.clearGuestFavoriteProperties();
    _propertyDataCache.clear();

    //debug//print('[WishlistCubit] 🎉 Sync complete: $successCount success, $failCount failed');
    emit(WishlistSyncComplete(
      successCount: successCount,
      failCount: failCount,
    ));
  }

  /// Check if there are guest favorites to sync
  bool hasGuestFavoritesToSync() {
    return _appStateService.hasGuestPropertyFavoritesToSync();
  }
}
