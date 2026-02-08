import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/error/error_function.dart';
import '../data/repo/resetpass_repo.dart';
import 'resetpass_state.dart';

class ResetPassCubit extends Cubit<ResetpassState> {
  ResetPassCubit(this.resetpassRepo) : super(ResetpassInitial());

  final ResetpassRepo resetpassRepo;
  Future<void> resetpassword({
    required String email,
    required String newPassword,
  }) async {
    emit(ResetpassLoading());
    final result = await resetpassRepo.resetpassword(
      email: email,
      newPassword: newPassword,
    );

    result.fold(
      (error) => emit(ResetpassFailure(mapFailureToMessage(error))),
      (data) => emit(ResetpassSuccess(data)),
    );
  }
}
