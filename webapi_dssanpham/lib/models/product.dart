// models/product.dart
class Product {
  final int id;
  final String title;
  final String description;
  final double price;
  final double? discountPercentage;
  final double rating;
  final int stock;
  final String brand;
  final String category;
  final String thumbnail;
  final List<String> images;

  Product({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    this.discountPercentage,
    required this.rating,
    required this.stock,
    required this.brand,
    required this.category,
    required this.thumbnail,
    required this.images,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      price: json['price']?.toDouble() ?? 0.0,
      discountPercentage: json['discountPercentage']?.toDouble(),
      rating: json['rating']?.toDouble() ?? 0.0,
      stock: json['stock'],
      brand: json['brand'],
      category: json['category'],
      thumbnail: json['thumbnail'],
      images: List<String>.from(json['images'] ?? []),
    );
  }

  double get discountedPrice {
    if (discountPercentage != null) {
      return price - (price * discountPercentage! / 100);
    }
    return price;
  }
}
