import 'package:flutter/material.dart';

import '../../../../core/theming/colors.dart';
import '../../../checkout/ui/CheckoutScreen.dart';
import '../../data/model/cart_model.dart';

class CheckoutButton extends StatelessWidget {
  final List<CartItem> cartItems;

  const CheckoutButton({super.key, required this.cartItems});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 54,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: ColorManager.accentColor,
        boxShadow: [
          BoxShadow(
            color: ColorManager.accentColor.withOpacity(0.3),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => CheckoutScreen(cartItems: cartItems),
                ),
              );
            },
            child: Text(
              'Proceed to Checkout',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ),
          SizedBox(width: 8),
          Icon(Icons.arrow_forward, color: Colors.white, size: 16),
        ],
      ),
    );
  }
}
