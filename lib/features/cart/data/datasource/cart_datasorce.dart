import '../../../../core/error/exceptions.dart';
import '../../../../core/network/api_constant.dart';
import '../../../../core/network/api_services.dart';
import '../model/cart_model.dart';

class CartDatasource {
  final ApiServices apiServices;
  CartDatasource({required this.apiServices});

  Future<CartResponse> addToCart({
    required String productId,
    required int quantity,
    String? color,
    String? size,
  }) async {
    final response = await apiServices.postData(
      urll: ApiConstant.cart,
      data: {
        'productId': productId,
        'quantity': quantity,
        'color': color,
        'size': size,
      },
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return CartResponse.fromJson(response.data);
    } else {
      throw ServerException();
    }
  }

  Future<CartResponse> removeFromCart({
    required String productId,
    String? size,
    String? color,
  }) async {
    final data = <String, dynamic>{};
    if (size != null && size.isNotEmpty) {
      data['size'] = size;
    }
    if (color != null && color.isNotEmpty) {
      data['color'] = color;
    }

    final response = await apiServices.deleteData(
      urll: '${ApiConstant.cart}/$productId',
      data: data.isEmpty ? null : data,
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return CartResponse.fromJson(response.data);
    } else {
      throw ServerException();
    }
  }

  Future<CartResponse> getCart() async {
    final response = await apiServices.getData(urll: ApiConstant.cart);

    if (response.statusCode == 200 || response.statusCode == 201) {
      return CartResponse.fromJson(response.data);
    } else {
      throw ServerException();
    }
  }
}
