import '../../../core/models/product_details_model.dart';

abstract class FavouriteState {}

class FavouriteInitial extends FavouriteState {}

class FavouriteLoading extends FavouriteState {}

class FavouriteError extends FavouriteState {
  final String message;
  FavouriteError(this.message);
}

class FavouriteAdded extends FavouriteState {
  final String productId;

  FavouriteAdded({required this.productId});
}

class FavouriteRemoved extends FavouriteState {
  final String productId;

  FavouriteRemoved({required this.productId});
}

class FavouriteSuccess extends FavouriteState {
  final List<ProductdetailsModel> productdetailsModel;

  FavouriteSuccess({required this.productdetailsModel});
}
