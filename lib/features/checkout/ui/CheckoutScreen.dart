import 'package:flutter/material.dart';

import '../../../../core/theming/colors.dart';
import '../../cart/data/model/cart_model.dart';
import '../../order/data/models/order_model.dart';
import '../../order/data/services/order_service.dart';
import '../models/checkout_model.dart';
import 'widgets/payment_screen.dart';
import 'widgets/review_screen.dart';
import 'widgets/shipping_screen.dart';

enum CheckoutStep { shipping, payment, review }

class CheckoutScreen extends StatefulWidget {
  final List<CartItem>? cartItems;

  const CheckoutScreen({super.key, this.cartItems});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  late CheckoutStep _currentStep;
  late ShippingAddress? _shippingAddress;
  late PaymentMethod? _paymentMethod;
  late OrderSummary _orderSummary;
  late List<CartItem> _cartItems;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _currentStep = CheckoutStep.shipping;
    _shippingAddress = null;
    _paymentMethod = null;
    _cartItems = widget.cartItems ?? [];
    _calculateOrderSummary();
  }

  void _calculateOrderSummary() {
    double subtotal = 0;
    for (var item in _cartItems) {
      subtotal += item.price * item.quantity;
    }
    const shipping = 0.0;
    final tax = subtotal * 0.08;

    _orderSummary = OrderSummary(
      subtotal: subtotal,
      shipping: shipping,
      tax: tax,
    );
  }

  void _onAddressSubmit(ShippingAddress address) {
    setState(() {
      _shippingAddress = address;
      _currentStep = CheckoutStep.payment;
    });
  }

  void _onPaymentSubmit(PaymentMethod payment) {
    setState(() {
      _paymentMethod = payment;
      _currentStep = CheckoutStep.review;
    });
  }

  void _onPlaceOrder() async {
    setState(() {
      _isLoading = true;
    });

    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      try {
        // Create order
        final order = Order(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          items: _cartItems
              .map(
                (item) => OrderItem(
                  productId: item.product.id,
                  productName: item.product.name,
                  imageUrl: item.product.imageUrl,
                  quantity: item.quantity,
                  size: item.size,
                  color: item.color,
                  price: item.price.toDouble(),
                ),
              )
              .toList(),
          shippingInfo: ShippingInfo(
            fullName: _shippingAddress!.fullName,
            streetAddress: _shippingAddress!.streetAddress,
            city: _shippingAddress!.city,
            zipCode: _shippingAddress!.zipCode,
            state: _shippingAddress!.state,
            cardLastFour: _paymentMethod!.cardNumber.substring(
              _paymentMethod!.cardNumber.length - 4,
            ),
          ),
          subtotal: _orderSummary.subtotal,
          tax: _orderSummary.tax,
          total: _orderSummary.total,
          status: 'Processing',
          orderDate: DateTime.now(),
        );

        // Save order
        await OrderService.saveOrder(order);

        setState(() {
          _isLoading = false;
        });

        // Navigate back
        if (mounted) {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Order placed successfully!'),
              backgroundColor: Colors.green,
            ),
          );
        }
      } catch (e) {
        setState(() {
          _isLoading = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red),
        );
      }
    }
  }

  void _goBack() {
    if (_currentStep == CheckoutStep.shipping) {
      Navigator.pop(context);
    } else if (_currentStep == CheckoutStep.payment) {
      setState(() {
        _currentStep = CheckoutStep.shipping;
      });
    } else if (_currentStep == CheckoutStep.review) {
      setState(() {
        _currentStep = CheckoutStep.payment;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: ColorManager.accentColor),
          onPressed: _goBack,
        ),
        title: Text(
          'Checkout',
          style: TextStyle(
            color: ColorManager.accentColor,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          // Main content
          Column(
            children: [
              // Progress indicator
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 16,
                ),
                child: Row(
                  children: [
                    _buildProgressStep(
                      step: CheckoutStep.shipping,
                      label: 'SHIPPING',
                      isActive:
                          _currentStep.index >= CheckoutStep.shipping.index,
                      isCompleted:
                          _currentStep.index > CheckoutStep.shipping.index,
                    ),
                    Expanded(
                      child: Container(
                        height: 2,
                        margin: const EdgeInsets.symmetric(horizontal: 8),
                        color: _currentStep.index > CheckoutStep.shipping.index
                            ? ColorManager.accentColor
                            : Colors.grey[300],
                      ),
                    ),
                    _buildProgressStep(
                      step: CheckoutStep.payment,
                      label: 'PAYMENT',
                      isActive:
                          _currentStep.index >= CheckoutStep.payment.index,
                      isCompleted:
                          _currentStep.index > CheckoutStep.payment.index,
                    ),
                    Expanded(
                      child: Container(
                        height: 2,
                        margin: const EdgeInsets.symmetric(horizontal: 8),
                        color: _currentStep.index > CheckoutStep.payment.index
                            ? ColorManager.accentColor
                            : Colors.grey[300],
                      ),
                    ),
                    _buildProgressStep(
                      step: CheckoutStep.review,
                      label: 'REVIEW',
                      isActive: _currentStep.index >= CheckoutStep.review.index,
                      isCompleted:
                          _currentStep.index > CheckoutStep.review.index,
                    ),
                  ],
                ),
              ),
              // Content
              Expanded(child: _buildCurrentScreen()),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProgressStep({
    required CheckoutStep step,
    required String label,
    required bool isActive,
    required bool isCompleted,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isActive ? ColorManager.accentColor : Colors.grey[300],
          ),
          child: Center(
            child: isCompleted
                ? const Icon(Icons.check, color: Colors.white, size: 16)
                : Text(
                    '${step.index + 1}',
                    style: TextStyle(
                      color: isActive ? Colors.white : Colors.grey[600],
                      fontWeight: FontWeight.w600,
                    ),
                  ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w600,
            color: isActive ? ColorManager.accentColor : Colors.grey[400],
            letterSpacing: 0.5,
          ),
        ),
      ],
    );
  }

  Widget _buildCurrentScreen() {
    switch (_currentStep) {
      case CheckoutStep.shipping:
        return ShippingScreen(
          orderSummary: _orderSummary,
          onAddressSubmit: _onAddressSubmit,
          initialAddress: _shippingAddress,
        );
      case CheckoutStep.payment:
        return PaymentScreen(
          orderSummary: _orderSummary,
          onPaymentSubmit: _onPaymentSubmit,
          initialPayment: _paymentMethod,
        );
      case CheckoutStep.review:
        return ReviewScreen(
          cartItems: _cartItems,
          shippingAddress: _shippingAddress!,
          paymentMethod: _paymentMethod!,
          orderSummary: _orderSummary,
          onPlaceOrder: _onPlaceOrder,
          isLoading: _isLoading,
        );
    }
  }
}
