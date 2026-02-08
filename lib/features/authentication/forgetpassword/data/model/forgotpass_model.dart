class ForgotPasswordResponse {
  final bool success;
  final String message;
  final ForgotPasswordData data;

  ForgotPasswordResponse({
    required this.success,
    required this.message,
    required this.data,
  });

  factory ForgotPasswordResponse.fromJson(Map<String, dynamic> json) {
    return ForgotPasswordResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: ForgotPasswordData.fromJson(json['data']),
    );
  }
}

class ForgotPasswordData {
  final String? otp; // nullable for production

  ForgotPasswordData({this.otp});

  factory ForgotPasswordData.fromJson(Map<String, dynamic> json) {
    return ForgotPasswordData(otp: json['otp']);
  }
}
