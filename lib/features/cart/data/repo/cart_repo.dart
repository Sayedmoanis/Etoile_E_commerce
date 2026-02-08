import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../datasource/cart_datasorce.dart';
import '../model/cart_model.dart';

class CartRepo {
  final CartDatasource cartDatasource;

  CartRepo({required this.cartDatasource});

  Future<Either<Failure, CartResponse>> getCart() async {
    try {
      final remoteData = await cartDatasource.getCart();
      return Right(remoteData);
    } catch (_) {
      return Left(ServerFailure());
    }
  }

  // إضافة منتج للسلة
  Future<Either<Failure, CartResponse>> addToCart({
    required String productid,
    required int quantity,
    String? color,
    String? size,
  }) async {
    try {
      final remoteData = await cartDatasource.addToCart(
        productId: productid,
        quantity: quantity,
        color: color,
        size: size,
      );
      return Right(remoteData);
    } catch (_) {
      return Left(ServerFailure());
    }
  }

  // إزالة منتج من السلة
  Future<Either<Failure, CartResponse>> removeFromCart({
    required String productid,
    String? size,
    String? color,
  }) async {
    try {
      final remoteData = await cartDatasource.removeFromCart(
        productId: productid,
        size: size,
        color: color,
      );
      return Right(remoteData);
    } catch (_) {
      return Left(ServerFailure());
    }
  }
}
