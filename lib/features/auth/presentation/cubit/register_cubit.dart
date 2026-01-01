import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repo/auth_repository.dart';
import '../../data/models/register_request_model.dart';
import '../../data/models/register_response_model.dart';

part 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  final AuthRepository _repository;

  RegisterCubit(this._repository) : super(RegisterInitial());

  Future<void> register(RegisterRequestModel request) async {
    emit(RegisterLoading());

    final result = await _repository.register(request: request);

    result.when(
      success: (response) {
        emit(RegisterSuccess(response));
      },
      failure: (error) {
        emit(RegisterError(error.message));
      },
    );
  }

  void reset() {
    emit(RegisterInitial());
  }
}
