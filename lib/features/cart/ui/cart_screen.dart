import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/di/dependency_injection.dart';
import '../../../core/theming/colors.dart';
import '../logic/cart_cubit.dart';
import '../logic/cart_state.dart';
import 'widgets/cart_item_card.dart';
import 'widgets/checkout_button.dart';
import 'widgets/promo_row.dart';
import 'widgets/summary_card.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartCubit = getit<CartCubit>();
    if (cartCubit.state is CartInitial) {
      cartCubit.getcart();
    }

    return BlocProvider<CartCubit>.value(
      value: cartCubit,
      child: Scaffold(
        body: BlocListener<CartCubit, CartState>(
          listener: (context, state) {
            if (state is RemoveCartSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Product removed from cart'),
                  backgroundColor: Colors.green,
                  duration: Duration(seconds: 1),
                ),
              );
              cartCubit.getcart();
            }
            if (state is CartError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Colors.red,
                ),
              );
            }
          },
          child: Container(
            color: ColorManager.primaryColor,
            child: SafeArea(
              child: BlocBuilder<CartCubit, CartState>(
                builder: (context, state) {
                  if (state is CartLoading) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: ColorManager.accentColor,
                      ),
                    );
                  }

                  if (state is CartError) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.error_outline,
                            size: 64,
                            color: Colors.red,
                          ),
                          SizedBox(height: 16),
                          Text(
                            state.message,
                            style: TextStyle(color: Colors.red, fontSize: 16),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    );
                  }

                  if (state is CartSuccess) {
                    final cartItems = state.cartResponse.data;

                    // حساب المجاميع
                    final subtotal = cartItems.fold<double>(
                      0.0,
                      (sum, item) =>
                          sum + (item.price.toDouble() * item.quantity),
                    );
                    final tax = subtotal * 0.08; // 8% ضريبة
                    final total = subtotal + tax;

                    if (cartItems.isEmpty) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.shopping_cart_outlined,
                              size: 80,
                              color: Colors.grey,
                            ),
                            SizedBox(height: 16),
                            Text(
                              'Your cart is empty',
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.grey[600],
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      );
                    }

                    return ListView(
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      physics: const AlwaysScrollableScrollPhysics(),
                      children: [
                        const SizedBox(height: 10),
                        Text(
                          'Your Bag',
                          style: const TextStyle(
                            fontFamily: 'PlayfairDisplay',
                            fontSize: 22,
                            fontWeight: FontWeight.w600,
                            color: ColorManager.accentColor,
                            letterSpacing: 0.2,
                          ),
                        ),
                        const SizedBox(height: 18),
                        ...cartItems.map(
                          (item) => CartItemCard(
                            name: item.product.name,
                            size: item.size,
                            color: item.color,
                            price: item.price,
                            imageUrl: item.product.imageUrl,
                            quantity: item.quantity,
                            productId: item.product.id,
                            onDelete: () {
                              context.read<CartCubit>().removecart(
                                productid: item.product.id,
                                size: item.size,
                                color: item.color,
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 14),
                        const PromoRow(),
                        const SizedBox(height: 18),
                        SummaryCard(subtotal: subtotal, tax: tax, total: total),
                        const SizedBox(height: 18),
                        CheckoutButton(cartItems: cartItems),
                        const SizedBox(height: 100),
                      ],
                    );
                  }

                  return const SizedBox(height: 200);
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
