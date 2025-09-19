class Authors {
  final int id;
  final String name;
  final String? bio;

  Authors({required this.id, required this.name, this.bio});

  factory Authors.fromJson(Map<String, dynamic> json) {
    return Authors(
      id: json['id'] as int,
      name: json['name'] as String,
      bio: json['bio'] as String?,
    );
  }
}
