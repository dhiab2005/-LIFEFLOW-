class ShowPostModel {
  final int    id;
  final String phone;
  final String body;
  final String type;
  final String bloodGroup;
  final Map<String, dynamic>? user;

  ShowPostModel({
    required this.id,
    required this.phone,
    required this.body,
    required this.type,
    required this.bloodGroup,
    this.user,
  });

  factory ShowPostModel.fromJson(Map<String, dynamic> json) {
    return ShowPostModel(
      id:         json['id'],
      phone:      json['phone'],
      body:       json['body'],
      type:       json['type']        ?? 'donor',
      bloodGroup: json['blood_group'] ?? '',
      user:       json['user'],
    );
  }
}