class HospitalHomeModel {
  final int    id;
  final String name;
  final String location;
  final String bloodType;
  final int    bagsCount;

  HospitalHomeModel({
    required this.id,
    required this.name,
    required this.location,
    required this.bloodType,
    required this.bagsCount,
  });

  factory HospitalHomeModel.fromJson(Map<String, dynamic> json) {
    return HospitalHomeModel(
      id:        json['id'],
      name:      json['name'],
      location:  json['location'],
      bloodType: json['blood_type'],
      bagsCount: json['bags_count'],
    );
  }
}

class PostHomeModel {
  final int    id;
  final String phone;
  final String body;
  final String type;
  final String bloodGroup;
  final Map<String, dynamic>? user;

  PostHomeModel({
    required this.id,
    required this.phone,
    required this.body,
    required this.type,
    required this.bloodGroup,
    this.user,
  });

  factory PostHomeModel.fromJson(Map<String, dynamic> json) {
    return PostHomeModel(
      id:         json['id'],
      phone:      json['phone'],
      body:       json['body'],
      type:       json['type'] ?? 'donor',
      bloodGroup: json['blood_group'] ?? '',
      user:       json['user'],
    );
  }
}