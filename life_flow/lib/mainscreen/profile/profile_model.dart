class ProfileModel {
  final int    id;
  final String firstName;
  final String lastName;
  final String email;
  final String bloodType;
  final List<PostItemModel> posts;

  ProfileModel({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.bloodType,
    required this.posts,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      id:        json['user']['id'],
      firstName: json['user']['first_name'],
      lastName:  json['user']['last_name'],
      email:     json['user']['email'],
      bloodType: json['user']['blood_type'],
      posts:     (json['posts'] as List)
                     .map((e) => PostItemModel.fromJson(e))
                     .toList(),
    );
  }
}

class PostItemModel {
  final int    id;
  final String phone;
  final String body;
  final String type;
  final String bloodGroup;

  PostItemModel({
    required this.id,
    required this.phone,
    required this.body,
    required this.type,
    required this.bloodGroup,
  });

  factory PostItemModel.fromJson(Map<String, dynamic> json) {
    return PostItemModel(
      id:         json['id'],
      phone:      json['phone'],
      body:       json['body'],
      type:       json['type']        ?? 'donor',
      bloodGroup: json['blood_group'] ?? '',
    );
  }
}