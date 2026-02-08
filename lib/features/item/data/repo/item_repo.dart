import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../datasource/item_datasource.dart';
import '../model/item_model.dart';

class ItemdetailsRepo {
  final ItemDdetailsDatasource itemDdetailsDatasource;

  ItemdetailsRepo({required this.itemDdetailsDatasource});

  Future<Either<Failure, ProductDetailsResponse>> getitemdetails({
    required String id,
  }) async {
    try {
      final remoteData = await itemDdetailsDatasource.getItemDetails(id: id);
      return Right(remoteData);
    } catch (_) {
      return Left(ServerFailure());
    }
  }
}
