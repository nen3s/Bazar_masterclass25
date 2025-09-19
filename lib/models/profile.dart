class Profile {
  final String id;
  final String? username;
  final String? avatarUrl;
  final String? email;

  Profile({required this.id, this.username, this.avatarUrl, this.email});

  factory Profile.fromJson(Map<String, dynamic> json) {
    return Profile(
      id: json['id'] as String,
      username: json['username'] as String?,
      avatarUrl: json['image_url'] as String?,
      email: json['email'] as String?,
    );
  }
}
