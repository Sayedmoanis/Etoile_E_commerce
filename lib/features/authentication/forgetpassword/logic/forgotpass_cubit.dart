import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/error/error_function.dart';
import '../data/repo/forgotpass_repo.dart';
import 'forgotpass_state.dart';

class ForgotpassCubit extends Cubit<ForgotpassState> {
  ForgotpassCubit(this.forgotpassRepo) : super(ForgotpassInitial());

  final ForgotpassRepo forgotpassRepo;
  Future<void> forgotpassword({required String email}) async {
    emit(ForgotpassLoading());
    final result = await forgotpassRepo.forgotpassword(email: email);

    result.fold(
      (error) => emit(ForgotpassFailure(mapFailureToMessage(error))),
      (data) => emit(ForgotpassSuccess(data)),
    );
  }
}
