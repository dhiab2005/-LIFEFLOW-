class AdminModel {
  final int id;
  final String firstName;
  final String lastName;
  final String email;
  final String bloodType;

  AdminModel({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.bloodType,
  });

  factory AdminModel.fromJson(Map<String, dynamic> json) {
    return AdminModel(
      id:        json['id'],
      firstName: json['first_name'],
      lastName:  json['last_name'],
      email:     json['email'],
      bloodType: json['blood_type'],
    );
  }
}

class HospitalModel {
  final int id;
  final String name;
  final String location;
  final String bloodType;
  final int bagsCount;

  HospitalModel({
    required this.id,
    required this.name,
    required this.location,
    required this.bloodType,
    required this.bagsCount,
  });

  factory HospitalModel.fromJson(Map<String, dynamic> json) {
    return HospitalModel(
      id:        json['id'],
      name:      json['name'],
      location:  json['location'],
      bloodType: json['blood_type'],
      bagsCount: json['bags_count'],
    );
  }
}