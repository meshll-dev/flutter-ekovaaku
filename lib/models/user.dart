class User {
  final String userId;
  final String email;
  final String name;
  final String? picture;
  final DateTime createdAt;

  User({
    required this.userId,
    required this.email,
    required this.name,
    this.picture,
    required this.createdAt,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      userId: json['user_id'] ?? json['userId'] ?? '',
      email: json['email'] ?? '',
      name: json['name'] ?? '',
      picture: json['picture'],
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user_id': userId,
      'email': email,
      'name': name,
      'picture': picture,
      'created_at': createdAt.toIso8601String(),
    };
  }
}
