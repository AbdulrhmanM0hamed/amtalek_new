import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class AppStateService {
  static const String _isOnboardingCompletedKey = 'is_onboarding_completed';
  static const String _isLoggedInKey = 'is_logged_in';
  static const String _rememberMeKey = 'remember_me';
  static const String _savedEmailKey = 'saved_email';
  static const String _savedPasswordKey = 'saved_password';
  static const String _hasLoggedOutKey = 'has_logged_out';
  static const String _fcmTokenKey = 'fcm_token';

  // Token keys
  static const String _accessTokenKey = 'access_token';
  static const String _refreshTokenKey = 'refresh_token';
  static const String _accessTokenExpiresAtKey = 'access_token_expires_at';
  static const String _refreshTokenExpiresAtKey = 'refresh_token_expires_at';
  static const String _tokenTypeKey = 'token_type';

  // User type key (user, developer, broker)
  static const String _userTypeKey = 'user_type';
  
  // User ID key
  static const String _userIdKey = 'user_id';

  // Guest favorites keys
  static const String _guestFavoriteVendorsKey = 'guest_favorite_vendors';
  static const String _guestFavoriteVendorDataKey = 'guest_favorite_vendor_data';
  static const String _guestFavoritePropertiesKey = 'guest_favorite_properties';
  static const String _guestFavoritePropertyDataKey = 'guest_favorite_property_data';
  static const String _guestFavoriteProjectsKey = 'guest_favorite_projects';
  static const String _guestFavoriteProjectDataKey = 'guest_favorite_project_data';

  final SharedPreferences _prefs;

  AppStateService(this._prefs);

  // Onboarding state
  Future<void> setOnboardingCompleted(bool completed) async {
    await _prefs.setBool(_isOnboardingCompletedKey, completed);
  }

  bool isOnboardingCompleted() {
    return _prefs.getBool(_isOnboardingCompletedKey) ?? false;
  }

  // Login state
  Future<void> setLoggedIn(bool loggedIn) async {
    await _prefs.setBool(_isLoggedInKey, loggedIn);
  }

  bool isLoggedIn() {
    return _prefs.getBool(_isLoggedInKey) ?? false;
  }

  // Remember me functionality
  Future<void> setRememberMe(bool remember) async {
    await _prefs.setBool(_rememberMeKey, remember);
  }

  bool getRememberMe() {
    return _prefs.getBool(_rememberMeKey) ?? false;
  }

  // Save login credentials
  Future<void> saveCredentials(String email, String password) async {
    await _prefs.setString(_savedEmailKey, email);
    await _prefs.setString(_savedPasswordKey, password);
  }

  // Get saved credentials
  Map<String, String?> getSavedCredentials() {
    return {
      'email': _prefs.getString(_savedEmailKey),
      'password': _prefs.getString(_savedPasswordKey),
    };
  }

  // Get saved email
  String? getSavedEmail() {
    return _prefs.getString(_savedEmailKey);
  }

  // Get saved password
  String? getSavedPassword() {
    return _prefs.getString(_savedPasswordKey);
  }

  // Clear saved credentials
  Future<void> clearSavedCredentials() async {
    await _prefs.remove(_savedEmailKey);
    await _prefs.remove(_savedPasswordKey);
    await _prefs.setBool(_rememberMeKey, false);
  }

  // Logout state
  Future<void> setHasLoggedOut(bool hasLoggedOut) async {
    await _prefs.setBool(_hasLoggedOutKey, hasLoggedOut);
  }

  bool hasLoggedOut() {
    return _prefs.getBool(_hasLoggedOutKey) ?? false;
  }

  // FCM Token management
  Future<void> saveFcmToken(String fcmToken) async {
    await _prefs.setString(_fcmTokenKey, fcmToken);
  }

  String? getFcmToken() {
    return _prefs.getString(_fcmTokenKey);
  }

  Future<void> clearFcmToken() async {
    await _prefs.remove(_fcmTokenKey);
  }

  // Token Management
  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
    required String accessTokenExpiresAt,
    required String refreshTokenExpiresAt,
    String tokenType = 'Bearer',
  }) async {
    //print('[AppStateService] 💾 Saving tokens to SharedPreferences...');
    await _prefs.setString(_accessTokenKey, accessToken);
    await _prefs.setString(_refreshTokenKey, refreshToken);
    await _prefs.setString(_accessTokenExpiresAtKey, accessTokenExpiresAt);
    await _prefs.setString(_refreshTokenExpiresAtKey, refreshTokenExpiresAt);
    await _prefs.setString(_tokenTypeKey, tokenType);
    //print('[AppStateService] ✅ Tokens saved successfully');
  }

  String? getAccessToken() {
    return _prefs.getString(_accessTokenKey);
  }

  String? getRefreshToken() {
    return _prefs.getString(_refreshTokenKey);
  }

  String? getAccessTokenExpiresAt() {
    return _prefs.getString(_accessTokenExpiresAtKey);
  }

  String? getRefreshTokenExpiresAt() {
    return _prefs.getString(_refreshTokenExpiresAtKey);
  }

  String? getTokenType() {
    return _prefs.getString(_tokenTypeKey);
  }

  Future<void> clearTokens() async {
    // //print('[AppStateService] 🗑️ Clearing tokens from SharedPreferences...');
    await _prefs.remove(_accessTokenKey);
    await _prefs.remove(_refreshTokenKey);
    await _prefs.remove(_accessTokenExpiresAtKey);
    await _prefs.remove(_refreshTokenExpiresAtKey);
    await _prefs.remove(_tokenTypeKey);
    await _prefs.remove(_userTypeKey);
    await _prefs.remove(_userIdKey);
   // //print('[AppStateService] ✅ Tokens cleared successfully');
  }

  // User Type Management (user, developer, broker)
  Future<void> saveUserType(String userType) async {
    await _prefs.setString(_userTypeKey, userType);
  }

  String getUserType() {
    return _prefs.getString(_userTypeKey) ?? 'user';
  }

  // User ID Management
  Future<void> saveUserId(int userId) async {
    await _prefs.setInt(_userIdKey, userId);
  }

  int? getUserId() {
    return _prefs.getInt(_userIdKey);
  }

  /// Check if the given owner ID is the current logged-in user
  bool isCurrentUser(int ownerId) {
    final currentUserId = getUserId();
    return currentUserId != null && currentUserId == ownerId;
  }

  Future<void> clearUserId() async {
    await _prefs.remove(_userIdKey);
  }

  bool isDeveloperOrBroker() {
    final type = getUserType();
    return type == 'developer' || type == 'broker';
  }

  bool isDeveloper() {
    return getUserType() == 'developer';
  }

  bool isBroker() {
    return getUserType() == 'broker';
  }

  bool isAccessTokenExpired() {
    final expiresAt = getAccessTokenExpiresAt();
    if (expiresAt == null) return true;

    try {
      final expiryDate = DateTime.parse(expiresAt);
      return DateTime.now().isAfter(expiryDate);
    } catch (e) {
      return true;
    }
  }

  bool isRefreshTokenExpired() {
    final expiresAt = getRefreshTokenExpiresAt();
    if (expiresAt == null) return true;

    try {
      final expiryDate = DateTime.parse(expiresAt);
      return DateTime.now().isAfter(expiryDate);
    } catch (e) {
      return true;
    }
  }

  // Clear all app state (for complete reset)
  Future<void> clearAllState() async {
    await _prefs.remove(_isOnboardingCompletedKey);
    await _prefs.remove(_isLoggedInKey);
    await _prefs.remove(_rememberMeKey);
    await _prefs.remove(_savedEmailKey);
    await _prefs.remove(_savedPasswordKey);
    await _prefs.remove(_hasLoggedOutKey);
    await _prefs.remove(_fcmTokenKey);
    await clearTokens();
  }

  // Get initial route based on app state
  String getInitialRoute() {
    // If user has never completed onboarding, show onboarding
    if (!isOnboardingCompleted()) {
      return '/onboarding';
    }

    // Always go to home after onboarding, regardless of login status
    // Login will be handled when user tries to access profile
    return '/home';
  }

  // Handle successful login
  Future<void> handleSuccessfulLogin({
    required bool rememberMe,
    String? email,
    String? password,
  }) async {
    await setLoggedIn(true);
    await setHasLoggedOut(false);

    if (rememberMe && email != null && password != null) {
      await setRememberMe(true);
      await saveCredentials(email, password);
    } else {
      await clearSavedCredentials();
    }
  }

  // Handle logout
  Future<void> handleLogout() async {
    //print('[AppStateService] 🚪 Handling logout...');
    
    await setLoggedIn(false);
    //print('[AppStateService] - Logged in flag: false');
    
    await setHasLoggedOut(true);
    //print('[AppStateService] - Has logged out flag: true');

    // Clear FCM token on logout
    await clearFcmToken();
    //print('[AppStateService] - FCM token cleared');

    // Clear auth tokens
    await clearTokens();

    // Only clear credentials if remember me is false
    if (!getRememberMe()) {
      await clearSavedCredentials();
      //print('[AppStateService] - Credentials cleared (remember me was false)');
    } else {
      //print('[AppStateService] - Credentials kept (remember me is true)');
    }
    
    //print('[AppStateService] ✅ Logout handling completed');
  }

  // Handle account deletion - clear all user data
  Future<void> handleAccountDeletion() async {
    await setLoggedIn(false);
    await setHasLoggedOut(true);
    await clearSavedCredentials();
    // Keep onboarding state so user doesn't see onboarding again
    // but clear all other user-related data
  }

  // ==================== Guest Vendor Favorites ====================

  /// Get list of guest favorite vendor IDs
  List<int> getGuestFavoriteVendorIds() {
    final idsJson = _prefs.getString(_guestFavoriteVendorsKey);
    if (idsJson == null) return [];
    try {
      final List<dynamic> ids = jsonDecode(idsJson);
      return ids.cast<int>();
    } catch (e) {
      return [];
    }
  }

  /// Save guest favorite vendor IDs
  Future<void> saveGuestFavoriteVendorIds(List<int> ids) async {
    await _prefs.setString(_guestFavoriteVendorsKey, jsonEncode(ids));
  }

  /// Add vendor to guest favorites
  Future<void> addGuestFavoriteVendor(int vendorId) async {
    final ids = getGuestFavoriteVendorIds();
    if (!ids.contains(vendorId)) {
      ids.add(vendorId);
      await saveGuestFavoriteVendorIds(ids);
    }
  }

  /// Remove vendor from guest favorites
  Future<void> removeGuestFavoriteVendor(int vendorId) async {
    final ids = getGuestFavoriteVendorIds();
    ids.remove(vendorId);
    await saveGuestFavoriteVendorIds(ids);
  }

  /// Check if vendor is in guest favorites
  bool isGuestFavoriteVendor(int vendorId) {
    return getGuestFavoriteVendorIds().contains(vendorId);
  }

  /// Get guest favorite vendor data (full Agent JSON)
  Map<int, Map<String, dynamic>> getGuestFavoriteVendorData() {
    final dataJson = _prefs.getString(_guestFavoriteVendorDataKey);
    if (dataJson == null) return {};
    try {
      final Map<String, dynamic> data = jsonDecode(dataJson);
      return data.map((key, value) => MapEntry(int.parse(key), value as Map<String, dynamic>));
    } catch (e) {
      return {};
    }
  }

  /// Save vendor data for guest favorites
  Future<void> saveGuestFavoriteVendorData(int vendorId, Map<String, dynamic> vendorData) async {
    final data = getGuestFavoriteVendorData();
    data[vendorId] = vendorData;
    final jsonData = data.map((key, value) => MapEntry(key.toString(), value));
    await _prefs.setString(_guestFavoriteVendorDataKey, jsonEncode(jsonData));
  }

  /// Remove vendor data from guest favorites
  Future<void> removeGuestFavoriteVendorData(int vendorId) async {
    final data = getGuestFavoriteVendorData();
    data.remove(vendorId);
    final jsonData = data.map((key, value) => MapEntry(key.toString(), value));
    await _prefs.setString(_guestFavoriteVendorDataKey, jsonEncode(jsonData));
  }

  /// Clear all guest favorite vendors
  Future<void> clearGuestFavoriteVendors() async {
    await _prefs.remove(_guestFavoriteVendorsKey);
    await _prefs.remove(_guestFavoriteVendorDataKey);
  }

  /// Check if there are pending guest favorites to sync
  bool hasGuestFavoritesToSync() {
    return getGuestFavoriteVendorIds().isNotEmpty;
  }

  // ==================== Guest Property Favorites ====================

  /// Get list of guest favorite property IDs
  List<int> getGuestFavoritePropertyIds() {
    final idsJson = _prefs.getString(_guestFavoritePropertiesKey);
    if (idsJson == null) return [];
    try {
      final List<dynamic> ids = jsonDecode(idsJson);
      return ids.cast<int>();
    } catch (e) {
      return [];
    }
  }

  /// Save guest favorite property IDs
  Future<void> saveGuestFavoritePropertyIds(List<int> ids) async {
    await _prefs.setString(_guestFavoritePropertiesKey, jsonEncode(ids));
  }

  /// Add property to guest favorites
  Future<void> addGuestFavoriteProperty(int propertyId) async {
    final ids = getGuestFavoritePropertyIds();
    if (!ids.contains(propertyId)) {
      ids.add(propertyId);
      await saveGuestFavoritePropertyIds(ids);
    }
  }

  /// Remove property from guest favorites
  Future<void> removeGuestFavoriteProperty(int propertyId) async {
    final ids = getGuestFavoritePropertyIds();
    ids.remove(propertyId);
    await saveGuestFavoritePropertyIds(ids);
  }

  /// Check if property is in guest favorites
  bool isGuestFavoriteProperty(int propertyId) {
    return getGuestFavoritePropertyIds().contains(propertyId);
  }

  /// Get guest favorite property data (full PropertyCardModel JSON)
  Map<int, Map<String, dynamic>> getGuestFavoritePropertyData() {
    final dataJson = _prefs.getString(_guestFavoritePropertyDataKey);
    if (dataJson == null) return {};
    try {
      final Map<String, dynamic> data = jsonDecode(dataJson);
      return data.map((key, value) => MapEntry(int.parse(key), value as Map<String, dynamic>));
    } catch (e) {
      return {};
    }
  }

  /// Save property data for guest favorites
  Future<void> saveGuestFavoritePropertyData(int propertyId, Map<String, dynamic> propertyData) async {
    final data = getGuestFavoritePropertyData();
    data[propertyId] = propertyData;
    final jsonData = data.map((key, value) => MapEntry(key.toString(), value));
    await _prefs.setString(_guestFavoritePropertyDataKey, jsonEncode(jsonData));
  }

  /// Remove property data from guest favorites
  Future<void> removeGuestFavoritePropertyData(int propertyId) async {
    final data = getGuestFavoritePropertyData();
    data.remove(propertyId);
    final jsonData = data.map((key, value) => MapEntry(key.toString(), value));
    await _prefs.setString(_guestFavoritePropertyDataKey, jsonEncode(jsonData));
  }

  /// Clear all guest favorite properties
  Future<void> clearGuestFavoriteProperties() async {
    await _prefs.remove(_guestFavoritePropertiesKey);
    await _prefs.remove(_guestFavoritePropertyDataKey);
  }

  /// Check if there are pending guest property favorites to sync
  bool hasGuestPropertyFavoritesToSync() {
    return getGuestFavoritePropertyIds().isNotEmpty;
  }

  // ==================== Guest Project Favorites ====================

  /// Get list of guest favorite project IDs
  List<int> getGuestFavoriteProjectIds() {
    final idsJson = _prefs.getString(_guestFavoriteProjectsKey);
    if (idsJson == null) return [];
    try {
      final List<dynamic> ids = jsonDecode(idsJson);
      return ids.cast<int>();
    } catch (e) {
      return [];
    }
  }

  /// Save guest favorite project IDs
  Future<void> saveGuestFavoriteProjectIds(List<int> ids) async {
    await _prefs.setString(_guestFavoriteProjectsKey, jsonEncode(ids));
  }

  /// Add project to guest favorites
  Future<void> addGuestFavoriteProject(int projectId) async {
    final ids = getGuestFavoriteProjectIds();
    if (!ids.contains(projectId)) {
      ids.add(projectId);
      await saveGuestFavoriteProjectIds(ids);
    }
  }

  /// Remove project from guest favorites
  Future<void> removeGuestFavoriteProject(int projectId) async {
    final ids = getGuestFavoriteProjectIds();
    ids.remove(projectId);
    await saveGuestFavoriteProjectIds(ids);
  }

  /// Check if project is in guest favorites
  bool isGuestFavoriteProject(int projectId) {
    return getGuestFavoriteProjectIds().contains(projectId);
  }

  /// Get guest favorite project data (full ProjectItem JSON)
  Map<int, Map<String, dynamic>> getGuestFavoriteProjectData() {
    final dataJson = _prefs.getString(_guestFavoriteProjectDataKey);
    if (dataJson == null) return {};
    try {
      final Map<String, dynamic> data = jsonDecode(dataJson);
      return data.map((key, value) => MapEntry(int.parse(key), value as Map<String, dynamic>));
    } catch (e) {
      return {};
    }
  }

  /// Save project data for guest favorites
  Future<void> saveGuestFavoriteProjectData(int projectId, Map<String, dynamic> projectData) async {
    final data = getGuestFavoriteProjectData();
    data[projectId] = projectData;
    final jsonData = data.map((key, value) => MapEntry(key.toString(), value));
    await _prefs.setString(_guestFavoriteProjectDataKey, jsonEncode(jsonData));
  }

  /// Remove project data from guest favorites
  Future<void> removeGuestFavoriteProjectData(int projectId) async {
    final data = getGuestFavoriteProjectData();
    data.remove(projectId);
    final jsonData = data.map((key, value) => MapEntry(key.toString(), value));
    await _prefs.setString(_guestFavoriteProjectDataKey, jsonEncode(jsonData));
  }

  /// Clear all guest favorite projects
  Future<void> clearGuestFavoriteProjects() async {
    await _prefs.remove(_guestFavoriteProjectsKey);
    await _prefs.remove(_guestFavoriteProjectDataKey);
  }

  /// Check if there are pending guest project favorites to sync
  bool hasGuestProjectFavoritesToSync() {
    return getGuestFavoriteProjectIds().isNotEmpty;
  }
}
