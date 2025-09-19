class Vendors {
  final int id;
  final String name;
  final String? location;

  Vendors({required this.id, required this.name, this.location});

  factory Vendors.fromJson(Map<String, dynamic> json) {
    return Vendors(id: json['id'] as int, name: json['name'] as String);
  }
}
