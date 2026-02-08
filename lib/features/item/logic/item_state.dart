import '../data/model/item_model.dart';

abstract class ItemState {}

class ItemInitial extends ItemState {}

class ItemLoading extends ItemState {}

class ItemError extends ItemState {
  final String message;
  ItemError(this.message);
}

class ItemSuccess extends ItemState {
  final ProductDetailsResponse productDetailsResponse;

  ItemSuccess({required this.productDetailsResponse});
}
