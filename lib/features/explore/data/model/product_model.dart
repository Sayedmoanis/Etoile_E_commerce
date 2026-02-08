import '../../../../core/models/product_details_model.dart';

class ProductsResponse {
  final bool success;
  final int count;
  final List<ProductdetailsModel> data;

  ProductsResponse({
    required this.success,
    required this.count,
    required this.data,
  });

  factory ProductsResponse.fromJson(Map<String, dynamic> json) {
    return ProductsResponse(
      success: json['success'] ?? false,
      count: json['count'] ?? 0,
      data: List<ProductdetailsModel>.from(
        (json['data'] as List).map((e) => ProductdetailsModel.fromJson(e)),
      ),
    );
  }
}
