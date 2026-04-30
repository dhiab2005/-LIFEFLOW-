class AddPostModel {
  final int id;
  final int userId;
  final String phone;
  final String body;
  final String type; // جديد
  final String bloodGroup;

  AddPostModel({
    required this.id,
    required this.userId,
    required this.phone,
    required this.body,
    required this.type,
    required this.bloodGroup,
  });

  factory AddPostModel.fromJson(Map<String, dynamic> json) {
    return AddPostModel(
      id: json['id'],
      userId: json['user_id'],
      phone: json['phone'],
      body: json['body'],
      type: json['type'],
      bloodGroup: json['blood_group'],
    );
  }
}
