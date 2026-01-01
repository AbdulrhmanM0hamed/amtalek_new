import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/services/location_refresh_service.dart';
import '../../data/repo/location_repository.dart';
import '../../data/models/country_model.dart';
import '../../data/models/city_model.dart';
import 'location_state.dart';

class LocationCubit extends Cubit<LocationState> {
  final LocationRepository _repository;
  final SharedPreferences _prefs;

  static const String _selectedCountryIdKey = 'selected_country_id';
  static const String _selectedCountryNameKey = 'selected_country_name';
  static const String _selectedCountryNameArKey = 'selected_country_name_ar';
  static const String _selectedCountryNameEnKey = 'selected_country_name_en';
  static const String _selectedCityIdKey = 'selected_city_id';
  static const String _selectedCityNameKey = 'selected_city_name';
  static const String _selectedCityNameArKey = 'selected_city_name_ar';
  static const String _selectedCityNameEnKey = 'selected_city_name_en';

  LocationCubit(this._repository, this._prefs) : super(const LocationInitial());

  Future<void> loadCountries() async {
    emit(const LocationLoading());

    final result = await _repository.getCountries();

    await result.when(
      success: (response) async {
        final savedCountryId = getSavedCountryId();
        final savedCityId = getSavedCityId();

        CountryModel? selectedCountry;
        List<CityModel> cities = [];
        CityModel? selectedCity;

        // Auto-select saved country if exists
        if (savedCountryId != null && response.countries.isNotEmpty) {
          try {
            selectedCountry = response.countries.firstWhere(
              (c) => c.id == savedCountryId,
            );
          } catch (_) {
            selectedCountry = null;
          }

          // Load cities for saved country
          if (selectedCountry != null) {
            final citiesResult = await _repository.getCities(countryId: selectedCountry.id, page: 1);
            citiesResult.when(
              success: (citiesResponse) {
                cities = citiesResponse.cities;
                // Auto-select saved city if exists
                if (savedCityId != null && cities.isNotEmpty) {
                  try {
                    selectedCity = cities.firstWhere(
                      (c) => c.id == savedCityId,
                    );
                  } catch (_) {
                    selectedCity = null;
                  }
                }
                // Set pagination metadata
                emit(CountriesLoaded(
                  countries: response.countries,
                  selectedCountry: selectedCountry,
                  cities: cities,
                  selectedCity: selectedCity,
                  hasNextPage: citiesResponse.meta.currentPage < citiesResponse.meta.lastPage,
                  currentPage: citiesResponse.meta.currentPage,
                ));
              },
              failure: (_) {
                // Emit with empty cities if failed to load
                emit(CountriesLoaded(
                  countries: response.countries,
                  selectedCountry: selectedCountry,
                  cities: [],
                  selectedCity: null,
                  hasNextPage: false,
                  currentPage: 1,
                ));
              },
            );
          } else {
            // No saved country found in list, auto-select country with id=1 as default
            CountryModel? defaultCountry;
            try {
              defaultCountry = response.countries.firstWhere((c) => c.id == 1);
            } catch (_) {
              defaultCountry = response.countries.isNotEmpty ? response.countries.first : null;
            }
            
            if (defaultCountry != null) {
              final citiesResult = await _repository.getCities(countryId: defaultCountry.id, page: 1);
              citiesResult.when(
                success: (citiesResponse) {
                  emit(CountriesLoaded(
                    countries: response.countries,
                    selectedCountry: defaultCountry,
                    cities: citiesResponse.cities,
                    selectedCity: null,
                    hasNextPage: citiesResponse.meta.currentPage < citiesResponse.meta.lastPage,
                    currentPage: citiesResponse.meta.currentPage,
                  ));
                },
                failure: (_) {
                  emit(CountriesLoaded(
                    countries: response.countries,
                    selectedCountry: defaultCountry,
                    cities: [],
                    selectedCity: null,
                    hasNextPage: false,
                    currentPage: 1,
                  ));
                },
              );
            } else {
              emit(CountriesLoaded(
                countries: response.countries,
                selectedCountry: null,
                cities: [],
                selectedCity: null,
                hasNextPage: false,
                currentPage: 1,
              ));
            }
          }
        } else {
          // No saved country, auto-select country with id=1 as default
          CountryModel? defaultCountry;
          try {
            defaultCountry = response.countries.firstWhere((c) => c.id == 1);
          } catch (_) {
            // If no country with id=1, select first country
            defaultCountry = response.countries.isNotEmpty ? response.countries.first : null;
          }
          
          if (defaultCountry != null) {
            // Load cities for default country
            final citiesResult = await _repository.getCities(countryId: defaultCountry.id, page: 1);
            citiesResult.when(
              success: (citiesResponse) {
                emit(CountriesLoaded(
                  countries: response.countries,
                  selectedCountry: defaultCountry,
                  cities: citiesResponse.cities,
                  selectedCity: null,
                  hasNextPage: citiesResponse.meta.currentPage < citiesResponse.meta.lastPage,
                  currentPage: citiesResponse.meta.currentPage,
                ));
              },
              failure: (_) {
                emit(CountriesLoaded(
                  countries: response.countries,
                  selectedCountry: defaultCountry,
                  cities: [],
                  selectedCity: null,
                  hasNextPage: false,
                  currentPage: 1,
                ));
              },
            );
          } else {
            emit(CountriesLoaded(
              countries: response.countries,
              selectedCountry: null,
              cities: [],
              selectedCity: null,
              hasNextPage: false,
              currentPage: 1,
            ));
          }
        }
      },
      failure: (exception) {
        emit(LocationError(exception));
      },
    );
  }

  Future<void> selectCountry(CountryModel country) async {
    final currentState = state;
    if (currentState is! CountriesLoaded) return;

    emit(currentState.copyWith(
      selectedCountry: country,
      isLoadingCities: true,
      cities: [],
      clearSelectedCity: true,
      currentPage: 1,
      hasNextPage: false,
    ));

    final result = await _repository.getCities(countryId: country.id, page: 1);

    result.when(
      success: (response) {
        final updatedState = state;
        if (updatedState is CountriesLoaded) {
          emit(updatedState.copyWith(
            cities: response.cities,
            isLoadingCities: false,
            hasNextPage: response.meta.currentPage < response.meta.lastPage,
            currentPage: response.meta.currentPage,
          ));
        }
      },
      failure: (exception) {
        final updatedState = state;
        if (updatedState is CountriesLoaded) {
          emit(updatedState.copyWith(isLoadingCities: false));
        }
      },
    );
  }

  Future<void> loadMoreCities() async {
    final currentState = state;
    if (currentState is! CountriesLoaded) return;
    if (currentState.selectedCountry == null) return;
    if (currentState.isLoadingMoreCities) return;
    if (!currentState.hasNextPage) return;

    emit(currentState.copyWith(isLoadingMoreCities: true));

    final nextPage = currentState.currentPage + 1;
    final result = await _repository.getCities(
      countryId: currentState.selectedCountry!.id,
      page: nextPage,
    );

    result.when(
      success: (response) {
        final updatedState = state;
        if (updatedState is CountriesLoaded) {
          final allCities = [...updatedState.cities, ...response.cities];
          emit(updatedState.copyWith(
            cities: allCities,
            isLoadingMoreCities: false,
            hasNextPage: response.meta.currentPage < response.meta.lastPage,
            currentPage: response.meta.currentPage,
          ));
        }
      },
      failure: (exception) {
        final updatedState = state;
        if (updatedState is CountriesLoaded) {
          emit(updatedState.copyWith(isLoadingMoreCities: false));
        }
      },
    );
  }

  void selectCity(CityModel city) {
    final currentState = state;
    if (currentState is! CountriesLoaded) return;

    emit(currentState.copyWith(selectedCity: city));
  }

  Future<void> confirmSelection() async {
    final currentState = state;
    if (currentState is! CountriesLoaded) return;

    final country = currentState.selectedCountry;
    final city = currentState.selectedCity;

    if (country == null || city == null) return;

    // Save to SharedPreferences
    await _prefs.setInt(_selectedCountryIdKey, country.id);
    await _prefs.setString(_selectedCountryNameKey, country.title);
    await _prefs.setString(
      _selectedCountryNameArKey,
      country.titleAr.isNotEmpty ? country.titleAr : country.title,
    );
    await _prefs.setString(
      _selectedCountryNameEnKey,
      country.titleEn.isNotEmpty ? country.titleEn : country.title,
    );
    await _prefs.setInt(_selectedCityIdKey, city.id);
    await _prefs.setString(_selectedCityNameKey, city.title);
    await _prefs.setString(
      _selectedCityNameArKey,
      city.titleAr.isNotEmpty ? city.titleAr : city.title,
    );
    await _prefs.setString(
      _selectedCityNameEnKey,
      city.titleEn.isNotEmpty ? city.titleEn : city.title,
    );

    // Notify all registered cubits about location change
    LocationRefreshService.instance.notifyLocationChanged(
      countryId: country.id,
      cityId: city.id,
      countryName: country.title,
      cityName: city.title,
    );

    emit(LocationSelectionConfirmed(country: country, city: city));
  }

  String? getSavedCityName() {
    return _prefs.getString(_selectedCityNameKey);
  }

  String? getSavedCityNameLocalized({required String languageCode}) {
    if (languageCode == 'ar') {
      return _prefs.getString(_selectedCityNameArKey) ??
          _prefs.getString(_selectedCityNameKey);
    }
    return _prefs.getString(_selectedCityNameEnKey) ??
        _prefs.getString(_selectedCityNameKey);
  }

  String? getSavedCountryName() {
    return _prefs.getString(_selectedCountryNameKey);
  }

  String? getSavedCountryNameLocalized({required String languageCode}) {
    if (languageCode == 'ar') {
      return _prefs.getString(_selectedCountryNameArKey) ??
          _prefs.getString(_selectedCountryNameKey);
    }
    return _prefs.getString(_selectedCountryNameEnKey) ??
        _prefs.getString(_selectedCountryNameKey);
  }

  int? getSavedCityId() {
    return _prefs.getInt(_selectedCityIdKey);
  }

  int? getSavedCountryId() {
    return _prefs.getInt(_selectedCountryIdKey);
  }

  void resetSelection() {
    final currentState = state;
    if (currentState is CountriesLoaded) {
      emit(currentState.copyWith(
        clearSelectedCountry: true,
        clearSelectedCity: true,
        cities: [],
      ));
    }
  }
}
