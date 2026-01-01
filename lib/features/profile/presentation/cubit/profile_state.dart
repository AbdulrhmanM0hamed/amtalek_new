import 'package:equatable/equatable.dart';
import '../../data/models/profile_response_model.dart';

abstract class ProfileState extends Equatable {
  const ProfileState();

  @override
  List<Object?> get props => [];
}

class ProfileInitial extends ProfileState {
  const ProfileInitial();
}

class ProfileLoading extends ProfileState {
  const ProfileLoading();
}

class ProfileSuccess extends ProfileState {
  final ProfileResponseModel profile;
  final int myOffers;
  final int myReceivedOffers;
  final int myProperties;
  final int myFavouriteProperties;
  final int myFavouriteProjects;
  final int myFavouriteVendors;
  final String currentPackage;

  const ProfileSuccess({
    required this.profile,
    required this.myOffers,
    required this.myReceivedOffers,
    required this.myProperties,
    required this.myFavouriteProperties,
    required this.myFavouriteProjects,
    required this.myFavouriteVendors,
    required this.currentPackage,
  });

  @override
  List<Object?> get props => [
    profile,
    myOffers,
    myReceivedOffers,
    myProperties,
    myFavouriteProperties,
    myFavouriteProjects,
    myFavouriteVendors,
    currentPackage,
  ];
}

class ProfileError extends ProfileState {
  final String message;

  const ProfileError(this.message);

  @override
  List<Object?> get props => [message];
}
