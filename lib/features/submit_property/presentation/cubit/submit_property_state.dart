import '../../../../core/errors/api_exception.dart';
import '../../../location/data/models/country_model.dart';
import '../../../location/data/models/city_model.dart';
import '../../../location/data/models/region_model.dart';
import '../../../location/data/models/sub_region_model.dart';
import '../../data/models/property_settings_models.dart';
import '../../data/models/submit_property_form_data.dart';

enum SubmitPropertyStep {
  details,      // Step 1 - Property Details
  location,     // Step 2 - Location
  purpose,      // Step 3 - Purpose
  category,     // Step 4 - Category
  propertyType, // Step 5 - Property Type
  inputs,       // Step 6 - Specifications
  finishing,    // Step 7 - Finishing
  amenities,    // Step 8 - Amenities
  images,       // Step 9 - Images
  pricing,      // Step 10 - Pricing
  review,       // Step 11 - Review
}

abstract class SubmitPropertyState {
  final SubmitPropertyFormData formData;
  final SubmitPropertyStep currentStep;
  final int stepIndex;

  const SubmitPropertyState({
    required this.formData,
    required this.currentStep,
    required this.stepIndex,
  });

  int get totalSteps => 11;
  double get progress => (stepIndex + 1) / totalSteps;
}

class SubmitPropertyInitial extends SubmitPropertyState {
  SubmitPropertyInitial()
      : super(
          formData: SubmitPropertyFormData(),
          currentStep: SubmitPropertyStep.details,
          stepIndex: 0,
        );
}

class SubmitPropertyLoading extends SubmitPropertyState {
  final String? loadingMessage;

  SubmitPropertyLoading({
    required super.formData,
    required super.currentStep,
    required super.stepIndex,
    this.loadingMessage,
  });
}

class SubmitPropertyStepLoaded extends SubmitPropertyState {
  // Step 1: Purposes
  final List<PropertyPurpose> purposes;
  
  // Step 2: Categories
  final List<PropertyCategory> categories;
  
  // Step 3: Property Types
  final List<PropertyType> propertyTypes;
  
  // Step 4: Location data
  final List<CountryModel> countries;
  final List<CityModel> cities;
  final List<RegionModel> regions;
  final List<SubRegionModel> subRegions;
  final bool isLoadingCities;
  final bool isLoadingRegions;
  final bool isLoadingSubRegions;
  
  // Step 6: Dynamic Inputs
  final List<PropertyInput> inputs;
  
  // Step 7: Finishing
  final List<FinishingType> finishingTypes;
  final List<ReceptionFloorType> receptionTypes;
  
  // Step 8: Amenities
  final List<PropertyAmenity> amenities;
  
  // Step 10: Currencies
  final List<PropertyCurrency> currencies;

  const SubmitPropertyStepLoaded({
    required super.formData,
    required super.currentStep,
    required super.stepIndex,
    this.purposes = const [],
    this.categories = const [],
    this.propertyTypes = const [],
    this.countries = const [],
    this.cities = const [],
    this.regions = const [],
    this.subRegions = const [],
    this.isLoadingCities = false,
    this.isLoadingRegions = false,
    this.isLoadingSubRegions = false,
    this.inputs = const [],
    this.finishingTypes = const [],
    this.receptionTypes = const [],
    this.amenities = const [],
    this.currencies = const [],
  });

  SubmitPropertyStepLoaded copyWith({
    SubmitPropertyFormData? formData,
    SubmitPropertyStep? currentStep,
    int? stepIndex,
    List<PropertyPurpose>? purposes,
    List<PropertyCategory>? categories,
    List<PropertyType>? propertyTypes,
    List<CountryModel>? countries,
    List<CityModel>? cities,
    List<RegionModel>? regions,
    List<SubRegionModel>? subRegions,
    bool? isLoadingCities,
    bool? isLoadingRegions,
    bool? isLoadingSubRegions,
    List<PropertyInput>? inputs,
    List<FinishingType>? finishingTypes,
    List<ReceptionFloorType>? receptionTypes,
    List<PropertyAmenity>? amenities,
    List<PropertyCurrency>? currencies,
  }) {
    return SubmitPropertyStepLoaded(
      formData: formData ?? this.formData,
      currentStep: currentStep ?? this.currentStep,
      stepIndex: stepIndex ?? this.stepIndex,
      purposes: purposes ?? this.purposes,
      categories: categories ?? this.categories,
      propertyTypes: propertyTypes ?? this.propertyTypes,
      countries: countries ?? this.countries,
      cities: cities ?? this.cities,
      regions: regions ?? this.regions,
      subRegions: subRegions ?? this.subRegions,
      isLoadingCities: isLoadingCities ?? this.isLoadingCities,
      isLoadingRegions: isLoadingRegions ?? this.isLoadingRegions,
      isLoadingSubRegions: isLoadingSubRegions ?? this.isLoadingSubRegions,
      inputs: inputs ?? this.inputs,
      finishingTypes: finishingTypes ?? this.finishingTypes,
      receptionTypes: receptionTypes ?? this.receptionTypes,
      amenities: amenities ?? this.amenities,
      currencies: currencies ?? this.currencies,
    );
  }
}

class SubmitPropertySubmitting extends SubmitPropertyState {
  const SubmitPropertySubmitting({
    required super.formData,
    required super.currentStep,
    required super.stepIndex,
  });
}

class SubmitPropertySuccess extends SubmitPropertyState {
  final String message;
  final int? propertyId;

  const SubmitPropertySuccess({
    required super.formData,
    required super.currentStep,
    required super.stepIndex,
    required this.message,
    this.propertyId,
  });
}

class SubmitPropertyError extends SubmitPropertyState {
  final ApiException exception;

  const SubmitPropertyError({
    required super.formData,
    required super.currentStep,
    required super.stepIndex,
    required this.exception,
  });
}
