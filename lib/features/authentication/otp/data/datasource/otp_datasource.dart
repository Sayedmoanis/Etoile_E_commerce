import '../../../../../core/error/exceptions.dart';
import '../../../../../core/network/api_constant.dart';
import '../../../../../core/network/api_services.dart';
import '../../model/otp_model.dart';

class OtpDatasource {
  final ApiServices apiServices;
  OtpDatasource({required this.apiServices});

  Future<OtpResponse> requestOtp({required String email}) async {
    final response = await apiServices.postData(
      urll: ApiConstant.requestOtp,
      data: {'email': email},
    );
    if (response.statusCode == 200 || response.statusCode == 201) {
      return OtpResponse.fromJson(response.data);
    } else {
      throw ServerException();
    }
  }

  Future<OtpResponse> verifyOtp({
    required String email,
    required String otp,
  }) async {
    final response = await apiServices.postData(
      urll: ApiConstant.verifyOtp,
      data: {'email': email, 'otp': otp},
    );
    if (response.statusCode == 200 || response.statusCode == 201) {
      return OtpResponse.fromJson(response.data);
    } else {
      throw ServerException();
    }
  }
}
