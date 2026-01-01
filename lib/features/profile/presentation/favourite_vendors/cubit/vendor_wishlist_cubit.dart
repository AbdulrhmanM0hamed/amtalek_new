import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/network/app_state_service.dart';
import '../../../../agents/data/repo/agents_repository.dart';
import '../../../../agents/data/models/agents.dart';
import 'vendor_wishlist_state.dart';

class VendorWishlistCubit extends Cubit<VendorWishlistState> {
  final AgentsRepository _repository;
  final AppStateService _appStateService;

  // Track favorite status locally
  final Map<int, bool> _favoriteStatus = {};
  
  // Store vendor data for guest favorites
  final Map<int, Agent> _vendorDataCache = {};

  VendorWishlistCubit(this._repository, this._appStateService) : super(VendorWishlistInitial()) {
    _loadGuestFavorites();
  }

  /// Load guest favorites from local storage
  void _loadGuestFavorites() {
    if (!_appStateService.isLoggedIn()) {
      final guestIds = _appStateService.getGuestFavoriteVendorIds();
      for (final id in guestIds) {
        _favoriteStatus[id] = true;
      }
      
      // Load cached vendor data
      final vendorData = _appStateService.getGuestFavoriteVendorData();
      for (final entry in vendorData.entries) {
        try {
          _vendorDataCache[entry.key] = Agent.fromJson(entry.value);
        } catch (e) {
          //debug//print('[VendorWishlistCubit] Error loading vendor data: $e');
        }
      }
    }
  }

  /// Check if vendor is in favorites
  bool isFavorite(int vendorId) {
    // For guests, also check local storage
    if (!_appStateService.isLoggedIn()) {
      return _appStateService.isGuestFavoriteVendor(vendorId);
    }
    return _favoriteStatus[vendorId] ?? false;
  }

  /// Check if vendor is being tracked
  bool isTracked(int vendorId) {
    return _favoriteStatus.containsKey(vendorId);
  }

  /// Set initial favorite status (from API response)
  void setInitialFavoriteStatus(int vendorId, bool isFav) {
    // For guests, merge with local storage
    if (!_appStateService.isLoggedIn()) {
      final isGuestFav = _appStateService.isGuestFavoriteVendor(vendorId);
      _favoriteStatus[vendorId] = isFav || isGuestFav;
    } else {
      _favoriteStatus[vendorId] = isFav;
    }
  }

  /// Store vendor data for guest favorites display
  void cacheVendorData(Agent vendor) {
    _vendorDataCache[vendor.id] = vendor;
  }

  /// Get cached vendor data
  Agent? getCachedVendor(int vendorId) {
    return _vendorDataCache[vendorId];
  }

  /// Get all guest favorite vendors
  List<Agent> getGuestFavoriteVendors() {
    final guestIds = _appStateService.getGuestFavoriteVendorIds();
    final vendors = <Agent>[];
    
    for (final id in guestIds) {
      final vendor = _vendorDataCache[id];
      if (vendor != null) {
        vendors.add(vendor);
      }
    }
    
    return vendors;
  }

  /// Toggle wishlist status
  Future<void> toggleWishlist(int vendorId, {Agent? vendorData}) async {
    final isLoggedIn = _appStateService.isLoggedIn();
    final currentStatus = isFavorite(vendorId);

    //debug//print('[VendorWishlistCubit] 💖 Toggling wishlist for vendor: $vendorId');
    //debug//print('[VendorWishlistCubit] - Current status: $currentStatus');
    //debug//print('[VendorWishlistCubit] - Is logged in: $isLoggedIn');

    emit(VendorWishlistToggling(vendorId));

    if (!isLoggedIn) {
      // Guest mode - save locally
      await _handleGuestToggle(vendorId, currentStatus, vendorData);
      return;
    }

    // Logged in - call API
    final result = await _repository.addCompanyToWishlist(vendorId);

    result.when(
      success: (response) {
        final status = response['status'];
        final message = response['message'] as String? ?? '';

        //debug//print('[VendorWishlistCubit] 📥 API Response: $response');
        //debug//print('[VendorWishlistCubit] - Status: $status');
        //debug//print('[VendorWishlistCubit] - Message: $message');

        if (status == 1) {
          // Toggle the status
          final newStatus = !currentStatus;
          _favoriteStatus[vendorId] = newStatus;

          //debug//print('[VendorWishlistCubit] ✅ New status: $newStatus');

          if (newStatus) {
            emit(VendorWishlistAdded(vendorId: vendorId, message: message));
          } else {
            emit(VendorWishlistRemoved(vendorId: vendorId, message: message));
          }
        } else {
          //debug//print('[VendorWishlistCubit] ❌ Failed: $message');
          emit(VendorWishlistError(vendorId: vendorId, message: message));
        }
      },
      failure: (error) {
        //debug//print('[VendorWishlistCubit] 💥 Exception: ${error.message}');
        emit(VendorWishlistError(
          vendorId: vendorId,
          message: error.message,
        ));
      },
    );
  }

  /// Handle toggle for guest users (local storage)
  Future<void> _handleGuestToggle(int vendorId, bool currentStatus, Agent? vendorData) async {
    final newStatus = !currentStatus;
    _favoriteStatus[vendorId] = newStatus;

    if (newStatus) {
      // Add to guest favorites
      await _appStateService.addGuestFavoriteVendor(vendorId);
      
      // Save vendor data if provided
      if (vendorData != null) {
        _vendorDataCache[vendorId] = vendorData;
        await _appStateService.saveGuestFavoriteVendorData(vendorId, vendorData.toJson());
      }
      
      //debug//print('[VendorWishlistCubit] ✅ Added to guest favorites: $vendorId');
      emit(VendorWishlistAdded(vendorId: vendorId, message: 'تمت الإضافة للمفضلة'));
    } else {
      // Remove from guest favorites
      await _appStateService.removeGuestFavoriteVendor(vendorId);
      await _appStateService.removeGuestFavoriteVendorData(vendorId);
      _vendorDataCache.remove(vendorId);
      
      //debug//print('[VendorWishlistCubit] ✅ Removed from guest favorites: $vendorId');
      emit(VendorWishlistRemoved(vendorId: vendorId, message: 'تمت الإزالة من المفضلة'));
    }
  }

  /// Sync guest favorites to server after login
  Future<void> syncGuestFavoritesToServer() async {
    if (!_appStateService.isLoggedIn()) {
      //debug//print('[VendorWishlistCubit] ⚠️ Cannot sync - not logged in');
      return;
    }

    final guestIds = _appStateService.getGuestFavoriteVendorIds();
    if (guestIds.isEmpty) {
      //debug//print('[VendorWishlistCubit] ℹ️ No guest favorites to sync');
      return;
    }

    //debug//print('[VendorWishlistCubit] 🔄 Syncing ${guestIds.length} guest favorites to server...');
    emit(VendorWishlistSyncing(totalCount: guestIds.length));

    int successCount = 0;
    int failCount = 0;

    // Sync each vendor individually (API toggles, so we need to add one by one)
    for (final vendorId in guestIds) {
      final result = await _repository.addCompanyToWishlist(vendorId);
      
      result.when(
        success: (response) {
          final status = response['status'];
          if (status == 1) {
            successCount++;
            _favoriteStatus[vendorId] = true;
            //debug//print('[VendorWishlistCubit] ✅ Synced vendor: $vendorId');
          } else {
            failCount++;
            //debug//print('[VendorWishlistCubit] ❌ Failed to sync vendor: $vendorId - ${response['message']}');
          }
        },
        failure: (error) {
          failCount++;
          //debug//print('[VendorWishlistCubit] 💥 Error syncing vendor $vendorId: ${error.message}');
        },
      );
    }

    // Clear guest favorites after sync
    await _appStateService.clearGuestFavoriteVendors();
    _vendorDataCache.clear();

    //debug//print('[VendorWishlistCubit] 🎉 Sync complete: $successCount success, $failCount failed');
    emit(VendorWishlistSyncComplete(
      successCount: successCount,
      failCount: failCount,
    ));
  }

  /// Check if there are guest favorites to sync
  bool hasGuestFavoritesToSync() {
    return _appStateService.hasGuestFavoritesToSync();
  }
}
