class ResetPasswordResponse {
  final bool success;
  final String message;
  final ResetPasswordSuccessData data;

  ResetPasswordResponse({
    required this.success,
    required this.message,
    required this.data,
  });

  factory ResetPasswordResponse.fromJson(Map<String, dynamic> json) {
    return ResetPasswordResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: ResetPasswordSuccessData.fromJson(json['data']),
    );
  }
}

class ResetPasswordSuccessData {
  final String token;

  ResetPasswordSuccessData({required this.token});

  factory ResetPasswordSuccessData.fromJson(Map<String, dynamic> json) {
    return ResetPasswordSuccessData(token: json['token'] ?? '');
  }
}
