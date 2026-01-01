import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/api_service.dart';
import '../../../../core/network/app_state_service.dart';
import '../../data/models/projects_extra_sections_response.dart';
import 'project_wishlist_state.dart';

class ProjectWishlistCubit extends Cubit<ProjectWishlistState> {
  final ApiService _apiService;
  final AppStateService _appStateService;
  
  // Track favorite status locally
  final Map<int, bool> _favoriteStatus = {};
  
  // Store project data for guest favorites
  final Map<int, ProjectItem> _projectDataCache = {};

  ProjectWishlistCubit(this._apiService, this._appStateService) : super(ProjectWishlistInitial()) {
    _loadGuestFavorites();
  }

  /// Load guest favorites from local storage
  void _loadGuestFavorites() {
    if (!_appStateService.isLoggedIn()) {
      final guestIds = _appStateService.getGuestFavoriteProjectIds();
      for (final id in guestIds) {
        _favoriteStatus[id] = true;
      }
      
      // Load cached project data
      final projectData = _appStateService.getGuestFavoriteProjectData();
      for (final entry in projectData.entries) {
        try {
          _projectDataCache[entry.key] = ProjectItem.fromJson(entry.value);
        } catch (e) {
          //debug//print('[ProjectWishlistCubit] Error loading project data: $e');
        }
      }
    }
  }

  /// Check if project is in favorites
  bool isFavorite(int projectId) {
    // For guests, also check local storage
    if (!_appStateService.isLoggedIn()) {
      return _appStateService.isGuestFavoriteProject(projectId);
    }
    return _favoriteStatus[projectId] ?? false;
  }

  /// Check if project is being tracked
  bool isTracked(int projectId) {
    return _favoriteStatus.containsKey(projectId);
  }

  /// Set initial favorite status (from API response)
  void setInitialFavoriteStatus(int projectId, bool isFav) {
    // For guests, merge with local storage
    if (!_appStateService.isLoggedIn()) {
      final isGuestFav = _appStateService.isGuestFavoriteProject(projectId);
      _favoriteStatus[projectId] = isFav || isGuestFav;
    } else {
      _favoriteStatus[projectId] = isFav;
    }
  }


  /// Store project data for guest favorites display
  void cacheProjectData(ProjectItem project) {
    if (project.id > 0) {
      _projectDataCache[project.id] = project;
    }
  }

  /// Get cached project data
  ProjectItem? getCachedProject(int projectId) {
    return _projectDataCache[projectId];
  }

  /// Get all guest favorite projects
  List<ProjectItem> getGuestFavoriteProjects() {
    final guestIds = _appStateService.getGuestFavoriteProjectIds();
    final projects = <ProjectItem>[];
    
    for (final id in guestIds) {
      final project = _projectDataCache[id];
      if (project != null) {
        projects.add(project);
      }
    }
    
    return projects;
  }

  /// Toggle wishlist status
  Future<void> toggleWishlist(int projectId, {ProjectItem? projectData}) async {
    final isLoggedIn = _appStateService.isLoggedIn();
    final currentStatus = isFavorite(projectId);
    
    //debug//print('[ProjectWishlistCubit] 💖 Toggling wishlist for project: $projectId');
    //debug//print('[ProjectWishlistCubit] - Current status: $currentStatus');
    //debug//print('[ProjectWishlistCubit] - Is logged in: $isLoggedIn');
    
    emit(ProjectWishlistToggling(projectId));

    if (!isLoggedIn) {
      // Guest mode - save locally
      await _handleGuestToggle(projectId, currentStatus, projectData);
      return;
    }

    // Logged in - call API
    try {
      final response = await _apiService.post<Map<String, dynamic>>(
        ApiEndpoints.addProjectToWishlist,
        data: {
          'projects_ids': [projectId],
        },
      );

      //debug//print('[ProjectWishlistCubit] 📥 API Response: $response');

      final status = response['status'];
      final message = response['message'] as String? ?? '';

      //debug//print('[ProjectWishlistCubit] - Status: $status');
      //debug//print('[ProjectWishlistCubit] - Message: $message');

      if (status == 1) {
        // Toggle the status
        final newStatus = !currentStatus;
        _favoriteStatus[projectId] = newStatus;
        
        //debug//print('[ProjectWishlistCubit] ✅ New status: $newStatus');
        
        if (newStatus) {
          emit(ProjectWishlistAdded(projectId: projectId, message: message));
        } else {
          emit(ProjectWishlistRemoved(projectId: projectId, message: message));
        }
      } else {
        //debug//print('[ProjectWishlistCubit] ❌ Failed: $message');
        emit(ProjectWishlistError(projectId: projectId, message: message));
      }
    } catch (e) {
      //debug//print('[ProjectWishlistCubit] 💥 Exception: $e');
      emit(ProjectWishlistError(
        projectId: projectId,
        message: e.toString(),
      ));
    }
  }

  /// Handle toggle for guest users (local storage)
  Future<void> _handleGuestToggle(int projectId, bool currentStatus, ProjectItem? projectData) async {
    final newStatus = !currentStatus;
    _favoriteStatus[projectId] = newStatus;

    if (newStatus) {
      // Add to guest favorites
      await _appStateService.addGuestFavoriteProject(projectId);
      
      // Save project data if provided
      if (projectData != null) {
        _projectDataCache[projectId] = projectData;
        await _appStateService.saveGuestFavoriteProjectData(projectId, projectData.toJson());
      }
      
      //debug//print('[ProjectWishlistCubit] ✅ Added to guest favorites: $projectId');
      emit(ProjectWishlistAdded(projectId: projectId, message: 'تمت الإضافة للمفضلة'));
    } else {
      // Remove from guest favorites
      await _appStateService.removeGuestFavoriteProject(projectId);
      await _appStateService.removeGuestFavoriteProjectData(projectId);
      _projectDataCache.remove(projectId);
      
      //debug//print('[ProjectWishlistCubit] ✅ Removed from guest favorites: $projectId');
      emit(ProjectWishlistRemoved(projectId: projectId, message: 'تمت الإزالة من المفضلة'));
    }
  }

  /// Sync guest favorites to server after login
  Future<void> syncGuestFavoritesToServer() async {
    if (!_appStateService.isLoggedIn()) {
      //debug//print('[ProjectWishlistCubit] ⚠️ Cannot sync - not logged in');
      return;
    }

    final guestIds = _appStateService.getGuestFavoriteProjectIds();
    if (guestIds.isEmpty) {
      //debug//print('[ProjectWishlistCubit] ℹ️ No guest favorites to sync');
      return;
    }

    //debug//print('[ProjectWishlistCubit] 🔄 Syncing ${guestIds.length} guest favorites to server...');
    emit(ProjectWishlistSyncing(totalCount: guestIds.length));

    int successCount = 0;
    int failCount = 0;

    // Sync each project individually
    for (final projectId in guestIds) {
      try {
        final response = await _apiService.post<Map<String, dynamic>>(
          ApiEndpoints.addProjectToWishlist,
          data: {
            'projects_ids': [projectId],
          },
        );

        final status = response['status'];
        if (status == 1) {
          successCount++;
          _favoriteStatus[projectId] = true;
          //debug//print('[ProjectWishlistCubit] ✅ Synced project: $projectId');
        } else {
          failCount++;
          //debug//print('[ProjectWishlistCubit] ❌ Failed to sync project: $projectId - ${response['message']}');
        }
      } catch (e) {
        failCount++;
        //debug//print('[ProjectWishlistCubit] 💥 Error syncing project $projectId: $e');
      }
    }

    // Clear guest favorites after sync
    await _appStateService.clearGuestFavoriteProjects();
    _projectDataCache.clear();

    //debug//print('[ProjectWishlistCubit] 🎉 Sync complete: $successCount success, $failCount failed');
    emit(ProjectWishlistSyncComplete(
      successCount: successCount,
      failCount: failCount,
    ));
  }

  /// Check if there are guest favorites to sync
  bool hasGuestFavoritesToSync() {
    return _appStateService.hasGuestProjectFavoritesToSync();
  }
}
