import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repo/property_details_repository.dart';
import 'similar_properties_state.dart';

class SimilarPropertiesCubit extends Cubit<SimilarPropertiesState> {
  final PropertyDetailsRepository _repository;

  SimilarPropertiesCubit(this._repository) : super(SimilarPropertiesInitial());

  Future<void> getSimilarProperties(int propertyId) async {
    emit(SimilarPropertiesLoading());
    final result = await _repository.getSimilarProperties(propertyId);
    result.when(
      success: (properties) {
        if (properties.isEmpty) {
          // If empty, we can still emit Loaded with empty list, or a specific Empty state.
          // For now, Loaded with empty list is fine, the UI can handle it.
          emit(SimilarPropertiesLoaded(properties));
        } else {
          emit(SimilarPropertiesLoaded(properties));
        }
      },
      failure: (error) {
        emit(SimilarPropertiesError(error.message));
      },
    );
  }
}
