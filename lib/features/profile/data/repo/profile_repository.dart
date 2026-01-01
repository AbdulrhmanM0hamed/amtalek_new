import 'dart:io';

import '../../../../core/network/api_service.dart';
import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/api_helper.dart';
import '../models/profile_response_model.dart';
import '../models/profile_stats_model.dart';
import '../models/offers_list_response.dart';
import '../models/my_properties_response.dart';
import '../../../../core/models/property_card_model.dart';
import '../models/pagination_meta.dart';
import '../models/favourite_vendors_response.dart';
import '../models/favourite_projects_response.dart';
import '../models/current_package_model.dart';

abstract class ProfileRepository {
  Future<ApiResult<ProfileResponseModel>> getMyProfile();
  Future<ApiResult<ProfileResponseModel>> updateProfile(
    Map<String, dynamic> data, {
    File? profileImage,
  });
  Future<ApiResult<OffersCountResponse>> getMyOffers();
  Future<ApiResult<OffersCountResponse>> getMyReceivedOffers();
  Future<ApiResult<OffersListResponse>> getMyOffersList({
    int page = 1,
    int perPage = 10,
  });
  Future<ApiResult<OffersListResponse>> getReceivedOffersList({
    int page = 1,
    int perPage = 10,
  });
  Future<ApiResult<MyPropertiesResponse>> getMyPropertiesList({
    int page = 1,
    int perPage = 10,
  });
  Future<ApiResult<void>> convertOfferToLead(int offerId);
  Future<ApiResult<MyPropertiesResponse>> getMyFavouritePropertiesList({
    int page = 1,
    int perPage = 10,
  });
  Future<ApiResult<PropertiesCountResponse>> getMyProperties();
  Future<ApiResult<PropertiesCountResponse>> getMyFavouriteProperties();
  Future<ApiResult<PropertiesCountResponse>> getMyFavouriteProjects();
  Future<ApiResult<PropertiesCountResponse>> getMyFavouriteVendors();
  Future<ApiResult<PackageResponse>> getMyCurrentPackage();
  Future<ApiResult<CurrentPackageResponse>> getMyCurrentPackageDetails();
  Future<ApiResult<FavouriteVendorsResponse>> getMyFavouriteVendorsList({
    int page = 1,
    int perPage = 10,
  });
  Future<ApiResult<FavouriteProjectsResponse>> getMyFavouriteProjectsList({
    int page = 1,
    int perPage = 10,
  });
}

class ProfileRepositoryImpl implements ProfileRepository {
  final ApiService _apiService;

  ProfileRepositoryImpl(this._apiService);

  @override
  Future<ApiResult<ProfileResponseModel>> getMyProfile() async {
    return await _apiService.safeGet<ProfileResponseModel>(
      ApiEndpoints.getMyProfile,
      fromJson: (data) {
        // API response structure: {status: 1, message: ..., data: {...}}
        // Extract the actual data from the response
        if (data is Map<String, dynamic> && data.containsKey('data')) {
          return ProfileResponseModel.fromJson(data['data']);
        }
        return ProfileResponseModel.fromJson(data);
      },
    );
  }

  @override
  Future<ApiResult<ProfileResponseModel>> updateProfile(
    Map<String, dynamic> data, {
    File? profileImage,
  }) async {
    // If image is provided, use multipart/form-data with POST
    if (profileImage != null) {
      //print('[ProfileRepository] Updating profile with image (POST multipart)');

      final result = await _apiService.safePostMultipart<ProfileResponseModel>(
        ApiEndpoints.updateProfile,
        data: data,
        files: {'profile_image': profileImage},
        fromJson: (response) {
          //print('[ProfileRepository] Update response (with image): $response');

          // API returns empty array in data field on success
          if (response is Map<String, dynamic>) {
            final responseData = response['data'];

            // If data is empty list or null, update was successful but no data returned
            if (responseData == null || responseData is List) {
              //print(
              //   '[ProfileRepository] Update successful, reloading profile...',
              // );
              throw Exception('UPDATE_SUCCESS_NO_DATA');
            }

            // If we got actual profile data, parse it
            if (responseData is Map<String, dynamic>) {
              return ProfileResponseModel.fromJson(responseData);
            }
          }

          throw Exception('Invalid response format');
        },
      );

      return result;
    }

    // Without image, use PATCH with JSON body
    //print('[ProfileRepository] Updating profile data only (PATCH JSON)');
    final result = await _apiService.safePost<ProfileResponseModel>(
      ApiEndpoints.updateProfile,
      data: data,
      fromJson: (response) {
        //print('[ProfileRepository] Update response (no image): $response');

        // API returns empty array in data field on success
        if (response is Map<String, dynamic>) {
          final responseData = response['data'];

          // If data is empty list or null, update was successful but no data returned
          if (responseData == null || responseData is List) {
            //print(
            //   '[ProfileRepository] Update successful (no image), but no profile data returned',
            // );
            // Return null to signal we need to reload profile
            throw Exception('UPDATE_SUCCESS_NO_DATA');
          }

          // If we got actual profile data, parse it
          if (responseData is Map<String, dynamic>) {
            return ProfileResponseModel.fromJson(responseData);
          }
        }

        throw Exception('Invalid response format');
      },
    );

    return result;
  }

  @override
  Future<ApiResult<OffersCountResponse>> getMyOffers() async {
    return await _apiService.safeGet<OffersCountResponse>(
      ApiEndpoints.getMyOffers,
      fromJson: (data) => OffersCountResponse.fromJson(data),
    );
  }

  @override
  Future<ApiResult<OffersCountResponse>> getMyReceivedOffers() async {
    return await _apiService.safeGet<OffersCountResponse>(
      ApiEndpoints.getMyReceivedOffers,
      fromJson: (data) => OffersCountResponse.fromJson(data),
    );
  }

  @override
  Future<ApiResult<PropertiesCountResponse>> getMyProperties() async {
    return await _apiService.safeGet<PropertiesCountResponse>(
      ApiEndpoints.getMyProperties,
      fromJson: (data) => PropertiesCountResponse.fromJson(data),
    );
  }

  @override
  Future<ApiResult<PropertiesCountResponse>> getMyFavouriteProperties() async {
    return await _apiService.safeGet<PropertiesCountResponse>(
      ApiEndpoints.getMyFavouriteProperties,
      fromJson: (data) => PropertiesCountResponse.fromJson(data),
    );
  }

  @override
  Future<ApiResult<PropertiesCountResponse>> getMyFavouriteProjects() async {
    return await _apiService.safeGet<PropertiesCountResponse>(
      ApiEndpoints.getMyFavouriteProjects,
      fromJson: (data) => PropertiesCountResponse.fromJson(data),
    );
  }

  @override
  Future<ApiResult<PropertiesCountResponse>> getMyFavouriteVendors() async {
    return await _apiService.safeGet<PropertiesCountResponse>(
      ApiEndpoints.getMyFavouriteVendors,
      fromJson: (data) => PropertiesCountResponse.fromJson(data),
    );
  }

  @override
  Future<ApiResult<OffersListResponse>> getMyOffersList({
    int page = 1,
    int perPage = 10,
  }) async {
    return await _apiService.safeGet<OffersListResponse>(
      ApiEndpoints.getMyOffers,
      queryParameters: {'page': page, 'per_page': perPage},
      fromJson: (data) => OffersListResponse.fromJson(data),
    );
  }

  @override
  Future<ApiResult<OffersListResponse>> getReceivedOffersList({
    int page = 1,
    int perPage = 10,
  }) async {
    return await _apiService.safeGet<OffersListResponse>(
      ApiEndpoints.getMyReceivedOffers,
      queryParameters: {'page': page, 'per_page': perPage},
      fromJson: (data) => OffersListResponse.fromJson(data),
    );
  }

  @override
  Future<ApiResult<PackageResponse>> getMyCurrentPackage() async {
    return await _apiService.safePost<PackageResponse>(
      ApiEndpoints.getMyCurrentPackage,
      fromJson: (data) => PackageResponse.fromJson(data),
    );
  }

  @override
  Future<ApiResult<CurrentPackageResponse>> getMyCurrentPackageDetails() async {
    return await _apiService.safePost<CurrentPackageResponse>(
      ApiEndpoints.getMyCurrentPackage,
      fromJson: (data) => CurrentPackageResponse.fromJson(data),
    );
  }

  @override
  Future<ApiResult<MyPropertiesResponse>> getMyPropertiesList({
    int page = 1,
    int perPage = 10,
  }) async {
    return await _apiService.safeGet<MyPropertiesResponse>(
      ApiEndpoints.getMyProperties,
      queryParameters: {'page': page, 'per_page': perPage},
      fromJson: (json) => MyPropertiesResponse.fromJson(json),
    );
  }

  @override
  Future<ApiResult<void>> convertOfferToLead(int offerId) async {
    return await _apiService.safePost(
      ApiEndpoints.convertOfferToLead,
      data: {'offer_id': offerId},
    );
  }

  @override
  Future<ApiResult<MyPropertiesResponse>> getMyFavouritePropertiesList({
    int page = 1,
    int perPage = 10,
  }) async {
    return await _apiService.safeGet<MyPropertiesResponse>(
      ApiEndpoints.getMyFavouriteProperties,
      queryParameters: {'page': page, 'per_page': perPage},
      fromJson: (json) {
        if (json is List) {
          return MyPropertiesResponse(
            properties: json.map((e) => PropertyCardModel.fromJson(e)).toList(),
            meta: PaginationMeta(
              currentPage: 1,
              lastPage: 1,
              total: json.length,
              perPage: json.length,
            ),
          );
        }
        return MyPropertiesResponse.fromJson(json);
      },
    );
  }

  @override
  Future<ApiResult<FavouriteVendorsResponse>> getMyFavouriteVendorsList({
    int page = 1,
    int perPage = 10,
  }) async {
    return await _apiService.safeGet<FavouriteVendorsResponse>(
      ApiEndpoints.getMyFavouriteVendors,
      queryParameters: {'page': page, 'per_page': perPage},
      fromJson: (json) => FavouriteVendorsResponse.fromJson(json),
    );
  }

  @override
  Future<ApiResult<FavouriteProjectsResponse>> getMyFavouriteProjectsList({
    int page = 1,
    int perPage = 10,
  }) async {
    return await _apiService.safeGet<FavouriteProjectsResponse>(
      ApiEndpoints.getMyFavouriteProjects,
      queryParameters: {'page': page, 'per_page': perPage},
      fromJson: (json) => FavouriteProjectsResponse.fromJson(json),
    );
  }
}
