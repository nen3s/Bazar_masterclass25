class Book {
  final int id;
  final String title;
  final String? description;
  final double? price;
  final String? imageUrl;
  final int? authorId;
  final int? vendorId;

  Book({
    required this.id,
    required this.title,
    this.description,
    this.price,
    this.imageUrl,
    this.authorId,
    this.vendorId,
  });

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      id: json['id'] as int,
      title: json['title'] as String,
      description: json['description'] as String?,
      price: json['price'] != null
          ? double.parse(json['price'].toString())
          : null,
      imageUrl: json['image_url'] as String?,
      authorId: json['author_id'] as int?,
      vendorId: json['vendor_id'] as int?,
    );
  }
}
