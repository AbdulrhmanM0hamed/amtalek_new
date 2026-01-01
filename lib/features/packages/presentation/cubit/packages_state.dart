import '../../../../core/errors/api_exception.dart';
import '../../data/models/package_model.dart';

abstract class PackagesState {}

class PackagesInitial extends PackagesState {}

class PackagesLoading extends PackagesState {}

class PackagesLoaded extends PackagesState {
  final List<PackageModel> companyPackages;
  final List<PackageModel> individualPackages;

  PackagesLoaded({
    required this.companyPackages,
    required this.individualPackages,
  });
}

class PackagesError extends PackagesState {
  final ApiException exception;

  PackagesError(this.exception);
}
