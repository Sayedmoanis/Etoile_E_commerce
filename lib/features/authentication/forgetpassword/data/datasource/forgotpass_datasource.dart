import '../../../../../core/error/exceptions.dart';
import '../../../../../core/network/api_constant.dart';
import '../../../../../core/network/api_services.dart';
import '../model/forgotpass_model.dart';

class ForgotpassDatasource {
  final ApiServices apiServices;
  ForgotpassDatasource({required this.apiServices});

  Future<ForgotPasswordResponse> forgtpassword({required String email}) async {
    final response = await apiServices.postData(
      urll: ApiConstant.forgotPassword,
      data: {'email': email},
    );
    if (response.statusCode == 200 || response.statusCode == 201) {
      return ForgotPasswordResponse.fromJson(response.data);
    } else {
      throw ServerException(
        message: response.data['message'] ?? 'Server error occurred',
      );
    }
  }
}
