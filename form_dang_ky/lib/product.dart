class Product {
  int id;
  String title;
  dynamic price; // cac loai so
  String description;
  String image;
  String category;
  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.image,
    required this.category,
  });
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] ?? 0,
      title: json['title'] ?? 0,
      price: json['price'] ?? 0,
      description: json['description'] ?? 0,
      image: json['image'] ?? 0,
      category: json['category'] ?? 0,
    );
  }
}
