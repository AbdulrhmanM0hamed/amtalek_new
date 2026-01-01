import '../../../../core/network/api_service.dart';
import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/api_helper.dart';
import '../models/packages_response.dart';
import '../models/checkout_response.dart';

abstract class PackagesRepository {
  Future<ApiResult<PackagesResponse>> getPackages({
    required String packageType,
  });

  Future<ApiResult<CheckoutResponse>> checkoutPackage({
    required CheckoutRequest request,
  });

  Future<ApiResult<PromoCodeResponse>> validatePromoCode({
    required PromoCodeRequest request,
  });
}

class PackagesRepositoryImpl implements PackagesRepository {
  final ApiService _apiService;

  PackagesRepositoryImpl(this._apiService);

  @override
  Future<ApiResult<PackagesResponse>> getPackages({
    required String packageType,
  }) async {
    return await _apiService.safeGet<PackagesResponse>(
      ApiEndpoints.getPackages,
      queryParameters: {
        'type': 'nk',
        'package_type': packageType,
      },
      fromJson: (data) => PackagesResponse.fromJson(data),
    );
  }

  @override
  Future<ApiResult<CheckoutResponse>> checkoutPackage({
    required CheckoutRequest request,
  }) async {
    return await _apiService.safePost<CheckoutResponse>(
      ApiEndpoints.checkoutPackage,
      data: request.toJson(),
      fromJson: (data) => CheckoutResponse.fromJson(data),
    );
  }

  @override
  Future<ApiResult<PromoCodeResponse>> validatePromoCode({
    required PromoCodeRequest request,
  }) async {
    return await _apiService.safePost<PromoCodeResponse>(
      ApiEndpoints.checkPromoCode,
      data: request.toJson(),
      fromJson: (data) => PromoCodeResponse.fromJson(data),
    );
  }
}
