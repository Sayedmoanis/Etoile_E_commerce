import '../../../../core/models/product_details_model.dart';

class Categorymodel {
  final bool success;
  final int count;
  final List<ProductdetailsModel> data;

  Categorymodel({
    required this.success,
    required this.count,
    required this.data,
  });

  factory Categorymodel.fromJson(Map<String, dynamic> json) {
    return Categorymodel(
      success: json['success'],
      count: json['count'],
      data: List<ProductdetailsModel>.from(
        json['data'].map((x) => ProductdetailsModel.fromJson(x)),
      ),
    );
  }
}
