class Product {
  int id;
  String title;
  double price;
  String description;
  String image;
  String category;
  double rating;

  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.image,
    required this.category,
    required this.rating,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] ?? 0,
      title: json['title'] ?? "",
      price: (json['price'] ?? 0).toDouble(),
      description: json['description'] ?? "",
      image: json['image'] ?? "",
      category: json['category'] ?? "",
      rating: (json['rating']?['rate'] ?? 0).toDouble(),
    );
  }
}
