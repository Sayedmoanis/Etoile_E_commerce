import 'package:dartz/dartz.dart';

import '../../../../../core/error/failures.dart';
import '../datasource/reset_pass_datasource.dart';
import '../model/resetpassword_model.dart';

class ResetpassRepo {
  final ResetpassDatasource resetpassDatasource;

  ResetpassRepo({required this.resetpassDatasource});

  Future<Either<Failure, ResetPasswordResponse>> resetpassword({
    required String email,
    required String newPassword,
  }) async {
    try {
      final remoteData = await resetpassDatasource.resetpassword(
        email: email,
        password: newPassword,
      );
      return Right(remoteData);
    } catch (e) {
      print('Error in resetpassword: $e');
      return Left(ServerFailure());
    }
  }
}
