import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/error/error_function.dart';
import '../data/repo/login_repo.dart';
import 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this.loginRepo) : super(LoginInitial());

  final LoginRepo loginRepo;
  Future<void> login({required String email, required String password}) async {
    emit(LoginLoading());
    final result = await loginRepo.login(email: email, password: password);

    result.fold(
      (error) => emit(LoginFailure(mapFailureToMessage(error))),
      (data) => emit(LoginSuccess(data)),
    );
  }
}
