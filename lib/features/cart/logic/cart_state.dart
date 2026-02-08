import '../data/model/cart_model.dart';

abstract class CartState {}

class CartInitial extends CartState {}

class CartLoading extends CartState {}

class CartError extends CartState {
  final String message;
  CartError(this.message);
}

class CartSuccess extends CartState {
  final CartResponse cartResponse;

  CartSuccess({required this.cartResponse});
}

class AddCartSuccess extends CartState {
  final CartResponse cartResponse;

  AddCartSuccess({required this.cartResponse});
}

class RemoveCartSuccess extends CartState {
  final CartResponse cartResponse;

  RemoveCartSuccess({required this.cartResponse});
}
