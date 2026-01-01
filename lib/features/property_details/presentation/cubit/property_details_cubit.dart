import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/mixins/language_refresh_mixin.dart';
import '../../data/repo/property_details_repository.dart';
import 'property_details_state.dart';

class PropertyDetailsCubit extends Cubit<PropertyDetailsState> with LanguageRefreshMixin {
  final PropertyDetailsRepository _repository;
  int? _currentPropertyId;

  PropertyDetailsCubit(this._repository) : super(PropertyDetailsInitial()) {
    initLanguageRefresh('property_details_cubit');
  }

  int? get currentPropertyId => _currentPropertyId;

  @override
  void onLanguageRefresh() {
    if (_currentPropertyId != null) {
      loadPropertyDetails(_currentPropertyId!);
    }
  }

  @override
  Future<void> close() {
    disposeLanguageRefresh();
    return super.close();
  }

  Future<void> loadPropertyDetails(int propertyId) async {
    _currentPropertyId = propertyId;
    emit(PropertyDetailsLoading());

    final result = await _repository.getFullPropertyDetails(propertyId);

    result.when(
      success: (property) {
        emit(PropertyDetailsLoaded(property: property));
      },
      failure: (error) {
        emit(PropertyDetailsError(error));
      },
    );
  }

  Future<void> retry() async {
    if (_currentPropertyId != null) {
      await loadPropertyDetails(_currentPropertyId!);
    }
  }

  Future<void> submitPropertyOffer({
    required int propertyId,
    required String name,
    required String phone,
    required String zipCode,
    required String email,
    required String offerType,
    required String offer,
  }) async {
    ////debug//print('[PropertyDetailsCubit] 📤 submitPropertyOffer called');
    emit(PropertyOfferSubmitting());

    final result = await _repository.sendPropertyOffer(
      propertyId: propertyId,
      name: name,
      phone: phone,
      zipCode: zipCode,
      email: email,
      offerType: offerType,
      offer: offer,
    );

    result.when(
      success: (message) {
        ////debug//print('[PropertyDetailsCubit] ✅ Offer success: $message');
        emit(PropertyOfferSuccess(message));
      },
      failure: (error) {
        ////debug//print('[PropertyDetailsCubit] ❌ Offer error: ${error.message}');
        emit(PropertyOfferError(error.message));
      },
    );
  }

  Future<void> submitPropertyMessage({
    required int propertyId,
    required String name,
    required String zipCode,
    required String mobile,
    required String email,
    required String message,
  }) async {
    //debug//print('[PropertyDetailsCubit] 📨 submitPropertyMessage called');
    emit(PropertyMessageSubmitting());

    final result = await _repository.sendPropertyMessage(
      propertyId: propertyId,
      name: name,
      zipCode: zipCode,
      mobile: mobile,
      email: email,
      message: message,
    );

    result.when(
      success: (responseMessage) {
        //debug//print('[PropertyDetailsCubit] ✅ Message success: $responseMessage');
        emit(PropertyMessageSuccess(responseMessage));
      },
      failure: (error) {
        //debug//print('[PropertyDetailsCubit] ❌ Message error: ${error.message}');
        emit(PropertyMessageError(error.message));
      },
    );
  }
}
