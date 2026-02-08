import '../data/model/resetpassword_model.dart';

abstract class ResetpassState {}

class ResetpassInitial extends ResetpassState {}

class ResetpassLoading extends ResetpassState {}

class ResetpassSuccess extends ResetpassState {
  final ResetPasswordResponse response;

  ResetpassSuccess(this.response);
}

class ResetpassFailure extends ResetpassState {
  final String errorMessage;

  ResetpassFailure(this.errorMessage);
}
