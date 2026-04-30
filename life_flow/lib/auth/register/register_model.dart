class RegisterModel {
  final int id;
  final String firstName;
  final String lastName;
  final String email;
  final String bloodType;
  final String role;
  RegisterModel({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.bloodType,
    required this.role,
  });

  factory RegisterModel.fromJson(Map<String, dynamic> json) {
    final user = json['user'] as Map<String, dynamic>;
    return RegisterModel(
      id:        user['id'] ?? 0,
      firstName: user['first_name'] ?? '',
      lastName:  user['last_name'] ?? '',
      email:     user['email'] ?? '',
      bloodType: user['blood_type'] ?? '',
      role:      user['role'] ?? '',
    );
  }
}