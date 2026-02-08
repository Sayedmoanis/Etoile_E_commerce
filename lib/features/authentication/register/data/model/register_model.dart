class RegisterResponse {
  final bool success;
  final String message;
  final RegisterModel data;

  RegisterResponse({
    required this.success,
    required this.message,
    required this.data,
  });

  factory RegisterResponse.fromJson(Map<String, dynamic> json) {
    return RegisterResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: RegisterModel.fromJson(json['data']),
    );
  }
}

class RegisterModel {
  final String id;
  final String name;
  final String email;
  final String role;
  final String status;
  final bool isEmailVerified;
  final String token;

  RegisterModel({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    required this.status,
    required this.isEmailVerified,
    required this.token,
  });

  factory RegisterModel.fromJson(Map<String, dynamic> json) {
    return RegisterModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      role: json['role'] ?? '',
      status: json['status'] ?? '',
      isEmailVerified: json['isEmailVerified'] ?? false,
      token: json['token'] ?? '',
    );
  }
}
