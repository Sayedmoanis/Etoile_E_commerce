import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/error/error_function.dart';
import '../data/repo/register_repo.dart';
import 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit(this.registerRepo) : super(RegisterInitial());

  final RegisterRepo registerRepo;
  Future<void> register({
    required String name,
    required String email,
    required String password,
  }) async {
    emit(RegisterLoading());
    final result = await registerRepo.register(
      name: name,
      email: email,
      password: password,
    );

    result.fold(
      (error) => emit(RegisterFailure(mapFailureToMessage(error))),
      (data) => emit(RegisterSuccess(data)),
    );
  }
}
