class ProductdetailsModel {
  final String id;
  final String name;
  final String description;
  final num price;
  final String category;
  final String subCategory;
  final List<String> sizes;
  final List<String> colors;
  final int stock;
  final String imageUrl;
  final List<String> images;
  final double rating;
  final int numReviews;
  final List<String> tags;
  final bool featured;
  final bool isFavourite;
  final DateTime createdAt;
  final int? v;
  final int quantity;

  ProductdetailsModel({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    required this.subCategory,
    required this.sizes,
    required this.colors,
    required this.stock,
    required this.imageUrl,
    required this.images,
    required this.rating,
    required this.numReviews,
    required this.tags,
    required this.featured,
    required this.isFavourite,
    required this.createdAt,
    required this.v,
    this.quantity = 1,
  });

  factory ProductdetailsModel.fromJson(Map<String, dynamic> json) {
    return ProductdetailsModel(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      price: json['price'] ?? 0,
      category: json['category'] ?? '',
      subCategory: json['subCategory'] ?? '',
      sizes: List<String>.from(json['sizes'] ?? []),
      colors: List<String>.from(json['colors'] ?? []),
      stock: json['stock'] ?? 0,
      imageUrl: json['imageUrl'] ?? '',
      images: List<String>.from(json['images'] ?? []),
      rating: (json['rating'] ?? 0).toDouble(),
      numReviews: json['numReviews'] ?? 0,
      tags: List<String>.from(json['tags'] ?? []),
      featured: json['featured'] ?? false,
      isFavourite: json['isFavourite'] ?? false,
      createdAt: DateTime.parse(json['createdAt']),
      v: json['__v'] ?? 0,
      quantity: json['quantity'] ?? 1,
    );
  }
}
