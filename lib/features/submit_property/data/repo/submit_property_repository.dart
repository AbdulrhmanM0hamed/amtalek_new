import 'dart:io';
import 'package:dio/dio.dart';
import '../../../../core/network/api_service.dart';
import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/api_helper.dart';
import '../models/property_settings_models.dart';
import '../models/submit_property_form_data.dart';

abstract class SubmitPropertyRepository {
  Future<ApiResult<List<PropertyPurpose>>> getPurposes();
  Future<ApiResult<List<PropertyCategory>>> getCategories(int purposeId);
  Future<ApiResult<List<PropertyType>>> getPropertyTypes(int categoryId);
  Future<ApiResult<List<PropertyInput>>> getPropertyInputs(int typeId);
  Future<ApiResult<List<PropertyAmenity>>> getAmenities();
  Future<ApiResult<List<FinishingType>>> getFinishingTypes();
  Future<ApiResult<List<PropertyCurrency>>> getCurrencies();
  Future<ApiResult<List<ReceptionFloorType>>> getReceptionTypes();
  Future<ApiResult<Map<String, dynamic>>> submitProperty(SubmitPropertyFormData formData);
}

class SubmitPropertyRepositoryImpl implements SubmitPropertyRepository {
  final ApiService _apiService;

  SubmitPropertyRepositoryImpl(this._apiService);

  @override
  Future<ApiResult<List<PropertyPurpose>>> getPurposes() async {
    return await _apiService.safeGet<List<PropertyPurpose>>(
      ApiEndpoints.getPropertyPurposes,
      fromJson: (data) {
        final list = data['data'] as List<dynamic>? ?? [];
        return list.map((e) => PropertyPurpose.fromJson(e)).toList();
      },
    );
  }

  @override
  Future<ApiResult<List<PropertyCategory>>> getCategories(int purposeId) async {
    return await _apiService.safeGet<List<PropertyCategory>>(
      ApiEndpoints.getPropertyCategories(purposeId),
      fromJson: (data) {
        final list = data['data'] as List<dynamic>? ?? [];
        return list.map((e) => PropertyCategory.fromJson(e)).toList();
      },
    );
  }

  @override
  Future<ApiResult<List<PropertyType>>> getPropertyTypes(int categoryId) async {
    return await _apiService.safeGet<List<PropertyType>>(
      ApiEndpoints.getPropertyTypes(categoryId),
      fromJson: (data) {
        final list = data['data'] as List<dynamic>? ?? [];
        return list.map((e) => PropertyType.fromJson(e)).toList();
      },
    );
  }

  @override
  Future<ApiResult<List<PropertyInput>>> getPropertyInputs(int typeId) async {
    return await _apiService.safeGet<List<PropertyInput>>(
      ApiEndpoints.getPropertyInputsInAddProperty(typeId),
      fromJson: (data) {
        final inputsData = data['data'] as Map<String, dynamic>? ?? {};
        final list = inputsData['get_inputs'] as List<dynamic>? ?? [];
        return list.map((e) => PropertyInput.fromJson(e)).toList();
      },
    );
  }

  @override
  Future<ApiResult<List<PropertyAmenity>>> getAmenities() async {
    return await _apiService.safeGet<List<PropertyAmenity>>(
      ApiEndpoints.getAmenities,
      fromJson: (data) {
        final list = data['data'] as List<dynamic>? ?? [];
        return list.map((e) => PropertyAmenity.fromJson(e)).toList();
      },
    );
  }

  @override
  Future<ApiResult<List<FinishingType>>> getFinishingTypes() async {
    return await _apiService.safeGet<List<FinishingType>>(
      ApiEndpoints.getFinishingTypes,
      fromJson: (data) {
        final list = data['data'] as List<dynamic>? ?? [];
        return list.map((e) => FinishingType.fromJson(e)).toList();
      },
    );
  }

  @override
  Future<ApiResult<List<PropertyCurrency>>> getCurrencies() async {
    return await _apiService.safeGet<List<PropertyCurrency>>(
      ApiEndpoints.getCurrencies,
      fromJson: (data) {
        final list = data['data'] as List<dynamic>? ?? [];
        return list.map((e) => PropertyCurrency.fromJson(e)).toList();
      },
    );
  }

  @override
  Future<ApiResult<List<ReceptionFloorType>>> getReceptionTypes() async {
    return await _apiService.safeGet<List<ReceptionFloorType>>(
      ApiEndpoints.getReceptionTypes,
      fromJson: (data) {
        final list = data['data'] as List<dynamic>? ?? [];
        return list.map((e) => ReceptionFloorType.fromJson(e)).toList();
      },
    );
  }

  @override
  Future<ApiResult<Map<String, dynamic>>> submitProperty(SubmitPropertyFormData formData) async {
    final data = FormData();

    // Fixed values
    data.fields.add(const MapEntry('calc_roi', 'no'));
    data.fields.add(const MapEntry('sold', 'no'));
    data.fields.add(const MapEntry('on_site', 'yes'));
    data.fields.add(const MapEntry('our_commission', '0'));

    // Purpose & Category & Type
    data.fields.add(MapEntry('property_purpose', formData.purpose!.id.toString()));
    data.fields.add(MapEntry('category', formData.category!.id.toString()));
    data.fields.add(MapEntry('property_type', formData.propertyType!.id.toString()));

    // Location
    data.fields.add(MapEntry('country', formData.countryId.toString()));
    data.fields.add(MapEntry('city', formData.cityId.toString()));
    data.fields.add(MapEntry('region', formData.regionId.toString()));
    if (formData.subRegionId != null) {
      data.fields.add(MapEntry('sub_region', formData.subRegionId.toString()));
    }

    // Details
    data.fields.add(MapEntry('title_en', formData.titleEn));
    data.fields.add(MapEntry('title_ar', formData.titleAr));
    data.fields.add(MapEntry('address_en', formData.addressEn));
    data.fields.add(MapEntry('address_ar', formData.addressAr));
    data.fields.add(MapEntry('description_en', formData.descriptionEn));
    data.fields.add(MapEntry('description_ar', formData.descriptionAr));

    if (formData.videoUrl != null && formData.videoUrl!.isNotEmpty) {
      data.fields.add(MapEntry('video', formData.videoUrl!));
    }
    if (formData.locationIframe != null && formData.locationIframe!.isNotEmpty) {
      data.fields.add(MapEntry('location', formData.locationIframe!));
    }

    // Dynamic Inputs
    formData.inputValues.forEach((inputId, value) {
      data.fields.add(MapEntry('inputs[$inputId]', value.toString()));
    });

    // Finishing
    if (formData.finishing != null) {
      data.fields.add(MapEntry('finishing', formData.finishing!.id.toString()));
    }
    if (formData.receptionFloorType != null) {
      data.fields.add(MapEntry('reception_floor_type', formData.receptionFloorType!.id.toString()));
    }

    // Amenities
    for (int i = 0; i < formData.selectedAmenityIds.length; i++) {
      data.fields.add(MapEntry('amenities[$i]', formData.selectedAmenityIds[i].toString()));
    }

    // Pricing
    data.fields.add(MapEntry('for_what', formData.forWhat));
    data.fields.add(MapEntry('priority', formData.priority));
    data.fields.add(MapEntry('currency', formData.currency!.id.toString()));

    if (formData.salePrice != null) {
      data.fields.add(MapEntry('sale_price', formData.salePrice!.toStringAsFixed(0)));
    }
    if (formData.rentPrice != null) {
      data.fields.add(MapEntry('rent_price', formData.rentPrice!.toStringAsFixed(0)));
    }
    if (formData.rentDuration != null) {
      data.fields.add(MapEntry('rent_duration', formData.rentDuration!));
    }

    // Primary Image
    if (formData.primaryImage != null) {
      final file = File(formData.primaryImage!.path);
      if (await file.exists()) {
        final bytes = await file.readAsBytes();
        data.files.add(MapEntry(
          'primary_image',
          MultipartFile.fromBytes(
            bytes,
            filename: formData.primaryImage!.path.split('/').last,
          ),
        ));
      }
    }

    // Slider Images
    for (int i = 0; i < formData.sliderImages.length; i++) {
      final file = File(formData.sliderImages[i].path);
      if (await file.exists()) {
        final bytes = await file.readAsBytes();
        data.files.add(MapEntry(
          'sliders[$i]',
          MultipartFile.fromBytes(
            bytes,
            filename: formData.sliderImages[i].path.split('/').last,
          ),
        ));
      }
    }

    return await _apiService.safePost<Map<String, dynamic>>(
      ApiEndpoints.submitProperty,
      data: data,
      fromJson: (response) => response as Map<String, dynamic>,
    );
  }
}
