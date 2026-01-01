import 'package:equatable/equatable.dart';
import '../../../../core/errors/api_exception.dart';
import '../../data/models/country_model.dart';
import '../../data/models/city_model.dart';

abstract class LocationState extends Equatable {
  const LocationState();

  @override
  List<Object?> get props => [];
}

class LocationInitial extends LocationState {
  const LocationInitial();
}

class LocationLoading extends LocationState {
  const LocationLoading();
}

class CountriesLoaded extends LocationState {
  final List<CountryModel> countries;
  final CountryModel? selectedCountry;
  final List<CityModel> cities;
  final CityModel? selectedCity;
  final bool isLoadingCities;
  final bool isLoadingMoreCities;
  final bool hasNextPage;
  final int currentPage;

  const CountriesLoaded({
    required this.countries,
    this.selectedCountry,
    this.cities = const [],
    this.selectedCity,
    this.isLoadingCities = false,
    this.isLoadingMoreCities = false,
    this.hasNextPage = false,
    this.currentPage = 1,
  });

  @override
  List<Object?> get props => [
        countries,
        selectedCountry,
        cities,
        selectedCity,
        isLoadingCities,
        isLoadingMoreCities,
        hasNextPage,
        currentPage,
      ];

  CountriesLoaded copyWith({
    List<CountryModel>? countries,
    CountryModel? selectedCountry,
    List<CityModel>? cities,
    CityModel? selectedCity,
    bool? isLoadingCities,
    bool? isLoadingMoreCities,
    bool? hasNextPage,
    int? currentPage,
    bool clearSelectedCountry = false,
    bool clearSelectedCity = false,
  }) {
    return CountriesLoaded(
      countries: countries ?? this.countries,
      selectedCountry:
          clearSelectedCountry ? null : (selectedCountry ?? this.selectedCountry),
      cities: cities ?? this.cities,
      selectedCity:
          clearSelectedCity ? null : (selectedCity ?? this.selectedCity),
      isLoadingCities: isLoadingCities ?? this.isLoadingCities,
      isLoadingMoreCities: isLoadingMoreCities ?? this.isLoadingMoreCities,
      hasNextPage: hasNextPage ?? this.hasNextPage,
      currentPage: currentPage ?? this.currentPage,
    );
  }
}

class CitiesLoading extends LocationState {
  final List<CountryModel> countries;
  final CountryModel selectedCountry;

  const CitiesLoading({
    required this.countries,
    required this.selectedCountry,
  });

  @override
  List<Object?> get props => [countries, selectedCountry];
}

class LocationError extends LocationState {
  final ApiException exception;

  const LocationError(this.exception);

  @override
  List<Object?> get props => [exception];
}

class LocationSelectionConfirmed extends LocationState {
  final CountryModel country;
  final CityModel city;

  const LocationSelectionConfirmed({
    required this.country,
    required this.city,
  });

  @override
  List<Object?> get props => [country, city];
}
