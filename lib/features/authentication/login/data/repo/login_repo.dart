import 'package:dartz/dartz.dart';

import '../../../../../core/error/failures.dart';
import '../datasource/login_datasource.dart';
import '../model/login_model.dart';

class LoginRepo {
  final LoginDatasource loginDatasource;

  LoginRepo({required this.loginDatasource});

  Future<Either<Failure, LoginModel>> login({
    required String email,
    required String password,
  }) async {
    try {
      final remoteData = await loginDatasource.login(
        email: email,
        password: password,
      );
      return Right(remoteData);
    } catch (e) {
      print('Error in login: $e');
      return Left(ServerFailure());
    }
  }
}
