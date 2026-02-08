import '../../../../core/error/exceptions.dart';
import '../../../../core/models/product_details_model.dart';
import '../../../../core/network/api_constant.dart';
import '../../../../core/network/api_services.dart';

class FavouriteDatasource {
  final ApiServices apiServices;
  FavouriteDatasource({required this.apiServices});

  Future<Map<String, dynamic>> addToFavourites({
    required String productId,
  }) async {
    final response = await apiServices.postData(
      urll: '${ApiConstant.favorites}/$productId',
      data: {},
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return response.data;
    } else {
      throw ServerException();
    }
  }

  Future<Map<String, dynamic>> removeFromFavourites({
    required String productId,
  }) async {
    final response = await apiServices.deleteData(
      urll: '${ApiConstant.favorites}/$productId',
    );

    if (response.statusCode == 200) {
      return response.data;
    } else {
      throw ServerException();
    }
  }

  Future<List<ProductdetailsModel>> getFavourites() async {
    final response = await apiServices.getData(urll: ApiConstant.favorites);

    if (response.statusCode == 200) {
      final List<dynamic> data = response.data['data'];
      return data.map((json) => ProductdetailsModel.fromJson(json)).toList();
    } else {
      throw ServerException();
    }
  }
}
