import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../data_source/category_data_source.dart';
import '../model/category_model.dart';

class CategoryRepo {
  final Categorydatasource categorydatasource;

  CategoryRepo({required this.categorydatasource});

  Future<Either<Failure, Categorymodel>> getTrending() async {
    try {
      final remoteData = await categorydatasource.getTrending();
      return Right(remoteData);
    } catch (e) {
      print('Error in getTrending: $e');
      return Left(ServerFailure());
    }
  }

  Future<Either<Failure, Categorymodel>> getToprated() async {
    try {
      final remoteData = await categorydatasource.getToprated();
      return Right(remoteData);
    } catch (e) {
      print('Error in getToprated: $e');
      return Left(ServerFailure());
    }
  }

  Future<Either<Failure, Categorymodel>> getbestseller() async {
    try {
      final remoteData = await categorydatasource.getbestseller();
      return Right(remoteData);
    } catch (e) {
      print('Error in getbestseller: $e');
      return Left(ServerFailure());
    }
  }

  Future<Either<Failure, Categorymodel>> getmostrecent() async {
    try {
      final remoteData = await categorydatasource.getmostrecent();
      return Right(remoteData);
    } catch (e) {
      print('Error in getmostrecent: $e');
      return Left(ServerFailure());
    }
  }

  Future<Either<Failure, Categorymodel>> getnewarrivals() async {
    try {
      final remoteData = await categorydatasource.getnewarrivals();
      return Right(remoteData);
    } catch (e) {
      print('Error in getnewarrivals: $e');
      return Left(ServerFailure());
    }
  }
}
