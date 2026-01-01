import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/network/app_state_service.dart';
import '../../../../core/services/service_locator.dart';
import '../../data/repo/profile_repository.dart';
import 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final ProfileRepository _repository;

  ProfileCubit(this._repository) : super(const ProfileInitial());

  Future<void> loadProfile() async {
    emit(const ProfileLoading());

    try {
      // Load profile first
      final profileResult = await _repository.getMyProfile();

      if (profileResult.isSuccess && profileResult.data != null) {
        final profile = profileResult.data!;

        // Save user type to AppStateService
        final appStateService = getIt<AppStateService>();
        await appStateService.saveUserType(profile.type);

        // Load stats in parallel
        final statsResults = await Future.wait([
          _repository.getMyFavouriteProperties(),
          _repository.getMyFavouriteProjects(),
          _repository.getMyFavouriteVendors(),
          _repository.getMyCurrentPackage(),
        ]);

        // Extract counts from results
        int myFavouriteProperties = 0;
        int myFavouriteProjects = 0;
        int myFavouriteVendors = 0;
        String currentPackage = 'Free';

        final favPropertiesResult = statsResults[0];
        final favProjectsResult = statsResults[1];
        final favVendorsResult = statsResults[2];
        final packageResult = statsResults[3];

        if (favPropertiesResult.isSuccess && favPropertiesResult.data != null) {
          myFavouriteProperties = (favPropertiesResult.data as dynamic).count as int;
        }
        if (favProjectsResult.isSuccess && favProjectsResult.data != null) {
          myFavouriteProjects = (favProjectsResult.data as dynamic).count as int;
        }
        if (favVendorsResult.isSuccess && favVendorsResult.data != null) {
          myFavouriteVendors = (favVendorsResult.data as dynamic).count as int;
        }
        if (packageResult.isSuccess && packageResult.data != null) {
          currentPackage = (packageResult.data as dynamic).name as String;
        }

        emit(
          ProfileSuccess(
            profile: profile,
            myOffers: 0,
            myReceivedOffers: 0,
            myProperties: 0,
            myFavouriteProperties: myFavouriteProperties,
            myFavouriteProjects: myFavouriteProjects,
            myFavouriteVendors: myFavouriteVendors,
            currentPackage: currentPackage,
          ),
        );
      } else if (profileResult.error != null) {
        //print(
        //   '[ProfileCubit] Profile loading failed: ${profileResult.error!.message}',
        // );
        emit(ProfileError(profileResult.error!.message));
      } else {
        //print('[ProfileCubit] Unknown error');
        emit(const ProfileError('Unknown error occurred'));
      }
    } catch (e) {
      //print('[ProfileCubit] Exception: $e');
      //print('[ProfileCubit] StackTrace: $stackTrace');
      emit(ProfileError(e.toString()));
    }
  }

  Future<void> updateProfile(
    Map<String, dynamic> data, {
    File? profileImage,
  }) async {
    emit(const ProfileLoading());

    try {
      //print('[ProfileCubit] Updating profile with data: $data');
      if (profileImage != null) {
        //print('[ProfileCubit] Profile image provided: ${profileImage.path}');
      }

      final result = await _repository.updateProfile(
        data,
        profileImage: profileImage,
      );
      //print('[ProfileCubit] Update result: $result');
      //print('[ProfileCubit] isSuccess: ${result.isSuccess}');

      if (result.isSuccess) {
        //print('[ProfileCubit] Profile updated successfully');
        //print('[ProfileCubit] Reloading profile to get updated data...');

        // API returns empty data array, so we need to reload the profile
        await loadProfile();
      } else if (result.error != null) {
        //print('[ProfileCubit] Update failed: ${result.error!.message}');

        // Check if error is our special success marker
        if (result.error!.message.contains('UPDATE_SUCCESS_NO_DATA')) {
          //print(
          //   '[ProfileCubit] Update successful (no data returned), reloading...',
          // );
          await loadProfile();
        } else {
          emit(ProfileError(result.error!.message));
        }
      } else {
        //print('[ProfileCubit] Unknown error during update');
        emit(const ProfileError('Unknown error occurred'));
      }
    } catch (e) {
      //print('[ProfileCubit] Exception during update: $e');
      //print('[ProfileCubit] StackTrace: $stackTrace');

      // Check if it's our special success exception
      if (e.toString().contains('UPDATE_SUCCESS_NO_DATA')) {
        //print(
        //   '[ProfileCubit] Update successful (caught exception), reloading...',
        // );
        await loadProfile();
      } else {
        emit(ProfileError(e.toString()));
      }
    }
  }
}
