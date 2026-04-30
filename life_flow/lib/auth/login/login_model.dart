class LoginModel {
  final int id;
  final String firstName;
  final String lastName;
  final String email;
  final String bloodType;
  final String role;
  final String token;

  LoginModel({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.bloodType,
    required this.role,
    required this.token,
  });

  factory LoginModel.fromJson(Map<String, dynamic> json) {
    return LoginModel(
      id:        json['user']['id'],
      firstName: json['user']['first_name'],
      lastName:  json['user']['last_name'],
      email:     json['user']['email'],
      bloodType: json['user']['blood_type'],
      role:      json['user']['role'],
      token:     json['token'],
    );
  }
}