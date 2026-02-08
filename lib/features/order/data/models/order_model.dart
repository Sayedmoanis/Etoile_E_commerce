class Order {
  final String id;
  final List<OrderItem> items;
  final ShippingInfo shippingInfo;
  final double subtotal;
  final double tax;
  final double total;
  final String status;
  final DateTime orderDate;

  Order({
    required this.id,
    required this.items,
    required this.shippingInfo,
    required this.subtotal,
    required this.tax,
    required this.total,
    required this.status,
    required this.orderDate,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'items': items.map((e) => e.toJson()).toList(),
    'shippingInfo': shippingInfo.toJson(),
    'subtotal': subtotal,
    'tax': tax,
    'total': total,
    'status': status,
    'orderDate': orderDate.toIso8601String(),
  };

  factory Order.fromJson(Map<String, dynamic> json) => Order(
    id: json['id'] as String,
    items: (json['items'] as List).map((e) => OrderItem.fromJson(e)).toList(),
    shippingInfo: ShippingInfo.fromJson(json['shippingInfo']),
    subtotal: (json['subtotal'] as num).toDouble(),
    tax: (json['tax'] as num).toDouble(),
    total: (json['total'] as num).toDouble(),
    status: json['status'] as String,
    orderDate: DateTime.parse(json['orderDate'] as String),
  );
}

class OrderItem {
  final String productId;
  final String productName;
  final String imageUrl;
  final int quantity;
  final String size;
  final String color;
  final double price;

  OrderItem({
    required this.productId,
    required this.productName,
    required this.imageUrl,
    required this.quantity,
    required this.size,
    required this.color,
    required this.price,
  });

  Map<String, dynamic> toJson() => {
    'productId': productId,
    'productName': productName,
    'imageUrl': imageUrl,
    'quantity': quantity,
    'size': size,
    'color': color,
    'price': price,
  };

  factory OrderItem.fromJson(Map<String, dynamic> json) => OrderItem(
    productId: json['productId'] as String,
    productName: json['productName'] as String,
    imageUrl: json['imageUrl'] as String,
    quantity: json['quantity'] as int,
    size: json['size'] as String,
    color: json['color'] as String,
    price: (json['price'] as num).toDouble(),
  );
}

class ShippingInfo {
  final String fullName;
  final String streetAddress;
  final String city;
  final String zipCode;
  final String? state;
  final String cardLastFour;

  ShippingInfo({
    required this.fullName,
    required this.streetAddress,
    required this.city,
    required this.zipCode,
    this.state,
    required this.cardLastFour,
  });

  Map<String, dynamic> toJson() => {
    'fullName': fullName,
    'streetAddress': streetAddress,
    'city': city,
    'zipCode': zipCode,
    'state': state,
    'cardLastFour': cardLastFour,
  };

  factory ShippingInfo.fromJson(Map<String, dynamic> json) => ShippingInfo(
    fullName: json['fullName'] as String,
    streetAddress: json['streetAddress'] as String,
    city: json['city'] as String,
    zipCode: json['zipCode'] as String,
    state: json['state'] as String?,
    cardLastFour: json['cardLastFour'] as String,
  );
}
