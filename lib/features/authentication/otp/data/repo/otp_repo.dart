import 'package:dartz/dartz.dart';

import '../../../../../core/error/failures.dart';
import '../../model/otp_model.dart';
import '../datasource/otp_datasource.dart';

class OtpRepo {
  final OtpDatasource otpDatasource;

  OtpRepo({required this.otpDatasource});

  Future<Either<Failure, OtpResponse>> requestOtp({
    required String email,
  }) async {
    try {
      final remoteData = await otpDatasource.requestOtp(email: email);
      return Right(remoteData);
    } catch (e) {
      print('Error in requestOtp: $e');
      return Left(ServerFailure());
    }
  }

  Future<Either<Failure, OtpResponse>> verifyOtp({
    required String email,
    required String otp,
  }) async {
    try {
      final remoteData = await otpDatasource.verifyOtp(email: email, otp: otp);
      return Right(remoteData);
    } catch (e) {
      print('Error in verifyOtp: $e');
      return Left(ServerFailure());
    }
  }
}
