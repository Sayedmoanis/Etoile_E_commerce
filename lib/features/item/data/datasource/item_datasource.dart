import '../../../../core/error/exceptions.dart';
import '../../../../core/network/api_constant.dart';
import '../../../../core/network/api_services.dart';
import '../model/item_model.dart';

class ItemDdetailsDatasource {
  final ApiServices apiServices;
  ItemDdetailsDatasource({required this.apiServices});

  Future<ProductDetailsResponse> getItemDetails({required String id}) async {
    final response = await apiServices.getData(
      urll: '${ApiConstant.itemDetails}$id',
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return ProductDetailsResponse.fromJson(response.data);
    } else {
      throw ServerException();
    }
  }
}
