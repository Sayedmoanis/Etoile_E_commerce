import '../data/model/forgotpass_model.dart';

abstract class ForgotpassState {}

class ForgotpassInitial extends ForgotpassState {}

class ForgotpassLoading extends ForgotpassState {}

class ForgotpassSuccess extends ForgotpassState {
  final ForgotPasswordResponse response;

  ForgotpassSuccess(this.response);
}

class ForgotpassFailure extends ForgotpassState {
  final String errorMessage;

  ForgotpassFailure(this.errorMessage);
}
