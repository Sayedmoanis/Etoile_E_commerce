import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/error/error_function.dart';
import '../data/repo/otp_repo.dart';
import 'otp_state.dart';

class OtpCubit extends Cubit<OtpState> {
  OtpCubit(this.otpRepo) : super(RequestOtpInitial());

  final OtpRepo otpRepo;
  Future<void> requestOtp({required String email}) async {
    emit(RequestOtpLoading());
    final result = await otpRepo.requestOtp(email: email);

    result.fold(
      (error) => emit(RequestOtpError(mapFailureToMessage(error))),
      (data) => emit(RequestOtpSuccess(data)),
    );
  }

  Future<void> verifyOtp({required String email, required String otp}) async {
    emit(VerifyOtpLoading());
    final result = await otpRepo.verifyOtp(email: email, otp: otp);

    result.fold(
      (error) => emit(VerifyOtpError(mapFailureToMessage(error))),
      (data) => emit(VerifyOtpSuccess(data)),
    );
  }
}
