class CartResponse {
  final bool success;
  final String message;
  final List<CartItem> data;

  CartResponse({
    required this.success,
    required this.message,
    required this.data,
  });

  factory CartResponse.fromJson(Map<String, dynamic> json) {
    return CartResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: List<CartItem>.from(
        (json['data'] as List).map((e) => CartItem.fromJson(e)),
      ),
    );
  }
}

class CartProduct {
  final String id;
  final String name;
  final num price;
  final String imageUrl;

  CartProduct({
    required this.id,
    required this.name,
    required this.price,
    required this.imageUrl,
  });

  factory CartProduct.fromJson(Map<String, dynamic> json) {
    return CartProduct(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      price: json['price'] ?? 0,
      imageUrl: json['imageUrl'] ?? '',
    );
  }
}

class CartItem {
  final String id;
  final CartProduct product;
  final int quantity;
  final String size;
  final String color;
  final num price;

  CartItem({
    required this.id,
    required this.product,
    required this.quantity,
    required this.size,
    required this.color,
    required this.price,
  });

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      id: json['_id'] ?? '',
      product: CartProduct.fromJson(json['product']),
      quantity: json['quantity'] ?? 0,
      size: json['size'] ?? '',
      color: json['color'] ?? '',
      price: json['price'] ?? 0,
    );
  }
}
