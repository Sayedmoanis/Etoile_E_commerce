class LoginModel {
  final bool success;
  final Logindata data;

  LoginModel({required this.success, required this.data});

  factory LoginModel.fromJson(Map<String, dynamic> json) {
    return LoginModel(
      success: json['success'] ?? false,
      data: Logindata.fromJson(json['data']),
    );
  }
}

class Logindata {
  final String id;
  final String name;
  final String email;
  final String role;
  final String status;
  final bool isEmailVerified;
  final String token;

  Logindata({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    required this.status,
    required this.isEmailVerified,
    required this.token,
  });

  factory Logindata.fromJson(Map<String, dynamic> json) {
    return Logindata(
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
