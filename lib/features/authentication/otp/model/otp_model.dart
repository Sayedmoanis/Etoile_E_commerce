class OtpResponse {
  final bool success;
  final String message;
  final OtpData data;

  OtpResponse({
    required this.success,
    required this.message,
    required this.data,
  });

  factory OtpResponse.fromJson(Map<String, dynamic> json) {
    return OtpResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: OtpData.fromJson(json['data']),
    );
  }
}

class OtpData {
  final String otp;

  OtpData({required this.otp});

  factory OtpData.fromJson(Map<String, dynamic> json) {
    return OtpData(otp: json['otp'] ?? '');
  }
}
