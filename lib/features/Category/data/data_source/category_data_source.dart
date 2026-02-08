import '../../../../core/error/exceptions.dart';
import '../../../../core/network/api_constant.dart';
import '../../../../core/network/api_services.dart';
import '../model/category_model.dart';

class Categorydatasource {
  final ApiServices apiServices;
  Categorydatasource({required this.apiServices});

  Future<Categorymodel> getTrending() async {
    final response = await apiServices.getData(urll: ApiConstant.trending);

    if (response.statusCode == 200 || response.statusCode == 201) {
      return Categorymodel.fromJson(response.data);
    } else {
      throw ServerException();
    }
  }

  Future<Categorymodel> getmostrecent() async {
    final response = await apiServices.getData(urll: ApiConstant.mostRecent);

    if (response.statusCode == 200 || response.statusCode == 201) {
      return Categorymodel.fromJson(response.data);
    } else {
      throw ServerException();
    }
  }

  Future<Categorymodel> getbestseller() async {
    final response = await apiServices.getData(urll: ApiConstant.bestSellers);

    if (response.statusCode == 200 || response.statusCode == 201) {
      return Categorymodel.fromJson(response.data);
    } else {
      throw ServerException();
    }
  }

  Future<Categorymodel> getnewarrivals() async {
    final response = await apiServices.getData(urll: ApiConstant.newArrival);

    if (response.statusCode == 200 || response.statusCode == 201) {
      return Categorymodel.fromJson(response.data);
    } else {
      throw ServerException();
    }
  }

  Future<Categorymodel> getToprated() async {
    final response = await apiServices.getData(urll: ApiConstant.topRated);

    if (response.statusCode == 200 || response.statusCode == 201) {
      return Categorymodel.fromJson(response.data);
    } else {
      throw ServerException();
    }
  }
}
