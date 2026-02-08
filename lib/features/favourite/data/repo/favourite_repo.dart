import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/models/product_details_model.dart';
import '../datasource/favourite_datasource.dart';

class FavouriteRepo {
  final FavouriteDatasource favouriteDatasource;

  FavouriteRepo({required this.favouriteDatasource});

  Future<Either<Failure, List<ProductdetailsModel>>> getFavourites() async {
    try {
      final remoteData = await favouriteDatasource.getFavourites();
      return Right(remoteData);
    } catch (_) {
      return Left(ServerFailure());
    }
  }

  // إضافة منتج للمفضلات
  Future<Either<Failure, Map<String, dynamic>>> addToFavourites({
    required String productid,
  }) async {
    try {
      final remoteData = await favouriteDatasource.addToFavourites(
        productId: productid,
      );
      return Right(remoteData);
    } catch (_) {
      return Left(ServerFailure());
    }
  }

  // إزالة منتج من المفضلات
  Future<Either<Failure, Map<String, dynamic>>> removeFromFavourites({
    required String productid,
  }) async {
    try {
      final remoteData = await favouriteDatasource.removeFromFavourites(
        productId: productid,
      );
      return Right(remoteData);
    } catch (_) {
      return Left(ServerFailure());
    }
  }
}
