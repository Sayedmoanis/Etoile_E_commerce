import 'package:dartz/dartz.dart';

import '../../../../../core/error/failures.dart';
import '../datasource/forgotpass_datasource.dart';
import '../model/forgotpass_model.dart';

class ForgotpassRepo {
  final ForgotpassDatasource forgotpassDatasource;

  ForgotpassRepo({required this.forgotpassDatasource});

  Future<Either<Failure, ForgotPasswordResponse>> forgotpassword({
    required String email,
  }) async {
    try {
      final remoteData = await forgotpassDatasource.forgtpassword(email: email);
      return Right(remoteData);
    } catch (e) {
      print('Error in forgotpassword: $e');
      return Left(ServerFailure());
    }
  }
}
