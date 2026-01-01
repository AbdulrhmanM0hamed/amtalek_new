part of 'locations_cubit.dart';

abstract class LocationsState {
  const LocationsState();
}

class LocationsInitial extends LocationsState {}

// Countries States
class CountriesLoading extends LocationsState {}

class CountriesLoaded extends LocationsState {
  final List<CountryModel> countries;

  const CountriesLoaded(this.countries);
}

class CountriesError extends LocationsState {
  final String message;

  const CountriesError(this.message);
}

// Cities States
class CitiesLoading extends LocationsState {}

class CitiesLoaded extends LocationsState {
  final List<CityModel> cities;
  final CitiesMetaModel meta;
  final bool isLoadingMore;

  const CitiesLoaded({
    required this.cities,
    required this.meta,
    this.isLoadingMore = false,
  });

  CitiesLoaded copyWith({
    List<CityModel>? cities,
    CitiesMetaModel? meta,
    bool? isLoadingMore,
  }) {
    return CitiesLoaded(
      cities: cities ?? this.cities,
      meta: meta ?? this.meta,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }
}

class CitiesError extends LocationsState {
  final String message;

  const CitiesError(this.message);
}
