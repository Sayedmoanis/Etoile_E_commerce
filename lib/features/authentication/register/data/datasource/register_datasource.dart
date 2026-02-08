import '../../../../../core/error/exceptions.dart';
import '../../../../../core/network/api_constant.dart';
import '../../../../../core/network/api_services.dart';
import '../model/register_model.dart';

class RegisterDatasource {
  final ApiServices apiServices;
  RegisterDatasource({required this.apiServices});

  Future<RegisterResponse> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final response = await apiServices.postData(
      urll: ApiConstant.register,
      data: {'name': name, 'email': email, 'password': password},
    );
    if (response.statusCode == 200 || response.statusCode == 201) {
      return RegisterResponse.fromJson(response.data);
    } else {
      throw ServerException();
    }
  }
}
