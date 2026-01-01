import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repo/profile_repository.dart';
import 'my_package_state.dart';

class MyPackageCubit extends Cubit<MyPackageState> {
  final ProfileRepository _repository;

  MyPackageCubit(this._repository) : super(const MyPackageInitial());

  Future<void> loadPackage() async {
    emit(const MyPackageLoading());

    final result = await _repository.getMyCurrentPackageDetails();

    if (result.isSuccess && result.data != null) {
      final response = result.data!;
      
      if (response.hasPackage && response.currentPackage != null) {
        emit(MyPackageSuccess(package: response.currentPackage!));
      } else {
        emit(const MyPackageEmpty());
      }
    } else {
      emit(MyPackageError(result.error?.message ?? 'Failed to load package'));
    }
  }

  void refresh() {
    loadPackage();
  }
}
