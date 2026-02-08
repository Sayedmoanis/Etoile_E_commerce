class ShippingAddress {
  final String fullName;
  final String streetAddress;
  final String city;
  final String zipCode;
  final String? state;

  ShippingAddress({
    required this.fullName,
    required this.streetAddress,
    required this.city,
    required this.zipCode,
    this.state,
  });
}

class PaymentMethod {
  final String cardNumber;
  final String cardHolder;
  final String expiryDate;
  final String cvv;

  PaymentMethod({
    required this.cardNumber,
    required this.cardHolder,
    required this.expiryDate,
    required this.cvv,
  });

  String get maskedCardNumber {
    if (cardNumber.length < 4) return cardNumber;
    final lastFour = cardNumber.substring(cardNumber.length - 4);
    return 'XXXX XXXX XXXX $lastFour';
  }
}

class OrderSummary {
  final double subtotal;
  final double shipping;
  final double tax;

  OrderSummary({
    required this.subtotal,
    required this.shipping,
    required this.tax,
  });

  double get total => subtotal + shipping + tax;
}
