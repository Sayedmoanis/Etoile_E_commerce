import '../../../../core/models/product_details_model.dart';

class ProductDetailsResponse {
  final bool success;
  final ProductdetailsModel data;

  ProductDetailsResponse({required this.success, required this.data});

  factory ProductDetailsResponse.fromJson(Map<String, dynamic> json) {
    return ProductDetailsResponse(
      success: json['success'] ?? false,
      data: ProductdetailsModel.fromJson(json['data']),
    );
  }
}
