import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/api_service.dart';
import '../../../../core/network/api_helper.dart';
import '../../../../core/models/property_card_model.dart';
import '../models/property_details_model.dart';

abstract class PropertyDetailsRepository {
  Future<ApiResult<PropertyDetailsModel>> getPropertyDetails(int propertyId);
  Future<ApiResult<List<PropertySlider>>> getPropertySliders(int propertyId);
  Future<ApiResult<PropertyOwner>> getPropertyOwner(int propertyId);
  Future<ApiResult<PropertySpecsResponse>> getPropertySpecs(int propertyId);
  Future<ApiResult<String>> getPropertyDescription(int propertyId);
  Future<ApiResult<List<PropertyInput>>> getPropertyInputs(int propertyId);
  Future<ApiResult<List<PropertyCardModel>>> getSimilarProperties(int propertyId);
  Future<ApiResult<PropertyDetailsModel>> getFullPropertyDetails(int propertyId);
  Future<ApiResult<String>> sendPropertyOffer({
    required int propertyId,
    required String name,
    required String phone,
    required String zipCode,
    required String email,
    required String offerType,
    required String offer,
  });
  Future<ApiResult<String>> sendPropertyMessage({
    required int propertyId,
    required String name,
    required String zipCode,
    required String mobile,
    required String email,
    required String message,
  });
}

class PropertyDetailsRepositoryImpl implements PropertyDetailsRepository {
  final ApiService _apiService;

  PropertyDetailsRepositoryImpl(this._apiService);

  @override
  Future<ApiResult<PropertyDetailsModel>> getPropertyDetails(int propertyId) async {
    return _apiService.safeGet<PropertyDetailsModel>(
      ApiEndpoints.getPropertyDetails(propertyId),
      fromJson: (json) {
        final data = json['data'] as Map<String, dynamic>;
        return PropertyDetailsModel.fromJson(data);
      },
    );
  }

  @override
  Future<ApiResult<List<PropertySlider>>> getPropertySliders(int propertyId) async {
    return _apiService.safeGet<List<PropertySlider>>(
      ApiEndpoints.getPropertySliders(propertyId),
      fromJson: (json) {
        final data = json['data'] as List<dynamic>;
        return PropertySlider.fromJsonList(data);
      },
    );
  }

  @override
  Future<ApiResult<PropertyOwner>> getPropertyOwner(int propertyId) async {
    return _apiService.safeGet<PropertyOwner>(
      ApiEndpoints.getPropertyOwner(propertyId),
      fromJson: (json) {
        final data = json['data'] as Map<String, dynamic>;
        return PropertyOwner.fromJson(data);
      },
    );
  }

  @override
  Future<ApiResult<PropertySpecsResponse>> getPropertySpecs(int propertyId) async {
    return _apiService.safeGet<PropertySpecsResponse>(
      ApiEndpoints.getPropertySpecs(propertyId),
      fromJson: (json) {
        final data = json['data'] as Map<String, dynamic>;
        return PropertySpecsResponse.fromJson(data);
      },
    );
  }

  @override
  Future<ApiResult<String>> getPropertyDescription(int propertyId) async {
    return _apiService.safeGet<String>(
      ApiEndpoints.getPropertyDescriptions(propertyId),
      fromJson: (json) {
        final data = json['data'] as Map<String, dynamic>;
        return data['description'] ?? '';
      },
    );
  }

  @override
  Future<ApiResult<List<PropertyInput>>> getPropertyInputs(int propertyId) async {
    return _apiService.safeGet<List<PropertyInput>>(
      ApiEndpoints.getPropertyInputs(propertyId),
      fromJson: (json) {
        final data = json['data'] as List<dynamic>;
        return PropertyInput.fromJsonList(data);
      },
    );
  }

  @override
  Future<ApiResult<List<PropertyCardModel>>> getSimilarProperties(int propertyId) async {
    return _apiService.safeGet<List<PropertyCardModel>>(
      ApiEndpoints.getSimilarProperties(propertyId),
      fromJson: (json) {
        final data = json['data'] as List<dynamic>;
        return data.map((e) => PropertyCardModel.fromJson(e as Map<String, dynamic>)).toList();
      },
    );
  }

  @override
  Future<ApiResult<String>> sendPropertyOffer({
    required int propertyId,
    required String name,
    required String phone,
    required String zipCode,
    required String email,
    required String offerType,
    required String offer,
  }) async {
    ////debug//print('[PropertyDetailsRepository] 🚀 Sending property offer to API');
    ////debug//print('[PropertyDetailsRepository] - Endpoint: ${ApiEndpoints.sendPropertyOfferToCompany}');
    ////debug//print('[PropertyDetailsRepository] - Data: {property_id: $propertyId, name: $name, phone: $phone, zip_code: $zipCode, email: $email, offer_type: $offerType, offer: $offer}');
    
    return _apiService.safePost<String>(
      ApiEndpoints.sendPropertyOfferToCompany,
      data: {
        'property_id': propertyId,
        'name': name,
        'phone': phone,
        'zip_code': zipCode,
        'email': email,
        'offer_type': offerType,
        'offer': offer,
      },
      fromJson: (json) {
        ////debug//print('[PropertyDetailsRepository] 📥 API Response: $json');
        // API returns status: 1 for success
        final status = json['status'];
        final message = json['message'] as String? ?? '';
        
        ////debug//print('[PropertyDetailsRepository] - Status: $status');
        ////debug//print('[PropertyDetailsRepository] - Message: $message');
        
        if (status == 1) {
          ////debug//print('[PropertyDetailsRepository] ✅ Offer sent successfully');
          return message;
        } else {
          ////debug//print('[PropertyDetailsRepository] ❌ Offer failed: $message');
          throw Exception(message);
        }
      },
    );
  }

  @override
  Future<ApiResult<String>> sendPropertyMessage({
    required int propertyId,
    required String name,
    required String zipCode,
    required String mobile,
    required String email,
    required String message,
  }) async {
    //debug//print('[PropertyDetailsRepository] 📨 Sending property message to API');
    //debug//print('[PropertyDetailsRepository] - Endpoint: ${ApiEndpoints.sendPropertyMessage}');
    //debug//print('[PropertyDetailsRepository] - Data: {property_id: $propertyId, name: $name, zip_code: $zipCode, mobile: $mobile, email: $email, message: $message}');
    
    return _apiService.safePost<String>(
      ApiEndpoints.sendPropertyMessage,
      data: {
        'property_id': propertyId,
        'name': name,
        'zip_code': zipCode,
        'mobile': mobile,
        'email': email,
        'message': message,
      },
      fromJson: (json) {
        //debug//print('[PropertyDetailsRepository] 📥 Message API Response: $json');
        final status = json['status'];
        final responseMessage = json['message'] as String? ?? '';
        
        //debug//print('[PropertyDetailsRepository] - Status: $status');
        //debug//print('[PropertyDetailsRepository] - Message: $responseMessage');
        
        if (status == 1) {
          //debug//print('[PropertyDetailsRepository] ✅ Message sent successfully');
          return responseMessage;
        } else {
          //debug//print('[PropertyDetailsRepository] ❌ Message failed: $responseMessage');
          throw Exception(responseMessage);
        }
      },
    );
  }

  @override
  Future<ApiResult<PropertyDetailsModel>> getFullPropertyDetails(int propertyId) async {
    // Fetch main property details first
    final detailsResult = await getPropertyDetails(propertyId);
    
    return detailsResult.when(
      success: (property) async {
        // Fetch all additional data in parallel
        final results = await Future.wait([
          getPropertySliders(propertyId),
          getPropertyOwner(propertyId),
          getPropertySpecs(propertyId),
          getPropertyDescription(propertyId),
          getPropertyInputs(propertyId),
        ]);

        // Extract results
        List<PropertySlider> sliders = [];
        PropertyOwner? owner;
        PropertySpecsResponse? specsResponse;
        String? description;
        List<PropertyInput> inputs = [];

        results[0].when(
          success: (data) => sliders = data as List<PropertySlider>,
          failure: (_) {},
        );

        results[1].when(
          success: (data) => owner = data as PropertyOwner,
          failure: (_) {},
        );

        results[2].when(
          success: (data) => specsResponse = data as PropertySpecsResponse,
          failure: (_) {},
        );

        results[3].when(
          success: (data) => description = data as String,
          failure: (_) {},
        );

        results[4].when(
          success: (data) => inputs = data as List<PropertyInput>,
          failure: (_) {},
        );

        // Combine all data into one model
        final fullProperty = property.copyWith(
          sliders: sliders,
          owner: owner,
          description: description,
          inputs: inputs,
          amenities: specsResponse?.amenities,
          category: specsResponse?.category,
          propertyType: specsResponse?.propertyType,
          autocads: specsResponse?.autocads,
        );

        return ApiResult.success(fullProperty);
      },
      failure: (error) => ApiResult.failure(error),
    );
  }
}

/// Response model for /property/{id}/specs endpoint
class PropertySpecsResponse {
  final String purpose;
  final PropertyCategory? category;
  final PropertyType? propertyType;
  final List<PropertyAutocad> autocads;
  final List<PropertyAmenity> amenities;

  PropertySpecsResponse({
    required this.purpose,
    this.category,
    this.propertyType,
    required this.autocads,
    required this.amenities,
  });

  factory PropertySpecsResponse.fromJson(Map<String, dynamic> json) {
    return PropertySpecsResponse(
      purpose: json['purpose'] ?? '',
      category: json['category'] != null 
          ? PropertyCategory.fromJson(json['category']) 
          : null,
      propertyType: json['property_type'] != null 
          ? PropertyType.fromJson(json['property_type']) 
          : null,
      autocads: json['autocads'] != null 
          ? PropertyAutocad.fromJsonList(json['autocads'] as List<dynamic>) 
          : [],
      amenities: json['amenities'] != null 
          ? PropertyAmenity.fromJsonList(json['amenities'] as List<dynamic>) 
          : [],
    );
  }
}
