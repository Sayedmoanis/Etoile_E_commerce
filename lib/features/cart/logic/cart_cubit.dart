import 'package:bloc/bloc.dart';

import '../../../core/error/error_function.dart';
import '../data/repo/cart_repo.dart';
import 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit(this.cartRepo) : super(CartInitial());

  final CartRepo cartRepo;

  Future<void> getcart() async {
    emit(CartLoading());
    final result = await cartRepo.getCart();

    result.fold(
      (error) => emit(CartError(mapFailureToMessage(error))),
      (data) => emit(CartSuccess(cartResponse: data)),
    );
  }

  Future<void> addcart({
    required String productid,
    required int quantity,
    String? color,
    String? size,
  }) async {
    emit(CartLoading());
    final result = await cartRepo.addToCart(
      productid: productid,
      quantity: quantity,
      color: color,
      size: size,
    );

    result.fold((error) => emit(CartError(mapFailureToMessage(error))), (data) {
      emit(AddCartSuccess(cartResponse: data));
    });
  }

  Future<void> removecart({
    required String productid,
    String? size,
    String? color,
  }) async {
    emit(CartLoading());
    final result = await cartRepo.removeFromCart(
      productid: productid,
      size: size,
      color: color,
    );

    result.fold((error) => emit(CartError(mapFailureToMessage(error))), (data) {
      emit(RemoveCartSuccess(cartResponse: data));
    });
  }
}
