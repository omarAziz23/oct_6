class LoginResponse {
  final String token;
  final String? personalImage;
  final String name;
  final int id;
  final String code;
  final String? email;
  final String category;

  LoginResponse({
    required this.token,
    required this.personalImage,
    required this.name,
    required this.id,
    required this.code,
    required this.email,
    required this.category,
  });

  factory LoginResponse.formJson(Map<String, dynamic> json) {
    return LoginResponse(
      token: json['token'],
      personalImage: json['personalImage'] ?? '',
      name: json['name'] ?? '',
      id: json['id'] ?? 0,
      code: json['code'] ?? '',
      email: json['email'] ?? '',
      category: json['category'] ?? '',
    );
  }
}
