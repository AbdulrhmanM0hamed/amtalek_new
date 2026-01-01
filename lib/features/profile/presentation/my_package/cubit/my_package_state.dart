import '../../../data/models/current_package_model.dart';

abstract class MyPackageState {
  const MyPackageState();
}

class MyPackageInitial extends MyPackageState {
  const MyPackageInitial();
}

class MyPackageLoading extends MyPackageState {
  const MyPackageLoading();
}

class MyPackageSuccess extends MyPackageState {
  final CurrentPackageModel package;

  const MyPackageSuccess({required this.package});
}

class MyPackageEmpty extends MyPackageState {
  const MyPackageEmpty();
}

class MyPackageError extends MyPackageState {
  final String message;

  const MyPackageError(this.message);
}
