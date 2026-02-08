import '../../../../../core/error/exceptions.dart';
import '../../../../core/network/api_constant.dart';
import '../../../../core/network/api_services.dart';
import '../model/explore_model.dart';
import '../model/product_model.dart';

class ExploreDatasource {
  final ApiServices apiServices;
  ExploreDatasource({required this.apiServices});

  Future<Categoriesmodel> getCategories() async {
    final response = await apiServices.getData(urll: ApiConstant.subCategories);

    if (response.statusCode == 200 || response.statusCode == 201) {
      return Categoriesmodel.fromJson(response.data);
    } else {
      throw ServerException();
    }
  }
  // Future<Categoriesmodel> getdresses() async {
  //   final response = await apiServices.getData(urll: ApiConstant.dresses);

  //   if (response.statusCode == 200 || response.statusCode == 201) {
  //     return Categoriesmodel.fromJson(response.data);
  //   } else {
  //     throw ServerException();
  //   }
  // }Future<Categoriesmodel> getShirts() async {
  //   final response = await apiServices.getData(urll: ApiConstant.shirts);

  //   if (response.statusCode == 200 || response.statusCode == 201) {
  //     return Categoriesmodel.fromJson(response.data);
  //   } else {
  //     throw ServerException();
  //   }
  // }Future<Categoriesmodel> getPants() async {
  //   final response = await apiServices.getData(urll: ApiConstant.pants);

  //   if (response.statusCode == 200 || response.statusCode == 201) {
  //     return Categoriesmodel.fromJson(response.data);
  //   } else {
  //     throw ServerException();
  //   }
  // }Future<Categoriesmodel> getJackets() async {
  //   final response = await apiServices.getData(urll: ApiConstant.jackets);

  //   if (response.statusCode == 200 || response.statusCode == 201) {
  //     return Categoriesmodel.fromJson(response.data);
  //   } else {
  //     throw ServerException();
  //   }
  // }Future<Categoriesmodel> getShoes() async {
  //   final response = await apiServices.getData(urll: ApiConstant.shoes);

  //   if (response.statusCode == 200 || response.statusCode == 201) {
  //     return Categoriesmodel.fromJson(response.data);
  //   } else {
  //     throw ServerException();
  //   }
  // }

  // Future<Categoriesmodel> getAccessories() async {
  //   final response = await apiServices.getData(urll: ApiConstant.accessories);

  //   if (response.statusCode == 200 || response.statusCode == 201) {
  //     return Categoriesmodel.fromJson(response.data);
  //   } else {
  //     throw ServerException();
  //   }
  // }

  Future<ProductsResponse> getProductDetails({required String value}) async {
    final response = await apiServices.getData(
      urll: '${ApiConstant.productDetails}/$value?limit=100',
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return ProductsResponse.fromJson(response.data);
    } else {
      throw ServerException();
    }
  }
}
