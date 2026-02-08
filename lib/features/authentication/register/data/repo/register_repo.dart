import 'package:dartz/dartz.dart';

import '../../../../../core/error/failures.dart';
import '../datasource/register_datasource.dart';
import '../model/register_model.dart';

class RegisterRepo {
  final RegisterDatasource registerDatasource;

  RegisterRepo({required this.registerDatasource});

  Future<Either<Failure, RegisterResponse>> register({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final remoteData = await registerDatasource.register(
        name: name,
        email: email,
        password: password,
      );
      return Right(remoteData);
    } catch (e) {
      print('Error in register: $e');
      return Left(ServerFailure());
    }
  }
}
