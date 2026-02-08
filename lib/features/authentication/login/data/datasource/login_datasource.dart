import '../../../../../core/error/exceptions.dart';
import '../../../../../core/network/api_constant.dart';
import '../../../../../core/network/api_services.dart';
import '../model/login_model.dart';

class LoginDatasource {
  final ApiServices apiServices;
  LoginDatasource({required this.apiServices});

  Future<LoginModel> login({
    required String email,
    required String password,
  }) async {
    final response = await apiServices.postData(
      urll: ApiConstant.login,
      data: {'email': email, 'password': password},
    );
    if (response.statusCode == 200 || response.statusCode == 201) {
      return LoginModel.fromJson(response.data);
    } else {
      throw ServerException();
    }
  }
}
