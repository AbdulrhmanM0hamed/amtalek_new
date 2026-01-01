import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../location/data/repo/location_repository.dart';
import '../../../location/data/models/country_model.dart';
import '../../../location/data/models/city_model.dart';
import '../../../location/data/models/region_model.dart';
import '../../../location/data/models/sub_region_model.dart';
import '../../data/models/property_settings_models.dart';
import '../../data/models/submit_property_form_data.dart';
import '../../data/repo/submit_property_repository.dart';
import 'submit_property_state.dart';

class SubmitPropertyCubit extends Cubit<SubmitPropertyState> {
  final SubmitPropertyRepository _repository;
  final LocationRepository _locationRepository;
  
  // Cached data
  List<PropertyPurpose> _cachedPurposes = [];
  List<PropertyAmenity> _cachedAmenities = [];
  List<FinishingType> _cachedFinishingTypes = [];
  List<ReceptionFloorType> _cachedReceptionTypes = [];
  List<PropertyCurrency> _cachedCurrencies = [];
  List<CountryModel> _cachedCountries = [];
  
  final Map<int, List<PropertyCategory>> _categoriesCache = {};
  final Map<int, List<PropertyType>> _typesCache = {};
  final Map<int, List<PropertyInput>> _inputsCache = {};
  final Map<int, List<CityModel>> _citiesCache = {};
  final Map<int, List<RegionModel>> _regionsCache = {};
  final Map<int, List<SubRegionModel>> _subRegionsCache = {};

  SubmitPropertyCubit(this._repository, this._locationRepository) 
      : super(SubmitPropertyInitial());

  Future<void> initialize() async {
    await loadStep(SubmitPropertyStep.details);
  }

  Future<void> loadStep(SubmitPropertyStep step) async {
    final formData = state.formData;
    final stepIndex = step.index;

    emit(SubmitPropertyLoading(
      formData: formData,
      currentStep: step,
      stepIndex: stepIndex,
    ));

    switch (step) {
      case SubmitPropertyStep.details:
        _emitDetailsStep(formData, stepIndex);
      case SubmitPropertyStep.location:
        await _loadLocationStep(formData, stepIndex);
      case SubmitPropertyStep.purpose:
        await _loadPurposes(formData, stepIndex);
      case SubmitPropertyStep.category:
        await _loadCategories(formData, stepIndex);
      case SubmitPropertyStep.propertyType:
        await _loadPropertyTypes(formData, stepIndex);
      case SubmitPropertyStep.inputs:
        await _loadInputs(formData, stepIndex);
      case SubmitPropertyStep.finishing:
        await _loadFinishing(formData, stepIndex);
      case SubmitPropertyStep.amenities:
        await _loadAmenities(formData, stepIndex);
      case SubmitPropertyStep.images:
        _emitImagesStep(formData, stepIndex);
      case SubmitPropertyStep.pricing:
        await _loadPricing(formData, stepIndex);
      case SubmitPropertyStep.review:
        _emitReviewStep(formData, stepIndex);
    }
  }


  // ============ Step Loading Methods ============

  Future<void> _loadPurposes(SubmitPropertyFormData formData, int stepIndex) async {
    if (_cachedPurposes.isNotEmpty) {
      emit(SubmitPropertyStepLoaded(
        formData: formData,
        currentStep: SubmitPropertyStep.purpose,
        stepIndex: stepIndex,
        purposes: _cachedPurposes,
      ));
      return;
    }
    final result = await _repository.getPurposes();
    result.when(
      success: (purposes) {
        _cachedPurposes = purposes;
        emit(SubmitPropertyStepLoaded(
          formData: formData,
          currentStep: SubmitPropertyStep.purpose,
          stepIndex: stepIndex,
          purposes: purposes,
        ));
      },
      failure: (e) => emit(SubmitPropertyError(
        formData: formData,
        currentStep: SubmitPropertyStep.purpose,
        stepIndex: stepIndex,
        exception: e,
      )),
    );
  }

  Future<void> _loadCategories(SubmitPropertyFormData formData, int stepIndex) async {
    final purposeId = formData.purpose?.id;
    if (purposeId == null) return;
    
    if (_categoriesCache.containsKey(purposeId)) {
      emit(SubmitPropertyStepLoaded(
        formData: formData,
        currentStep: SubmitPropertyStep.category,
        stepIndex: stepIndex,
        categories: _categoriesCache[purposeId]!,
      ));
      return;
    }
    
    final result = await _repository.getCategories(purposeId);
    result.when(
      success: (categories) {
        _categoriesCache[purposeId] = categories;
        emit(SubmitPropertyStepLoaded(
          formData: formData,
          currentStep: SubmitPropertyStep.category,
          stepIndex: stepIndex,
          categories: categories,
        ));
      },
      failure: (e) => emit(SubmitPropertyError(
        formData: formData,
        currentStep: SubmitPropertyStep.category,
        stepIndex: stepIndex,
        exception: e,
      )),
    );
  }

  Future<void> _loadPropertyTypes(SubmitPropertyFormData formData, int stepIndex) async {
    final categoryId = formData.category?.id;
    if (categoryId == null) return;
    
    if (_typesCache.containsKey(categoryId)) {
      emit(SubmitPropertyStepLoaded(
        formData: formData,
        currentStep: SubmitPropertyStep.propertyType,
        stepIndex: stepIndex,
        propertyTypes: _typesCache[categoryId]!,
      ));
      return;
    }
    
    final result = await _repository.getPropertyTypes(categoryId);
    result.when(
      success: (types) {
        _typesCache[categoryId] = types;
        emit(SubmitPropertyStepLoaded(
          formData: formData,
          currentStep: SubmitPropertyStep.propertyType,
          stepIndex: stepIndex,
          propertyTypes: types,
        ));
      },
      failure: (e) => emit(SubmitPropertyError(
        formData: formData,
        currentStep: SubmitPropertyStep.propertyType,
        stepIndex: stepIndex,
        exception: e,
      )),
    );
  }

  Future<void> _loadLocationStep(SubmitPropertyFormData formData, int stepIndex) async {
    // Load countries if not cached
    if (_cachedCountries.isEmpty) {
      final result = await _locationRepository.getCountries();
      result.when(
        success: (response) {
          _cachedCountries = response.countries;
        },
        failure: (e) {
          emit(SubmitPropertyError(
            formData: formData,
            currentStep: SubmitPropertyStep.location,
            stepIndex: stepIndex,
            exception: e,
          ));
          return;
        },
      );
    }
    
    // Auto-select Egypt (id: 1) if no country selected
    var updatedFormData = formData;
    List<CityModel> cities = [];
    
    if (formData.countryId == null && _cachedCountries.isNotEmpty) {
      // Find Egypt (usually id: 1 or search by name)
      final egypt = _cachedCountries.firstWhere(
        (c) => c.id == 1 || c.titleEn.toLowerCase().contains('egypt'),
        orElse: () => _cachedCountries.first,
      );
      
      updatedFormData = formData.copyWith(
        countryId: egypt.id,
        countryName: egypt.title,
      );
      
      // Load cities for Egypt
      if (_citiesCache.containsKey(egypt.id)) {
        cities = _citiesCache[egypt.id]!;
      } else {
        final citiesResult = await _locationRepository.getCities(countryId: egypt.id);
        citiesResult.when(
          success: (response) {
            _citiesCache[egypt.id] = response.cities;
            cities = response.cities;
          },
          failure: (_) {},
        );
      }
    } else if (formData.countryId != null) {
      // Load cities for selected country
      if (_citiesCache.containsKey(formData.countryId!)) {
        cities = _citiesCache[formData.countryId!]!;
      }
    }
    
    // Load regions if city is selected
    List<RegionModel> regions = [];
    if (updatedFormData.cityId != null && _regionsCache.containsKey(updatedFormData.cityId!)) {
      regions = _regionsCache[updatedFormData.cityId!]!;
    }
    
    // Load sub-regions if region is selected
    List<SubRegionModel> subRegions = [];
    if (updatedFormData.regionId != null && _subRegionsCache.containsKey(updatedFormData.regionId!)) {
      subRegions = _subRegionsCache[updatedFormData.regionId!]!;
    }
    
    emit(SubmitPropertyStepLoaded(
      formData: updatedFormData,
      currentStep: SubmitPropertyStep.location,
      stepIndex: stepIndex,
      countries: _cachedCountries,
      cities: cities,
      regions: regions,
      subRegions: subRegions,
    ));
  }

  void _emitDetailsStep(SubmitPropertyFormData formData, int stepIndex) {
    emit(SubmitPropertyStepLoaded(
      formData: formData,
      currentStep: SubmitPropertyStep.details,
      stepIndex: stepIndex,
    ));
  }

  Future<void> _loadInputs(SubmitPropertyFormData formData, int stepIndex) async {
    final typeId = formData.propertyType?.id;
    if (typeId == null) return;
    
    if (_inputsCache.containsKey(typeId)) {
      emit(SubmitPropertyStepLoaded(
        formData: formData,
        currentStep: SubmitPropertyStep.inputs,
        stepIndex: stepIndex,
        inputs: _inputsCache[typeId]!,
      ));
      return;
    }
    
    final result = await _repository.getPropertyInputs(typeId);
    result.when(
      success: (inputs) {
        _inputsCache[typeId] = inputs;
        emit(SubmitPropertyStepLoaded(
          formData: formData,
          currentStep: SubmitPropertyStep.inputs,
          stepIndex: stepIndex,
          inputs: inputs,
        ));
      },
      failure: (e) => emit(SubmitPropertyError(
        formData: formData,
        currentStep: SubmitPropertyStep.inputs,
        stepIndex: stepIndex,
        exception: e,
      )),
    );
  }

  Future<void> _loadFinishing(SubmitPropertyFormData formData, int stepIndex) async {
    if (_cachedFinishingTypes.isNotEmpty && _cachedReceptionTypes.isNotEmpty) {
      emit(SubmitPropertyStepLoaded(
        formData: formData,
        currentStep: SubmitPropertyStep.finishing,
        stepIndex: stepIndex,
        finishingTypes: _cachedFinishingTypes,
        receptionTypes: _cachedReceptionTypes,
      ));
      return;
    }
    
    final finishingResult = await _repository.getFinishingTypes();
    final receptionResult = await _repository.getReceptionTypes();
    
    finishingResult.when(
      success: (finishingTypes) {
        _cachedFinishingTypes = finishingTypes;
        receptionResult.when(
          success: (receptionTypes) {
            _cachedReceptionTypes = receptionTypes;
            emit(SubmitPropertyStepLoaded(
              formData: formData,
              currentStep: SubmitPropertyStep.finishing,
              stepIndex: stepIndex,
              finishingTypes: finishingTypes,
              receptionTypes: receptionTypes,
            ));
          },
          failure: (e) => emit(SubmitPropertyError(
            formData: formData,
            currentStep: SubmitPropertyStep.finishing,
            stepIndex: stepIndex,
            exception: e,
          )),
        );
      },
      failure: (e) => emit(SubmitPropertyError(
        formData: formData,
        currentStep: SubmitPropertyStep.finishing,
        stepIndex: stepIndex,
        exception: e,
      )),
    );
  }

  Future<void> _loadAmenities(SubmitPropertyFormData formData, int stepIndex) async {
    if (_cachedAmenities.isNotEmpty) {
      emit(SubmitPropertyStepLoaded(
        formData: formData,
        currentStep: SubmitPropertyStep.amenities,
        stepIndex: stepIndex,
        amenities: _cachedAmenities,
      ));
      return;
    }
    
    final result = await _repository.getAmenities();
    result.when(
      success: (amenities) {
        _cachedAmenities = amenities;
        emit(SubmitPropertyStepLoaded(
          formData: formData,
          currentStep: SubmitPropertyStep.amenities,
          stepIndex: stepIndex,
          amenities: amenities,
        ));
      },
      failure: (e) => emit(SubmitPropertyError(
        formData: formData,
        currentStep: SubmitPropertyStep.amenities,
        stepIndex: stepIndex,
        exception: e,
      )),
    );
  }

  void _emitImagesStep(SubmitPropertyFormData formData, int stepIndex) {
    emit(SubmitPropertyStepLoaded(
      formData: formData,
      currentStep: SubmitPropertyStep.images,
      stepIndex: stepIndex,
    ));
  }

  Future<void> _loadPricing(SubmitPropertyFormData formData, int stepIndex) async {
    if (_cachedCurrencies.isNotEmpty) {
      emit(SubmitPropertyStepLoaded(
        formData: formData,
        currentStep: SubmitPropertyStep.pricing,
        stepIndex: stepIndex,
        currencies: _cachedCurrencies,
      ));
      return;
    }
    
    final result = await _repository.getCurrencies();
    result.when(
      success: (currencies) {
        _cachedCurrencies = currencies;
        emit(SubmitPropertyStepLoaded(
          formData: formData,
          currentStep: SubmitPropertyStep.pricing,
          stepIndex: stepIndex,
          currencies: currencies,
        ));
      },
      failure: (e) => emit(SubmitPropertyError(
        formData: formData,
        currentStep: SubmitPropertyStep.pricing,
        stepIndex: stepIndex,
        exception: e,
      )),
    );
  }

  void _emitReviewStep(SubmitPropertyFormData formData, int stepIndex) {
    emit(SubmitPropertyStepLoaded(
      formData: formData,
      currentStep: SubmitPropertyStep.review,
      stepIndex: stepIndex,
    ));
  }



  // ============ Location Methods ============

  Future<void> loadCities(int countryId) async {
    final currentState = state;
    if (currentState is! SubmitPropertyStepLoaded) return;
    
    if (_citiesCache.containsKey(countryId)) {
      emit(currentState.copyWith(
        cities: _citiesCache[countryId]!,
        regions: [],
        subRegions: [],
      ));
      return;
    }
    
    emit(currentState.copyWith(isLoadingCities: true));
    
    final result = await _locationRepository.getCities(countryId: countryId);
    result.when(
      success: (response) {
        _citiesCache[countryId] = response.cities;
        final updatedState = state;
        if (updatedState is SubmitPropertyStepLoaded) {
          emit(updatedState.copyWith(
            cities: response.cities,
            regions: [],
            subRegions: [],
            isLoadingCities: false,
          ));
        }
      },
      failure: (e) {
        final updatedState = state;
        if (updatedState is SubmitPropertyStepLoaded) {
          emit(updatedState.copyWith(isLoadingCities: false));
        }
      },
    );
  }

  Future<void> loadRegions(int cityId) async {
    final currentState = state;
    if (currentState is! SubmitPropertyStepLoaded) return;
    
    if (_regionsCache.containsKey(cityId)) {
      emit(currentState.copyWith(
        regions: _regionsCache[cityId]!,
        subRegions: [],
      ));
      return;
    }
    
    emit(currentState.copyWith(isLoadingRegions: true));
    
    final result = await _locationRepository.getRegions(cityId: cityId);
    result.when(
      success: (regions) {
        _regionsCache[cityId] = regions;
        final updatedState = state;
        if (updatedState is SubmitPropertyStepLoaded) {
          emit(updatedState.copyWith(
            regions: regions,
            subRegions: [],
            isLoadingRegions: false,
          ));
        }
      },
      failure: (e) {
        final updatedState = state;
        if (updatedState is SubmitPropertyStepLoaded) {
          emit(updatedState.copyWith(isLoadingRegions: false));
        }
      },
    );
  }

  Future<void> loadSubRegions(int regionId) async {
    final currentState = state;
    if (currentState is! SubmitPropertyStepLoaded) return;
    
    if (_subRegionsCache.containsKey(regionId)) {
      emit(currentState.copyWith(subRegions: _subRegionsCache[regionId]!));
      return;
    }
    
    emit(currentState.copyWith(isLoadingSubRegions: true));
    
    final result = await _locationRepository.getSubRegions(regionId: regionId);
    result.when(
      success: (subRegions) {
        _subRegionsCache[regionId] = subRegions;
        final updatedState = state;
        if (updatedState is SubmitPropertyStepLoaded) {
          emit(updatedState.copyWith(
            subRegions: subRegions,
            isLoadingSubRegions: false,
          ));
        }
      },
      failure: (e) {
        final updatedState = state;
        if (updatedState is SubmitPropertyStepLoaded) {
          emit(updatedState.copyWith(isLoadingSubRegions: false));
        }
      },
    );
  }


  // ============ Form Update Methods ============

  void selectPurpose(PropertyPurpose purpose) {
    final newFormData = state.formData.copyWith(
      purpose: purpose,
      clearCategory: true,
      clearPropertyType: true,
    );
    emit(SubmitPropertyStepLoaded(
      formData: newFormData,
      currentStep: state.currentStep,
      stepIndex: state.stepIndex,
      purposes: _cachedPurposes,
    ));
  }

  void selectCategory(PropertyCategory category) {
    final newFormData = state.formData.copyWith(
      category: category,
      clearPropertyType: true,
    );
    final purposeId = state.formData.purpose?.id;
    emit(SubmitPropertyStepLoaded(
      formData: newFormData,
      currentStep: state.currentStep,
      stepIndex: state.stepIndex,
      categories: purposeId != null ? _categoriesCache[purposeId] ?? [] : [],
    ));
  }

  void selectPropertyType(PropertyType propertyType) {
    final newFormData = state.formData.copyWith(propertyType: propertyType);
    final categoryId = state.formData.category?.id;
    emit(SubmitPropertyStepLoaded(
      formData: newFormData,
      currentStep: state.currentStep,
      stepIndex: state.stepIndex,
      propertyTypes: categoryId != null ? _typesCache[categoryId] ?? [] : [],
    ));
  }

  void selectCountry(CountryModel country) {
    final newFormData = state.formData.copyWith(
      countryId: country.id,
      countryName: country.title,
    );
    // Clear city, region, subregion when country changes
    newFormData.cityId = null;
    newFormData.cityName = null;
    newFormData.regionId = null;
    newFormData.regionName = null;
    newFormData.subRegionId = null;
    newFormData.subRegionName = null;
    
    final currentState = state;
    if (currentState is SubmitPropertyStepLoaded) {
      emit(currentState.copyWith(
        formData: newFormData,
        cities: [],
        regions: [],
        subRegions: [],
      ));
    }
    loadCities(country.id);
  }

  void selectCity(CityModel city) {
    final newFormData = state.formData.copyWith(
      cityId: city.id,
      cityName: city.title,
    );
    // Clear region, subregion when city changes
    newFormData.regionId = null;
    newFormData.regionName = null;
    newFormData.subRegionId = null;
    newFormData.subRegionName = null;
    
    final currentState = state;
    if (currentState is SubmitPropertyStepLoaded) {
      emit(currentState.copyWith(
        formData: newFormData,
        regions: [],
        subRegions: [],
      ));
    }
    loadRegions(city.id);
  }

  void selectRegion(RegionModel region) {
    final newFormData = state.formData.copyWith(
      regionId: region.id,
      regionName: region.title,
    );
    // Clear subregion when region changes
    newFormData.subRegionId = null;
    newFormData.subRegionName = null;
    
    final currentState = state;
    if (currentState is SubmitPropertyStepLoaded) {
      emit(currentState.copyWith(
        formData: newFormData,
        subRegions: [],
      ));
    }
    loadSubRegions(region.id);
  }

  void selectSubRegion(SubRegionModel subRegion) {
    final newFormData = state.formData.copyWith(
      subRegionId: subRegion.id,
      subRegionName: subRegion.title,
    );
    
    final currentState = state;
    if (currentState is SubmitPropertyStepLoaded) {
      emit(currentState.copyWith(formData: newFormData));
    }
  }

  void updateDetails({
    String? titleEn,
    String? titleAr,
    String? addressEn,
    String? addressAr,
    String? descriptionEn,
    String? descriptionAr,
    String? videoUrl,
    String? locationIframe,
  }) {
    final newFormData = state.formData.copyWith(
      titleEn: titleEn,
      titleAr: titleAr,
      addressEn: addressEn,
      addressAr: addressAr,
      descriptionEn: descriptionEn,
      descriptionAr: descriptionAr,
      videoUrl: videoUrl,
      locationIframe: locationIframe,
    );
    
    final currentState = state;
    if (currentState is SubmitPropertyStepLoaded) {
      emit(currentState.copyWith(formData: newFormData));
    }
  }

  void updateInputValue(int inputId, dynamic value) {
    final newInputValues = Map<int, dynamic>.from(state.formData.inputValues);
    newInputValues[inputId] = value;
    final newFormData = state.formData.copyWith(inputValues: newInputValues);
    
    final currentState = state;
    if (currentState is SubmitPropertyStepLoaded) {
      emit(currentState.copyWith(formData: newFormData));
    }
  }

  void selectFinishing(FinishingType finishing) {
    final newFormData = state.formData.copyWith(finishing: finishing);
    final currentState = state;
    if (currentState is SubmitPropertyStepLoaded) {
      emit(currentState.copyWith(formData: newFormData));
    }
  }

  void selectReceptionFloorType(ReceptionFloorType receptionType) {
    final newFormData = state.formData.copyWith(receptionFloorType: receptionType);
    final currentState = state;
    if (currentState is SubmitPropertyStepLoaded) {
      emit(currentState.copyWith(formData: newFormData));
    }
  }

  void toggleAmenity(int amenityId) {
    final currentIds = List<int>.from(state.formData.selectedAmenityIds);
    if (currentIds.contains(amenityId)) {
      currentIds.remove(amenityId);
    } else {
      currentIds.add(amenityId);
    }
    final newFormData = state.formData.copyWith(selectedAmenityIds: currentIds);
    
    final currentState = state;
    if (currentState is SubmitPropertyStepLoaded) {
      emit(currentState.copyWith(formData: newFormData));
    }
  }

  void setPrimaryImage(File image) {
    final newFormData = state.formData.copyWith(primaryImage: image);
    final currentState = state;
    if (currentState is SubmitPropertyStepLoaded) {
      emit(currentState.copyWith(formData: newFormData));
    }
  }

  void addSliderImage(File image) {
    final newSliderImages = List<File>.from(state.formData.sliderImages)..add(image);
    final newFormData = state.formData.copyWith(sliderImages: newSliderImages);
    
    final currentState = state;
    if (currentState is SubmitPropertyStepLoaded) {
      emit(currentState.copyWith(formData: newFormData));
    }
  }

  void removeSliderImage(int index) {
    final newSliderImages = List<File>.from(state.formData.sliderImages)..removeAt(index);
    final newFormData = state.formData.copyWith(sliderImages: newSliderImages);
    
    final currentState = state;
    if (currentState is SubmitPropertyStepLoaded) {
      emit(currentState.copyWith(formData: newFormData));
    }
  }

  void updatePricing({
    String? forWhat,
    double? salePrice,
    double? rentPrice,
    String? rentDuration,
    PropertyCurrency? currency,
    String? priority,
  }) {
    final newFormData = state.formData.copyWith(
      forWhat: forWhat,
      salePrice: salePrice,
      rentPrice: rentPrice,
      rentDuration: rentDuration,
      currency: currency,
      priority: priority,
    );
    
    final currentState = state;
    if (currentState is SubmitPropertyStepLoaded) {
      emit(currentState.copyWith(formData: newFormData));
    }
  }


  // ============ Navigation Methods ============

  Future<void> nextStep() async {
    final currentStep = state.currentStep;
    final nextIndex = currentStep.index + 1;
    
    if (nextIndex < SubmitPropertyStep.values.length) {
      final nextStep = SubmitPropertyStep.values[nextIndex];
      await loadStep(nextStep);
    }
  }

  Future<void> previousStep() async {
    final currentStep = state.currentStep;
    final prevIndex = currentStep.index - 1;
    
    if (prevIndex >= 0) {
      final prevStep = SubmitPropertyStep.values[prevIndex];
      await loadStep(prevStep);
    }
  }

  Future<void> goToStep(SubmitPropertyStep step) async {
    await loadStep(step);
  }

  // ============ Submission Methods ============

  Future<void> submitProperty() async {
    final formData = state.formData;
    
    if (!formData.isReadyForSubmission) {
      return;
    }
    
    emit(SubmitPropertySubmitting(
      formData: formData,
      currentStep: SubmitPropertyStep.review,
      stepIndex: SubmitPropertyStep.review.index,
    ));
    
    final result = await _repository.submitProperty(formData);
    result.when(
      success: (response) {
        final message = response['message'] as String? ?? 'Property submitted successfully';
        // Handle both cases: data can be [] (empty list) or {id: ...} (map)
        int? propertyId;
        final data = response['data'];
        if (data is Map<String, dynamic>) {
          propertyId = data['id'] as int?;
        }
        emit(SubmitPropertySuccess(
          formData: formData,
          currentStep: SubmitPropertyStep.review,
          stepIndex: SubmitPropertyStep.review.index,
          message: message,
          propertyId: propertyId,
        ));
      },
      failure: (e) => emit(SubmitPropertyError(
        formData: formData,
        currentStep: SubmitPropertyStep.review,
        stepIndex: SubmitPropertyStep.review.index,
        exception: e,
      )),
    );
  }

  void resetForm() {
    _cachedPurposes = [];
    _cachedAmenities = [];
    _cachedFinishingTypes = [];
    _cachedReceptionTypes = [];
    _cachedCurrencies = [];
    _cachedCountries = [];
    _categoriesCache.clear();
    _typesCache.clear();
    _inputsCache.clear();
    _citiesCache.clear();
    _regionsCache.clear();
    _subRegionsCache.clear();
    emit(SubmitPropertyInitial());
  }

  Future<void> retry() async {
    await loadStep(state.currentStep);
  }
}
