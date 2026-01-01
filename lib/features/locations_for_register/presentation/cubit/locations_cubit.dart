import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repo/locations_repository.dart';
import '../../data/models/country_model.dart';
import '../../data/models/city_model.dart';

part 'locations_state.dart';

class LocationsCubit extends Cubit<LocationsState> {
  final LocationsRepository _repository;
  int? _currentCountryId;

  LocationsCubit(this._repository) : super(LocationsInitial());

  // Get all countries
  Future<void> getCountries() async {
    emit(CountriesLoading());

    final result = await _repository.getCountries();

    result.when(
      success: (response) {
        emit(CountriesLoaded(response.data));
      },
      failure: (error) {
        emit(CountriesError(error.message));
      },
    );
  }

  // Get cities with pagination for a specific country
  Future<void> getCities({required int countryId, int page = 1}) async {
    // If country changed, reset cities
    if (_currentCountryId != countryId) {
      _currentCountryId = countryId;
      page = 1;
    }

    if (page == 1) {
      emit(CitiesLoading());
    } else {
      // Loading more
      if (state is CitiesLoaded) {
        final currentState = state as CitiesLoaded;
        emit(currentState.copyWith(isLoadingMore: true));
      }
    }

    final result = await _repository.getCities(countryId: countryId, page: page);

    result.when(
      success: (response) {
        if (page == 1) {
          // First page
          emit(CitiesLoaded(
            cities: response.data.data,
            meta: response.data.meta,
          ));
        } else {
          // Load more
          if (state is CitiesLoaded) {
            final currentState = state as CitiesLoaded;
            final updatedCities = [...currentState.cities, ...response.data.data];
            emit(CitiesLoaded(
              cities: updatedCities,
              meta: response.data.meta,
              isLoadingMore: false,
            ));
          }
        }
      },
      failure: (error) {
        if (page == 1) {
          emit(CitiesError(error.message));
        } else {
          // Keep current data if loading more fails
          if (state is CitiesLoaded) {
            final currentState = state as CitiesLoaded;
            emit(currentState.copyWith(isLoadingMore: false));
          }
        }
      },
    );
  }

  // Load more cities
  Future<void> loadMoreCities() async {
    if (state is CitiesLoaded && _currentCountryId != null) {
      final currentState = state as CitiesLoaded;
      if (currentState.meta.currentPage < currentState.meta.lastPage) {
        await getCities(countryId: _currentCountryId!, page: currentState.meta.currentPage + 1);
      }
    }
  }

  // Check if can load more
  bool get canLoadMore {
    if (state is CitiesLoaded) {
      final currentState = state as CitiesLoaded;
      return currentState.meta.currentPage < currentState.meta.lastPage;
    }
    return false;
  }
}
