import 'package:amtalek_new/core/network/api_endpoints.dart';

import '../../../../core/network/api_service.dart';
import '../../../../core/network/api_helper.dart';
import '../models/addon_model.dart';

class AddonsRepository {
  final ApiService _apiService;

  AddonsRepository(this._apiService);

  /// Get available addons
  Future<ApiResult<AddonsResponse>> getAddons() async {
    return await _apiService.safeGet<AddonsResponse>(
      ApiEndpoints.getAddons,
      fromJson: (data) => AddonsResponse.fromJson(data),
    );
  }

  /// Checkout addons
  Future<ApiResult<Map<String, dynamic>>> checkoutAddons(AddonCheckoutRequest request) async {
    return await _apiService.safePost<Map<String, dynamic>>(
      ApiEndpoints.checkoutAddon,
      data: request.toJson(),
      fromJson: (data) => data,
    );
  }
}
