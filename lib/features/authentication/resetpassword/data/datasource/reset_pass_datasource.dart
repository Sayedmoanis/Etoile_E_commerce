import '../../../../../core/error/exceptions.dart';
import '../../../../../core/network/api_constant.dart';
import '../../../../../core/network/api_services.dart';
import '../model/resetpassword_model.dart';

class ResetpassDatasource {
  final ApiServices apiServices;
  ResetpassDatasource({required this.apiServices});

  Future<ResetPasswordResponse> resetpassword({
    required String email,
    required String password,
  }) async {
    final response = await apiServices.postData(
      urll: ApiConstant.resetPassword,
      data: {'email': email, 'newPassword': password},
    );
    if (response.statusCode == 200 || response.statusCode == 201) {
      return ResetPasswordResponse.fromJson(response.data);
    } else {
      throw ServerException(
        message: response.data['message'] ?? 'Server error occurred',
      );
    }
  }
}
