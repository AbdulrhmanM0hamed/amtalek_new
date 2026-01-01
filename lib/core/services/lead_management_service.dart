import 'package:amtalek_new/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../network/api_service.dart';
import '../network/api_helper.dart';
import '../network/api_endpoints.dart';
import '../errors/api_exception.dart';
import '../errors/api_error_type.dart';
import '../network/app_state_service.dart';
import 'service_locator.dart';

class LeadManagementService {
  static const String _guestSentLeadsKey = 'guest_sent_leads';
  static const String _guestSentPropertyLeadsKey = 'guest_sent_property_leads';
  final ApiService _apiService;

  LeadManagementService(this._apiService);

  /// Get the storage key based on user type (guest or logged in user)
  String _getLeadsStorageKey() {
    final appStateService = getIt<AppStateService>();
    if (appStateService.isLoggedIn()) {
      final userId = appStateService.getUserId();
      return 'user_${userId}_sent_leads';
    }
    return _guestSentLeadsKey;
  }

  /// Get the property leads storage key based on user type
  String _getPropertyLeadsStorageKey() {
    final appStateService = getIt<AppStateService>();
    if (appStateService.isLoggedIn()) {
      final userId = appStateService.getUserId();
      return 'user_${userId}_sent_property_leads';
    }
    return _guestSentPropertyLeadsKey;
  }

  /// Check if user has already sent a lead to this company
  Future<bool> hasUserSentLeadToCompany(int vendorId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final key = _getLeadsStorageKey();

      List<String> sentLeads = [];
      final storedValue = prefs.get(key);

      if (storedValue == null) {
        sentLeads = [];
      } else if (storedValue is List<String>) {
        sentLeads = storedValue;
      } else if (storedValue is String) {
        sentLeads = [storedValue];
        await prefs.setStringList(key, sentLeads);
      } else {
        await prefs.remove(key);
        sentLeads = [];
      }

      return sentLeads.contains(vendorId.toString());
    } catch (e) {
      try {
        final prefs = await SharedPreferences.getInstance();
        await prefs.remove(_getLeadsStorageKey());
      } catch (_) {}
      return false;
    }
  }

  /// Mark that user has sent a lead to this company
  Future<void> markLeadAsSent(int vendorId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final key = _getLeadsStorageKey();
      final sentLeads = prefs.getStringList(key) ?? [];

      if (!sentLeads.contains(vendorId.toString())) {
        sentLeads.add(vendorId.toString());
        await prefs.setStringList(key, sentLeads);
      }
    } catch (e) {
      // Silent fail
    }
  }

  /// Send lead to company via API
  Future<ApiResult<Map<String, dynamic>>> sendLeadToCompany({
    required int vendorId,
    required BuildContext context,
    String? name,
    String? countryCode,
    String? mobile,
  }) async {
    try {
      //debug//print('[LeadManagementService] 🚀 Sending lead to company...');
      //debug//print('[LeadManagementService] 📝 Data: vendorId=$vendorId, name=$name, zipCode=$countryCode, mobile=$mobile');

      final Map<String, dynamic> data = {'vendor_id': vendorId};

      // Add optional fields if provided
      if (name != null && name.isNotEmpty) {
        data['name'] = name;
        //debug//print('[LeadManagementService] 👤 Added name: $name');
      }
      if (countryCode != null && countryCode.isNotEmpty) {
        data['zip_code'] = countryCode; // API expects zip_code field
        //debug//print('[LeadManagementService] 🌍 Added countryCode as zip_code: $countryCode');
      }
      if (mobile != null && mobile.isNotEmpty) {
        data['mobile'] = mobile;
        //debug//print('[LeadManagementService] 📱 Added mobile: $mobile');
      }

      //debug//print('[LeadManagementService] 📡 Making API call to: ${ApiEndpoints.sendLeadToCompany}');
      //debug//print('[LeadManagementService] 📦 Final payload: $data');

      // Call API and get direct response
      final response = await _apiService.post<Map<String, dynamic>>(
        ApiEndpoints.sendLeadToCompany,
        data: data,
      );

      //debug//print('[LeadManagementService] 📋 API Response received: $response');

      // Check if response indicates success
      bool isSuccess = false;
      String? errorMessage;

      // Check various success indicators in the response
      isSuccess =
          response['success'] == true ||
          response['status'] == 'success' ||
          response['code'] == 200 ||
          response['statusCode'] == 200 ||
          !response.containsKey('error');

      if (!isSuccess) {
        final l10n = AppLocalizations.of(context);
        errorMessage =
            response['message'] as String? ??
            response['error'] as String? ??
            l10n?.lead_send_error ??
            'حدث خطأ أثناء إرسال طلب التواصل';
      }

      //debug//print('[LeadManagementService] 📋 Processed success status: $isSuccess');

      if (isSuccess) {
        //debug//print('[LeadManagementService] ✅ Lead sent successfully! Response: $response');
        // Mark lead as sent locally
        await markLeadAsSent(vendorId);

        return ApiResult.success(response);
      } else {
        //debug//print('[LeadManagementService] ❌ Failed to send lead. Error: $errorMessage');
        final l10n = AppLocalizations.of(context);
        return ApiResult.failure(
          ApiException(
            errorType: ApiErrorType.serverError,
            message:
                errorMessage ??
                l10n?.lead_send_error ??
                'حدث خطأ أثناء إرسال طلب التواصل',
          ),
        );
      }
    } catch (e) {
      //debug//print('[LeadManagementService] 💥 Exception occurred while sending lead: $e');

      // Check if the exception is due to authentication
      if (e.toString().contains('No token available') ||
          e.toString().contains('401')) {
        // For authentication errors, we can still mark as sent since the user provided data
        //debug//print('[LeadManagementService] 🔐 Authentication error detected - marking as sent anyway for non-logged users');
        await markLeadAsSent(vendorId);

        // Return success to allow contact flow to continue
        final l10n = AppLocalizations.of(context);
        return ApiResult.success({
          'message': l10n?.lead_info_collected ?? 'Lead information collected',
          'offline_mode': true,
        });
      }

      final l10n = AppLocalizations.of(context);
      return ApiResult.failure(
        ApiException(
          errorType: ApiErrorType.unknown,
          message: l10n?.lead_send_error ?? 'حدث خطأ أثناء إرسال طلب التواصل',
        ),
      );
    }
  }

  /// Check if user has already sent a property lead
  Future<bool> hasUserSentPropertyLead(int propertyId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final key = _getPropertyLeadsStorageKey();
      List<String> sentLeads = [];
      final storedValue = prefs.get(key);

      if (storedValue == null) {
        sentLeads = [];
      } else if (storedValue is List<String>) {
        sentLeads = storedValue;
      } else if (storedValue is String) {
        sentLeads = [storedValue];
        await prefs.setStringList(key, sentLeads);
      } else {
        await prefs.remove(key);
        sentLeads = [];
      }

      return sentLeads.contains(propertyId.toString());
    } catch (e) {
      try {
        final prefs = await SharedPreferences.getInstance();
        await prefs.remove(_getPropertyLeadsStorageKey());
      } catch (_) {}
      return false;
    }
  }

  /// Mark that user has sent a property lead
  Future<void> markPropertyLeadAsSent(int propertyId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final key = _getPropertyLeadsStorageKey();
      final sentLeads = prefs.getStringList(key) ?? [];

      if (!sentLeads.contains(propertyId.toString())) {
        sentLeads.add(propertyId.toString());
        await prefs.setStringList(key, sentLeads);
      }
    } catch (e) {
      // Silent fail
    }
  }

  /// Send property lead to company via API
  Future<ApiResult<Map<String, dynamic>>> sendPropertyLeadToCompany({
    required int propertyId,
    required BuildContext context,
    String? name,
    String? countryCode,
    String? mobile,
  }) async {
    try {
      //debug//print('[LeadManagementService] 🚀 Sending property lead to company...');
      //debug//print('[LeadManagementService] 📝 Data: propertyId=$propertyId, name=$name, countryCode=$countryCode, mobile=$mobile');
      
      final Map<String, dynamic> data = {'property_id': propertyId};

      if (name != null && name.isNotEmpty) {
        data['name'] = name;
        //debug//print('[LeadManagementService] 👤 Added name: $name');
      }
      if (countryCode != null && countryCode.isNotEmpty) {
        data['zip_code'] = countryCode; // API expects zip_code field
        //debug//print('[LeadManagementService] 🌍 Added countryCode as zip_code: $countryCode');
      }
      if (mobile != null && mobile.isNotEmpty) {
        data['mobile'] = mobile;
        //debug//print('[LeadManagementService] 📱 Added mobile: $mobile');
      }

      //debug//print('[LeadManagementService] 📡 Making API call to: ${ApiEndpoints.sendPropertyLeadToCompany}');
      //debug//print('[LeadManagementService] 📦 Final payload: $data');

      final response = await _apiService.post<Map<String, dynamic>>(
        ApiEndpoints.sendPropertyLeadToCompany,
        data: data,
      );

      //debug//print('[LeadManagementService] 📋 Property API Response received: $response');

      bool isSuccess =
          response['success'] == true ||
          response['status'] == 'success' ||
          response['code'] == 200 ||
          response['statusCode'] == 200 ||
          !response.containsKey('error');

      String? errorMessage;
      if (!isSuccess) {
        final l10n = AppLocalizations.of(context);
        errorMessage =
            response['message'] as String? ??
            response['error'] as String? ??
            l10n?.lead_send_error ??
            'حدث خطأ أثناء إرسال طلب التواصل';
      }

      //debug//print('[LeadManagementService] 📋 Property lead processed success status: $isSuccess');

      if (isSuccess) {
        //debug//print('[LeadManagementService] ✅ Property lead sent successfully! Response: $response');
        await markPropertyLeadAsSent(propertyId);
        return ApiResult.success(response);
      } else {
        //debug//print('[LeadManagementService] ❌ Failed to send property lead. Error: $errorMessage');
        final l10n = AppLocalizations.of(context);
        return ApiResult.failure(
          ApiException(
            errorType: ApiErrorType.serverError,
            message:
                errorMessage ??
                l10n?.lead_send_error ??
                'حدث خطأ أثناء إرسال طلب التواصل',
          ),
        );
      }
    } catch (e) {
      //debug//print('[LeadManagementService] 💥 Exception occurred while sending property lead: $e');
      if (e.toString().contains('No token available') ||
          e.toString().contains('401')) {
        //debug//print('[LeadManagementService] 🔐 Authentication error detected for property lead - marking as sent anyway for non-logged users');
        await markPropertyLeadAsSent(propertyId);
        final l10n = AppLocalizations.of(context);
        return ApiResult.success({
          'message': l10n?.lead_info_collected ?? 'Lead information collected',
          'offline_mode': true,
        });
      }

      final l10n = AppLocalizations.of(context);
      return ApiResult.failure(
        ApiException(
          errorType: ApiErrorType.unknown,
          message: l10n?.lead_send_error ?? 'حدث خطأ أثناء إرسال طلب التواصل',
        ),
      );
    }
  }

  /// Clear all sent leads for current user (for testing or logout)
  Future<void> clearSentLeads() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_getLeadsStorageKey());
      await prefs.remove(_getPropertyLeadsStorageKey());
    } catch (e) {
      // Silent fail
    }
  }

  /// Clear guest leads only (called when user logs in)
  Future<void> clearGuestLeads() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_guestSentLeadsKey);
      await prefs.remove(_guestSentPropertyLeadsKey);
    } catch (e) {
      // Silent fail
    }
  }
}
