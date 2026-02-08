import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../data_source/explore_datasource.dart';
import '../model/explore_model.dart';
import '../model/product_model.dart';

class ExploreRepo {
  final ExploreDatasource exploreDatasource;

  ExploreRepo({required this.exploreDatasource});

  Future<Either<Failure, Categoriesmodel>> getCategories() async {
    try {
      final remoteData = await exploreDatasource.getCategories();
      return Right(remoteData);
    } catch (_) {
      return Left(ServerFailure());
    }
  }

  //  Future<Either<Failure, Categoriesmodel>> getDresses() async {
  //   try {
  //     final remoteData = await exploreDatasource.getdresses();
  //     return Right(remoteData);
  //   } catch (_) {
  //     return Left(ServerFailure());
  //   }
  // } Future<Either<Failure, Categoriesmodel>> getShirts() async {
  //   try {
  //     final remoteData = await exploreDatasource.getShirts();
  //     return Right(remoteData);
  //   } catch (_) {
  //     return Left(ServerFailure());
  //   }
  // } Future<Either<Failure, Categoriesmodel>> getPants() async {
  //   try {
  //     final remoteData = await exploreDatasource.getPants();
  //     return Right(remoteData);
  //   } catch (_) {
  //     return Left(ServerFailure());
  //   }
  // } Future<Either<Failure, Categoriesmodel>> getJackets() async {
  //   try {
  //     final remoteData = await exploreDatasource.getJackets();
  //     return Right(remoteData);
  //   } catch (_) {
  //     return Left(ServerFailure());
  //   }
  // } Future<Either<Failure, Categoriesmodel>> getShoes() async {
  //   try {
  //     final remoteData = await exploreDatasource.getShoes();
  //     return Right(remoteData);
  //   } catch (_) {
  //     return Left(ServerFailure());
  //   }
  // } Future<Either<Failure, Categoriesmodel>> getAccessories() async {
  //   try {
  //     final remoteData = await exploreDatasource.getAccessories();
  //     return Right(remoteData);
  //   } catch (_) {
  //     return Left(ServerFailure());
  //   }
  // }
  Future<Either<Failure, ProductsResponse>> getProductDetails({
    required String value,
  }) async {
    try {
      final remoteData = await exploreDatasource.getProductDetails(
        value: value,
      );
      return Right(remoteData);
    } catch (_) {
      return Left(ServerFailure());
    }
  }
}
