import '../model/otp_model.dart';

abstract class OtpState {}

class RequestOtpInitial extends OtpState {}

class RequestOtpLoading extends OtpState {}

class RequestOtpSuccess extends OtpState {
  final OtpResponse otpResponse;
  RequestOtpSuccess(this.otpResponse);
}

class RequestOtpError extends OtpState {
  final String errorMessage;
  RequestOtpError(this.errorMessage);
}

class VerifyOtpInitial extends OtpState {}

class VerifyOtpLoading extends OtpState {}

class VerifyOtpSuccess extends OtpState {
  final OtpResponse otpResponse;
  VerifyOtpSuccess(this.otpResponse);
}

class VerifyOtpError extends OtpState {
  final String errorMessage;
  VerifyOtpError(this.errorMessage);
}
